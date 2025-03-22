package com.admin.common.core.domain;

import com.baomidou.mybatisplus.annotation.TableField;
import com.fasterxml.jackson.annotation.JsonIgnore;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * 查询基类
 * @author czleing
 */

@Data
public class BaseQuery implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 关键字
     */
    @JsonIgnore
    @TableField(exist = false)
    private String keyword;

    /**
     * 是否启用
     */
    @JsonIgnore
    @TableField(exist = false)
    private Boolean isEnabled;

    /**
     * 查询开始时间
     */
    @JsonIgnore
    @TableField(exist = false)
    private Date beginTime;

    /**
     * 查询结束时间
     */
    @JsonIgnore
    @TableField(exist = false)
    private Date endTime;

    /**
     * 按 ids 查询，如：按勾选导出
     */
    @TableField(exist = false)
    private Long[] ids;

    /**
     * 分页对象
     */
    @JsonIgnore
    @TableField(exist = false)
    private PageQuery page = new PageQuery();

}
