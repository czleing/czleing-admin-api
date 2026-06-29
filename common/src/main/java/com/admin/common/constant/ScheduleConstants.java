package com.admin.common.constant;

/**
 * 任务调度通用常量
 *
 * @author ruoyi
 */
public class ScheduleConstants {
    public static final String TASK_CLASS_NAME = "TASK_CLASS_NAME";

    /**
     * 执行目标key
     */
    public static final String TASK_PROPERTIES = "TASK_PROPERTIES";

    /** 失火补救策略，意为之前本该执行的没有执行，可能服务停了等，当再次启动服务时执行的策略 */
    /**
     * 默认，会映射到 1，立即补执行一次，后续按cron执行
     */
    public static final String MISFIRE_DEFAULT = "0";

    /**
     * 立即执行一次，后续按 cron 执行
     */
    public static final String MISFIRE_FIRE_AND_PROCEED = "1";

    /**
     * 不补跑错过的任务，直接忽略所有失火次数
     */
    public static final String MISFIRE_DO_NOTHING = "2";

    /**
     * 完全忽略失火检测机制，不会记录失火、不会触发任何补跑逻辑，极少使用，后续按 cron 周期执行
     */
    public static final String MISFIRE_IGNORE_MISFIRES = "-1";

}
