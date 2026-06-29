package com.admin.system.service;

import cn.hutool.core.bean.BeanUtil;
import com.admin.common.core.page.TableDataInfo;
import com.admin.common.utils.StringUtils;
import com.admin.system.domain.SysJobLog;
import com.admin.system.domain.bo.SysJobLogBo;
import com.admin.system.domain.vo.SysJobLogQuery;
import com.admin.system.mapper.SysJobLogMapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.Collection;
import java.util.List;

/**
 * 定时任务调度日志Service业务层处理
 *
 * @author admin
 * @date 2025-06-13
 */
@Service
@RequiredArgsConstructor
public class SysJobLogService {

    private final SysJobLogMapper baseMapper;

    /**
     * 查询定时任务调度日志
     */
    public SysJobLog queryById(Long jobLogId){
        return baseMapper.selectVoById(jobLogId);
    }

    /**
     * 查询定时任务调度日志列表
     */
    public TableDataInfo<SysJobLog> queryPageList(SysJobLogQuery bo) {
        LambdaQueryWrapper<SysJobLog> lqw = buildQueryWrapper(bo).orderByDesc(SysJobLog::getCreateTime);
        Page<SysJobLog> result = baseMapper.selectVoPage(bo.getPage().build(), lqw);
        return TableDataInfo.build(result);
    }

    /**
     * 查询定时任务调度日志列表
     */
    public List<SysJobLog> queryList(SysJobLogQuery bo) {
        LambdaQueryWrapper<SysJobLog> lqw = buildQueryWrapper(bo);
        return baseMapper.selectVoList(lqw);
    }

    /**
     * 查询定时任务调度日志列表
     */
    public List<SysJobLog> queryList(SysJobLog bo) {
        return queryList(BeanUtil.toBean(bo, SysJobLogQuery.class));
    }


    private LambdaQueryWrapper<SysJobLog> buildQueryWrapper(SysJobLogQuery bo) {
        LambdaQueryWrapper<SysJobLog> lqw = Wrappers.lambdaQuery();
        lqw.like(StringUtils.isNotBlank(bo.getJobName()), SysJobLog::getJobName, bo.getJobName());
        lqw.eq(StringUtils.isNotBlank(bo.getJobGroup()), SysJobLog::getJobGroup, bo.getJobGroup());
        lqw.eq(StringUtils.isNotBlank(bo.getInvokeTarget()), SysJobLog::getInvokeTarget, bo.getInvokeTarget());
        lqw.eq(StringUtils.isNotBlank(bo.getJobMessage()), SysJobLog::getJobMessage, bo.getJobMessage());
        lqw.eq(StringUtils.isNotBlank(bo.getStatus()), SysJobLog::getStatus, bo.getStatus());
        lqw.eq(StringUtils.isNotBlank(bo.getExceptionInfo()), SysJobLog::getExceptionInfo, bo.getExceptionInfo());
        lqw.in(bo.getIds() != null && bo.getIds().length > 0, SysJobLog::getId, bo.getIds());
        lqw.orderByDesc(SysJobLog::getStartTime);
        return lqw;
    }

    /**
     * 新增定时任务调度日志
     */
    public Boolean insertByBo(SysJobLog bo) {
        SysJobLog add = BeanUtil.toBean(bo, SysJobLog.class);
        validEntityBeforeSave(add);
        boolean flag = baseMapper.insert(add) > 0;
        if (flag) {
            bo.setId(add.getId());
        }
        return flag;
    }

    /**
     * 修改定时任务调度日志
     */
    public Boolean updateByBo(SysJobLogBo bo) {
        SysJobLog update = queryById(bo.getId());
        BeanUtil.copyProperties(bo, update);
        validEntityBeforeSave(update);
        return baseMapper.updateById(update) > 0;
    }

    /**
     * 保存前的数据校验
     */
    private void validEntityBeforeSave(SysJobLog entity){
        //TODO 做一些数据校验,如唯一约束
    }

    /**
     * 批量删除定时任务调度日志
     */
    public Boolean deleteWithValidByIds(Collection<Long> ids, Boolean isValid) {
        if(isValid){
            //TODO 做一些业务上的校验,判断是否需要校验
        }
        return baseMapper.deleteBatchIds(ids) > 0;
    }
}
