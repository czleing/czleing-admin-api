package com.admin.modules.system.service;

import com.admin.common.core.domain.PageQuery;
import com.admin.common.core.page.TableDataInfo;
import com.admin.modules.system.domain.SysLoginLog;

import java.util.List;

/**
 * 系统访问日志情况信息 服务层
 *
 * @author Lion Li
 */
public interface ISysLoginLogService {


    TableDataInfo<SysLoginLog> selectPageLogininforList(SysLoginLog logininfor, PageQuery pageQuery);

    /**
     * 新增系统登录日志
     *
     * @param logininfor 访问日志对象
     */
    void insertLogininfor(SysLoginLog logininfor);

    /**
     * 查询系统登录日志集合
     *
     * @param logininfor 访问日志对象
     * @return 登录记录集合
     */
    List<SysLoginLog> selectLogininforList(SysLoginLog logininfor);

    /**
     * 批量删除系统登录日志
     *
     * @param infoIds 需要删除的登录日志ID
     * @return 结果
     */
    int deleteLogininforByIds(Long[] infoIds);

    /**
     * 清空系统登录日志
     */
    void cleanLogininfor();
}
