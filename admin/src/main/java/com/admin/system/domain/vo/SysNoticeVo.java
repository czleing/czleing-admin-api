package com.admin.system.domain.vo;

import com.alibaba.excel.annotation.ExcelIgnore;
import com.alibaba.excel.annotation.ExcelIgnoreUnannotated;
import com.alibaba.excel.annotation.ExcelProperty;
import com.admin.common.annotation.ExcelDictFormat;
import com.admin.common.convert.ExcelDictConvert;
import com.admin.common.core.domain.*;
import com.baomidou.mybatisplus.annotation.TableId;
import lombok.Data;


/**
 * 通知公告视图对象 sys_notice
 *
 * @author admin
 * @date 2026-07-12
 */

@Data
@ExcelIgnoreUnannotated
public class SysNoticeVo extends BaseEntity {

    private static final long serialVersionUID = 1L;

    /**
     * 通告ID
     */
    @ExcelIgnore
    private Long id;

    /**
     * 通告标题
     */
    @ExcelProperty(value = "通告标题")
    private String noticeTitle;

    /**
     * 通告类型
     */
    @ExcelProperty(value = "通告类型", converter = ExcelDictConvert.class)
    @ExcelDictFormat(dictType = "sys_notice_type")
    private String noticeType;

    /**
     * 是否启用
     */
    @ExcelProperty(value = "是否启用")
    private Boolean isEnabled;


}
