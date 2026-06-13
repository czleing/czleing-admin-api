package com.admin.common.service;

import cn.hutool.core.map.MapUtil;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * 管理 Server-Sent Events (SSE) 连接
 *
 * @author Lion Li
 */
@Slf4j
@Component
public class SseEmitterManager {

    private final static Map<Long, SseEmitter> CLIENTS = new ConcurrentHashMap<>();

    /**
     * 建立与指定用户的 SSE 连接
     *
     * @param userId 用户的唯一标识符，用于区分不同用户的连接
     * @return 返回一个 SseEmitter 实例，客户端可以通过该实例接收 SSE 事件
     */
    public SseEmitter connect(Long userId) {

        // 2. 创建新的Emitter，设置超时时间(0表示永不超时)
        SseEmitter emitter = new SseEmitter(0L);

        // 3. 注册回调
        emitter.onCompletion(() -> CLIENTS.remove(userId));
        emitter.onTimeout(() -> CLIENTS.remove(userId));
        emitter.onError((e) -> CLIENTS.remove(userId));

        // 4. 保存连接
        CLIENTS.put(userId, emitter);

        try {
            // 向客户端发送一条连接成功的事件
            emitter.send(SseEmitter.event().comment("connected"));
        } catch (IOException e) {
            // 如果发送消息失败，则从映射表中移除 emitter
            CLIENTS.remove(userId);
        }
        return emitter;
    }

    /**
     * 断开指定用户的 SSE 连接
     *
     * @param userId 用户的唯一标识符，用于区分不同用户的连接
     */
    public void disconnect(Long userId) {
        if (userId == null) {
            return;
        }
        if (MapUtil.isNotEmpty(CLIENTS)) {
            try {
                SseEmitter sseEmitter = CLIENTS.get(userId);
                sseEmitter.send(SseEmitter.event().comment("disconnected"));
                sseEmitter.complete();
            } catch (Exception ignore) {
            }
        } else {
            CLIENTS.remove(userId);
        }
    }

    /**
     * 向指定的用户会话发送消息
     *
     * @param userId  要发送消息的用户id
     * @param message 要发送的消息内容
     */
    public void sendMessage(Long userId, String message) {
        SseEmitter emitter = CLIENTS.get(userId);
        if (emitter != null) {
            try {
                emitter.send(SseEmitter.event()
                    .name("message")
                    .data(message));
            } catch (IOException e) {
                emitter.completeWithError(e);
            }
        }
    }

    public void sendMessage(List<Long> userIds, String message) {
        for (Long userId : userIds) {
            SseEmitter emitter = CLIENTS.get(userId);
            if (emitter != null) {
                try {
                    emitter.send(SseEmitter.event()
                        .data(message)
                        .name("message"));
                } catch (IOException e) {
                    emitter.completeWithError(e);
                }
            }
        }
    }

}
