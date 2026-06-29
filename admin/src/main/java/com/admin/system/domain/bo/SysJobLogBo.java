package com.admin.system.domain.bo;

import com.admin.common.core.validate.AddGroup;
import com.admin.common.core.validate.EditGroup;
import lombok.Data;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import java.io.Serializable;


/**
 * 定时任务调度日志业务对象 sys_job_log
 *
 * @author admin
 * @date 2025-06-13
 */

@Data
public class SysJobLogBo implements Serializable {

    /**
     * 任务日志ID
     */
    @NotNull(message = "任务日志ID不能为空", groups = { EditGroup.class })
    private Long id;

    /**
     * 任务名称
     */
    @NotBlank(message = "任务名称不能为空", groups = { AddGroup.class, EditGroup.class })
    private String jobName;

    /**
     * 任务组名
     */
    @NotBlank(message = "任务组名不能为空", groups = { AddGroup.class, EditGroup.class })
    private String jobGroup;

    /**
     * 调用目标字符串
     */
    @NotBlank(message = "调用目标字符串不能为空", groups = { AddGroup.class, EditGroup.class })
    private String invokeTarget;

    /**
     * 日志信息
     */
    @NotBlank(message = "日志信息不能为空", groups = { AddGroup.class, EditGroup.class })
    private String jobMessage;

    /**
     * 执行状态
     */
    @NotBlank(message = "执行状态不能为空", groups = { AddGroup.class, EditGroup.class })
    private String status;

    /**
     * 异常信息
     */
    @NotBlank(message = "异常信息不能为空", groups = { AddGroup.class, EditGroup.class })
    private String exceptionInfo;


}
