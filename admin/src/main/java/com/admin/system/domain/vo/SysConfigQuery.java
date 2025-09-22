package com.admin.system.domain.vo;

import com.admin.common.core.domain.PageQuery;
import com.admin.system.domain.SysConfig;
import lombok.Data;

import java.util.Date;

/**
 * 查询对象
 *
 * @author admin
 * @date 2025/6/10 09:33
 */
@Data
public class SysConfigQuery extends SysConfig {
    private static final long serialVersionUID = 1L;

    private Long[] ids;

    private Date beginTime;

    private Date endTime;

    /**
     * 分页对象
     */
    private PageQuery page;

    public PageQuery getPage() {
        if (page == null) {
            page = new PageQuery();
        }
        return page;
    }
}
