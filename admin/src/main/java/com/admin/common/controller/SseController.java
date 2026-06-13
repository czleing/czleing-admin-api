package com.admin.common.controller;

import cn.dev33.satoken.annotation.SaIgnore;
import cn.dev33.satoken.stp.StpUtil;
import com.admin.common.core.domain.R;
import com.admin.common.helper.LoginHelper;
import com.admin.common.service.SseEmitterManager;
import lombok.RequiredArgsConstructor;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

@RestController
@RequiredArgsConstructor
@RequestMapping("/sse")
public class SseController {

    private final SseEmitterManager sseEmitterManager;

    @SaIgnore
    @GetMapping(value = "/connect", produces = MediaType.TEXT_EVENT_STREAM_VALUE)
    public SseEmitter connect(@RequestParam("token") String token) {
        StpUtil.setTokenValue(token);
        Long userId = LoginHelper.getUserId();
        return sseEmitterManager.connect(userId);
    }

    /**
     * 关闭 SSE 连接
     */
    @SaIgnore
    @PostMapping(value = "/close")
    public R<Void> close() {
        Long userId = LoginHelper.getUserId();
        sseEmitterManager.disconnect(userId);
        return R.ok();
    }


    @SaIgnore
    @GetMapping(value = "/test")
    public R<Void> test(@RequestParam("userId") Long userId, @RequestParam("msg")String msg) {
        sseEmitterManager.sendMessage(userId,msg);
        return R.ok();
    }

}
