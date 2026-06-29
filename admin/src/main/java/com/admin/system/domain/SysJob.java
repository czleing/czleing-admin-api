package com.admin.system.domain;

import com.admin.common.constant.ScheduleConstants;
import com.admin.common.core.domain.BaseEntity;
import com.alibaba.excel.annotation.ExcelIgnore;
import com.alibaba.excel.annotation.ExcelIgnoreUnannotated;
import com.alibaba.excel.annotation.ExcelProperty;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableLogic;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 定时任务调度表 sys_job
 *
 * @author ruoyi
 */

@Data
@EqualsAndHashCode(callSuper = true)
@TableName("sys_job")
@ExcelIgnoreUnannotated
public class SysJob extends BaseEntity {

    /** 任务ID */
    @ExcelProperty(value = "任务序号")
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

    /** cron执行表达式 */
    @ExcelProperty(value = "执行表达式 ")
    private String cronExpression;

    /** cron计划策略 */
    @ExcelProperty(value = "计划策略 ")
    private String misfirePolicy = ScheduleConstants.MISFIRE_DEFAULT;

    /** 是否并发执行 */
    @ExcelProperty(value = "并发执行")
    private Boolean concurrent;

    /** 任务是否启用 */
    @ExcelProperty(value = "是否启用")
    private Boolean isEnabled;

    /** 备注 */
    @ExcelProperty(value = "备注")
    private String remark;

    /** 是否删除 */
    @TableLogic
    @JsonProperty
    @ExcelIgnore
    @JsonIgnore
    private Boolean isDeleted;

}
