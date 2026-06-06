package com.admin.common.constant;

/**
 * 代码生成通用常量
 *
 * @author ruoyi
 */
public interface GenConstants {
    /**
     * 单表（增删改查）
     */
    String TPL_CRUD = "crud";

    /**
     * 树表（增删改查）
     */
    String TPL_TREE = "tree";

    /**
     * 主子表（增删改查）
     */
    String TPL_SUB = "sub";

    /**
     * 树编码字段
     */
    String TREE_CODE = "treeCode";

    /**
     * 树父编码字段
     */
    String TREE_PARENT_CODE = "treeParentCode";

    /**
     * 树名称字段
     */
    String TREE_NAME = "treeName";

    /**
     * 上级菜单ID字段
     */
    String PARENT_MENU_ID = "parentMenuId";

    /**
     * 上级菜单名称字段
     */
    String PARENT_MENU_NAME = "parentMenuName";

    /**
     * 数据库字符串类型
     */
    String[] COLUMNTYPE_STR = {"char", "varchar", "nvarchar", "varchar2"};

    /**
     * 数据库文本类型
     */
    String[] COLUMNTYPE_TEXT = {"tinytext", "text", "mediumtext", "longtext"};

    /**
     * 数据库时间类型
     */
    String[] COLUMNTYPE_TIME = {"datetime", "time", "date", "timestamp"};

    /**
     * 数据库数字类型
     */
    String[] COLUMNTYPE_NUMBER = {"tinyint", "smallint", "mediumint", "int", "number", "integer",
        "bit", "bigint", "float", "double", "decimal"};

    /**
     * BO对象 不需要添加字段
     */
    String[] COLUMNNAME_NOT_ADD = {"create_by", "create_time", "is_deleted", "is_enabled", "update_by",
        "update_time", "version"};

    /**
     * BO对象 不需要编辑字段
     */
    String[] COLUMNNAME_NOT_EDIT = {"create_by", "create_time", "is_deleted", "is_enabled", "update_by",
        "update_time", "version"};

    /**
     * BO对象 非必填字段
     */
    String[] COLUMN_NOT_REQUIRE = {"create_by", "create_time", "is_deleted", "is_enabled", "update_by",
            "update_time", "version", "remark"};

    /**
     * VO对象 不需要返回字段
     */
    String[] COLUMNNAME_NOT_LIST = {"create_by", "create_time", "is_deleted", "update_by",
        "update_time", "version"};

    /**
     * BO对象 不需要查询字段
     */
    String[] COLUMNNAME_NOT_QUERY = {"id", "create_by", "create_time", "is_deleted", "update_by",
        "update_time", "version", "remark"};

    /**
     * Entity基类字段
     */
    String[] BASE_ENTITY = {"createBy", "createTime", "updateBy", "updateTime", "isDeleted"};

    /**
     * Tree基类字段
     */
    String[] TREE_ENTITY = {"parentName", "parentId", "children"};

    /**
     * 文本框
     */
    String HTML_INPUT = "eInput";

    /**
     * 数字框
     */
    String HTML_NUMBER = "eNumber";

    /**
     * 文本域
     */
    String HTML_TEXTAREA = "eTextarea";

    /**
     * 单选框
     */
    String HTML_RADIO = "eRadio";

    /**
     * 复选框
     */
    String HTML_CHECKBOX = "eCheckbox";

    /**
     * 下拉框
     */
    String HTML_SELECT = "eSelect";

    /**
     * 日期控件
     */
    String HTML_DATE = "eDate";

    /**
     * 日期范围控件
     */
    String HTML_DATE_RANGE = "eDateRange";

    /**
     * 开关
     */
    String HTML_SWITCH = "eSwitch";


    /**
     * 图片上传控件
     */
    String HTML_IMAGE_UPLOAD = "eImageUpload";

    /**
     * 文件上传控件
     */
    String HTML_FILE_UPLOAD = "eFileUpload";

    /**
     * 富文本控件
     */
    String HTML_EDITOR = "eEditor";

    /**
     * 树形选择
     */
    String HTML_TREE_SELECT = "eTreeSelect";

    /**
     * 动态表格
     */
    String HTML_TABLE = "eTable";

    /**
     * 自定义控件
     */
    String HTML_CUSTOM = "eCustom";

    /**
     * 字符串类型
     */
    String TYPE_STRING = "String";

    /**
     * 整型
     */
    String TYPE_INTEGER = "Integer";

    /**
     * 长整型
     */
    String TYPE_LONG = "Long";

    /**
     * 浮点型
     */
    String TYPE_DOUBLE = "Double";

    /**
     * 高精度计算类型
     */
    String TYPE_BIGDECIMAL = "BigDecimal";

    /**
     * 时间类型
     */
    String TYPE_DATE = "Date";

    /**
     * 布尔类型
     */
    String TYPE_BOOLEAN = "Boolean";

    /**
     * 模糊查询
     */
    String QUERY_LIKE = "LIKE";

    /**
     * 相等查询
     */
    String QUERY_EQ = "EQ";

    /**
     * 需要
     */
    String REQUIRE = "1";
}
