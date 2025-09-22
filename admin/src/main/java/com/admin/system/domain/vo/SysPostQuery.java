package com.admin.system.domain.vo;

import com.admin.common.core.domain.PageQuery;
import com.admin.common.core.domain.entity.SysPost;
import lombok.Data;

/**
 * 查询对象
 *
 * @author admin
 * @date 2024-05-05
 */
@Data
public class SysPostQuery extends SysPost {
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
