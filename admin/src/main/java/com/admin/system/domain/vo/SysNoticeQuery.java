package com.admin.system.domain.vo;

import com.admin.common.core.domain.PageQuery;
import com.admin.system.domain.SysNotice;
import lombok.Data;


/**
 * 查询对象 sys_notice
 *
 * @author admin
 * @date 2025-06-20
 */

@Data
public class SysNoticeQuery extends SysNotice {
    private static final long serialVersionUID = 1L;

    /**
     * ids，按勾选导出时使用
     */
    private Long[] ids;

    /**
     * 是否已读
     */
    private Boolean isRead;

    /**
     * 前端不需要传
     */
    private String userName;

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
