package com.admin.modules.system.domain.vo;

import com.alibaba.excel.annotation.ExcelIgnore;
import com.alibaba.excel.annotation.ExcelProperty;
import com.alibaba.excel.annotation.write.style.ColumnWidth;
import com.admin.common.annotation.ExcelDictFormat;
import com.admin.common.convert.ExcelDictConvert;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.util.Date;

/**
 * 用户对象导出VO
 *
 * @author Lion Li
 */

@Data
@NoArgsConstructor
public class SysUserExportVo implements Serializable {
    private static final long serialVersionUID = 1L;

    /**
     * 用户ID
     */
    @ExcelProperty(value = "用户序号")
    private Long userId;

    /**
     * 用户账号
     */
    @ExcelProperty(value = "登录名称")
    private String userName;

    /**
     * 用户昵称
     */
    @ExcelProperty(value = "用户名称")
    private String nickName;

    /**
     * 用户邮箱
     */
    @ExcelProperty(value = "用户邮箱")
    @ColumnWidth(value = 20)
    private String email;

    /**
     * 手机号码
     */
    @ExcelProperty(value = "手机号码")
    @ColumnWidth(value = 20)
    private String phonenumber;

    /**
     * 用户性别
     */
    @ExcelProperty(value = "用户性别", converter = ExcelDictConvert.class)
    @ExcelDictFormat(dictType = "sys_user_sex")
    private String sex;

    /**
     * 是否启用
     */
    @ExcelIgnore
    private Boolean isEnabled;

    /**
     * 是否启用
     */
    @ExcelProperty(value = "是否启用")
    @ColumnWidth(value = 20)
    private String isEnabledDesc;

    public String getIsEnabledDesc() {
        if (this.isEnabled) {
            return "是";
        } else {
            return "否";
        }
    }

    /**
     * 最后登录IP
     */
    @ExcelProperty(value = "最后登录IP")
    @ColumnWidth(value = 25)
    private String loginIp;

    /**
     * 最后登录时间
     */
    @ExcelProperty(value = "最后登录时间")
    @ColumnWidth(value = 25)
    private Date loginDate;

    /**
     * 部门名称
     */
    @ExcelProperty(value = "部门名称")
    @ColumnWidth(value = 20)
    private String deptName;

    /**
     * 负责人
     */
    @ExcelProperty(value = "部门负责人")
    private String leader;

}
