package com.admin.system.domain;

import com.admin.common.core.domain.*;
import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import lombok.EqualsAndHashCode;


/**
 * 通知公告对象 sys_notice
 *
 * @author admin
 * @date 2026-07-12
 */
@Data
@EqualsAndHashCode(callSuper = true)
@TableName("sys_notice")
public class SysNotice extends BaseEntity {

    private static final long serialVersionUID=1L;

    /**
     * 通告ID
     */
    @TableId(value = "id")
    private Long id;
    /**
     * 通告标题
     */
    private String noticeTitle;
    /**
     * 通告类型
     */
    private String noticeType;
    /**
     * 通告内容
     */
    private String noticeContent;
    /**
     * 是否启用
     */
    private Boolean isEnabled;
    /**
     * 是否删除
     */
    @TableLogic
    private Boolean isDeleted;
    /**
     * 备注
     */
    private String remark;

}
