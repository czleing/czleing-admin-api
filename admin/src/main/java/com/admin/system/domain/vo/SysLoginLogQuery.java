package com.admin.system.domain.vo;

import com.admin.common.core.domain.PageQuery;
import com.admin.system.domain.SysLoginLog;
import lombok.Data;

import java.util.Date;

/**
 * 查询对象
 *
 * @author admin
 * @date 2025/6/10 09:32
 */
@Data
public class SysLoginLogQuery extends SysLoginLog {
    private static final long serialVersionUID = 1L;

    /**
     * ids，按勾选导出时使用
     */
    private Long[] ids;

    private Date loginTimeBegin;

    private Date loginTimeEnd;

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
