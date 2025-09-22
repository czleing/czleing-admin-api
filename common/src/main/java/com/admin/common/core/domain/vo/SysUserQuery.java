package com.admin.common.core.domain.vo;

import com.admin.common.core.domain.PageQuery;
import com.admin.common.core.domain.entity.SysUser;
import lombok.Data;

import java.util.List;

/**
 * 查询对象
 *
 * @author admin
 * @date 2025/6/10 10:13
 */
@Data
public class SysUserQuery extends SysUser {
    private static final long serialVersionUID = 1L;

    /**
     * ids，按勾选导出时使用
     */
    private Long[] ids;

    /**
     * 是否使用数据权限
     */
    private Boolean dataAuth = Boolean.TRUE;

    /**
     * 排除的用户类型
     */
    private List<String> excludeUserTypes;

    /**
     * 用户名
     */
    private String[] userNames;

    /**
     * 部门id下所有用户
     */
    private String deptIdTree;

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
