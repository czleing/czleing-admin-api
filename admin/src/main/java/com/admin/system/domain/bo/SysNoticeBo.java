package com.admin.system.domain.bo;

import lombok.Data;
import lombok.EqualsAndHashCode;
import javax.validation.constraints.*;
import com.admin.common.core.validate.*;
import java.io.Serializable;



/**
 * 通知公告业务对象 sys_notice
 *
 * @author admin
 * @date 2026-07-12
 */

@Data
public class SysNoticeBo implements Serializable {

    /**
     * 通告ID
     */
    @NotNull(message = "通告ID不能为空", groups = { EditGroup.class })
    private Long id;

    /**
     * 通告标题
     */
    @NotBlank(message = "通告标题不能为空", groups = { AddGroup.class, EditGroup.class })
    private String noticeTitle;

    /**
     * 通告类型
     */
    @NotBlank(message = "通告类型不能为空", groups = { AddGroup.class, EditGroup.class })
    private String noticeType;

    /**
     * 通告内容
     */
    @NotBlank(message = "通告内容不能为空", groups = { AddGroup.class, EditGroup.class })
    private String noticeContent;

    /**
     * 是否启用
     */
    private Boolean isEnabled;

    /**
     * 备注
     */
    private String remark;


}
