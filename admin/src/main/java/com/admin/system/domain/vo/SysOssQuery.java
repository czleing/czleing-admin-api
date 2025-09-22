package com.admin.system.domain.vo;

import com.admin.common.core.domain.PageQuery;
import com.admin.system.domain.SysOss;
import lombok.Data;

/**
 * 查询对象
 *
 * @author Lion Li
 */
@Data
public class SysOssQuery extends SysOss {
    private static final long serialVersionUID = 1L;

    /**
     * ids，按勾选导出时使用
     */
    private Long[] ids;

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
