package com.admin.system.domain;

import com.admin.common.core.domain.BaseEntity;
import com.admin.common.utils.DateUtils;
import com.alibaba.excel.annotation.ExcelIgnoreUnannotated;
import com.alibaba.excel.annotation.ExcelProperty;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.util.Date;

/**
 * 定时任务调度日志表 sys_job_log
 *
 * @author ruoyi
 */
@Data
@EqualsAndHashCode(callSuper = true)
@TableName("sys_job_log")
@ExcelIgnoreUnannotated
public class SysJobLog extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** ID */
    @ExcelProperty(value = "日志序号")
    @TableId
    private Long id;

    /** 任务名称 */
    @ExcelProperty(value = "任务名称")
    private String jobName;

    /** 任务组名 */
    @ExcelProperty(value = "任务组名")
    private String jobGroup;

    /** 调用目标字符串 */
    @ExcelProperty(value = "调用目标字符串")
    private String invokeTarget;

    /** 日志信息 */
    @ExcelProperty(value = "日志信息")
    private String jobMessage;

    /** 执行状态（1成功 0失败） */
    @ExcelProperty(value = "执行状态")
    private String status;

    /** 异常信息 */
    @ExcelProperty(value = "异常信息")
    private String exceptionInfo;

    /** 开始时间 */
    private Date startTime;

    /** 停止时间 */
    private Date stopTime;

    /**
     * 运行时长
     * @return
     */
    public String getDateTimePoor() {
        Date startTime = getStartTime();
        Date stopTime = getStopTime();
        if (stopTime == null) {
            stopTime = new Date();
        }
        return DateUtils.getDateTimePoor(stopTime, startTime);
    }

}
