package com.admin.system.mapper;

import com.admin.common.core.mapper.BaseMapperPlus;
import com.admin.system.domain.SysUserRole;

import java.util.List;

/**
 * 用户与角色关联表 数据层
 *
 * @author Lion Li
 */
public interface SysUserRoleMapper extends BaseMapperPlus<SysUserRoleMapper, SysUserRole, SysUserRole> {

    List<Long> selectUserIdsByRoleId(Long roleId);

    List<Long> selectUserIdsByRoleKey(String roleKey);
}
