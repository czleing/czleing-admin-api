package com.admin.common.constant;

/**
 * 通用常量信息
 *
 * @author ruoyi
 */
public interface Constants {

    /**
     * UTF-8 字符集
     */
    String UTF8 = "UTF-8";

    /**
     * GBK 字符集
     */
    String GBK = "GBK";

    /**
     * www主域
     */
    String WWW = "www.";

    /**
     * http请求
     */
    String HTTP = "http://";

    /**
     * https请求
     */
    String HTTPS = "https://";

    /**
     * TRUE
     */
    String TRUE_STR = "1";
    /**
     * FALSE
     */
    String FALSE_STR = "0";

    /**
     * 删除
     */
    Integer DEL_TRUE = 1;

    /**
     * 未删除
     */
    Integer DEL_FALSE = 0;

    /**
     * 状态正常
     */
    String STATUS_NORMAL = "1";

    /**
     * 通用成功标识
     */
    String SUCCESS = "1";

    /**
     * 通用失败标识
     */
    String FAIL = "0";

    /**
     * 登录成功
     */
    String LOGIN_SUCCESS = "Success";

    /**
     * 注销
     */
    String LOGOUT = "Logout";

    /**
     * 注册
     */
    String REGISTER = "Register";

    /**
     * 登录失败
     */
    String LOGIN_FAIL = "Error";

    /**
     * 验证码有效期（分钟）
     */
    Integer CAPTCHA_EXPIRATION = 2;

    /**
     * 令牌
     */
    String TOKEN = "token";

    /**
     * 上传目录
     */
    String UPLOADED_FOLDER = System.getProperty("user.dir") + "/file";

    /**
     * RMI 远程方法调用
     */
     String LOOKUP_RMI = "rmi:";

    /**
     * LDAP 远程方法调用
     */
     String LOOKUP_LDAP = "ldap:";

    /**
     * LDAPS 远程方法调用
     */
     String LOOKUP_LDAPS = "ldaps:";

    /**
     * 定时任务白名单配置（仅允许访问的包名，如其他需要可以自行添加）
     */
    public static final String[] JOB_WHITELIST_STR = { "com.admin.task" };


    public static final String[] JOB_DOMAIN_NAME = { "SysJob","SysJobLog" };

    /**
     * 定时任务违规的字符
     */
     String[] JOB_ERROR_STR = { "java.net.URL", "javax.naming.InitialContext", "org.yaml.snakeyaml",
            "org.springframework", "org.apache", "com.admin.common.utils.file", "com.admin.common.config", "com.admin.generator" };


}

