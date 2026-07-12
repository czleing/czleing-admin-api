package com.admin.system.service;

import cn.hutool.core.bean.BeanUtil;
import com.admin.common.core.page.TableDataInfo;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.admin.common.exception.ServiceException;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import com.admin.system.domain.vo.SysNoticeQuery;
import com.admin.system.domain.bo.SysNoticeBo;
import com.admin.system.domain.vo.SysNoticeVo;
import com.admin.system.domain.SysNotice;
import com.admin.system.mapper.SysNoticeMapper;
import com.admin.common.utils.StringUtils;

import java.util.List;
import java.util.Map;
import java.util.Collection;

/**
 * 通知公告Service业务层处理
 *
 * @author admin
 * @date 2026-07-12
 */
@Service
@RequiredArgsConstructor
public class SysNoticeService {

    private final SysNoticeMapper baseMapper;

    /**
     * 查询通知公告
     */
    public SysNoticeVo queryById(Long id){
        return baseMapper.selectVoById(id);
    }

    /**
     * 查询通知公告列表
     */
    public TableDataInfo<SysNoticeVo> queryPageList(SysNoticeQuery bo) {
        LambdaQueryWrapper<SysNotice> lqw = buildQueryWrapper(bo);
        Page<SysNoticeVo> result = baseMapper.selectVoPage(bo.getPage().build(), lqw);
        return TableDataInfo.build(result);
    }

    /**
     * 查询通知公告列表
     */
    public List<SysNoticeVo> queryList(SysNoticeQuery bo) {
        LambdaQueryWrapper<SysNotice> lqw = buildQueryWrapper(bo);
        return baseMapper.selectVoList(lqw);
    }

    /**
     * 查询通知公告列表
     */
    public List<SysNoticeVo> queryList(SysNotice bo) {
        return queryList(BeanUtil.toBean(bo, SysNoticeQuery.class));
    }


    private LambdaQueryWrapper<SysNotice> buildQueryWrapper(SysNoticeQuery bo) {
        LambdaQueryWrapper<SysNotice> lqw = Wrappers.lambdaQuery();
        lqw.eq(StringUtils.isNotBlank(bo.getNoticeTitle()), SysNotice::getNoticeTitle, bo.getNoticeTitle());
        lqw.eq(StringUtils.isNotBlank(bo.getNoticeType()), SysNotice::getNoticeType, bo.getNoticeType());
        lqw.eq(bo.getIsEnabled() != null, SysNotice::getIsEnabled, bo.getIsEnabled());
        lqw.in(bo.getIds() != null && bo.getIds().length > 0, SysNotice::getId, bo.getIds());
        return lqw;
    }

    /**
     * 新增通知公告
     */
    public Boolean insertByBo(SysNoticeBo bo) {
        SysNotice add = BeanUtil.toBean(bo, SysNotice.class);
        validEntityBeforeSave(add);
        boolean flag = baseMapper.insert(add) > 0;
        if (flag) {
            bo.setId(add.getId());
        }
        return flag;
    }

    /**
     * 修改通知公告
     */
    public Boolean updateByBo(SysNoticeBo bo) {
        SysNotice update = BeanUtil.toBean(bo, SysNotice.class);
        validEntityBeforeSave(update);
        return baseMapper.updateById(update) > 0;
    }

    /**
     * 保存前的数据校验
     */
    private void validEntityBeforeSave(SysNotice entity){
        //TODO 做一些数据校验,如唯一约束
    }

    /**
     * 启/禁用通知公告
     */
    public int toggle(SysNotice entity) {
        if (entity == null || entity.getId() == null) {
            throw new ServiceException("通知公告id不能为空");
        }
        SysNotice dbEntity = baseMapper.selectById(entity.getId());
        if (dbEntity == null) {
            throw new ServiceException("通知公告不存在");
        }
        SysNotice update = new SysNotice();
        update.setId(dbEntity.getId());
        update.setIsEnabled(!dbEntity.getIsEnabled());
        return baseMapper.updateById(update);
    }

    /**
     * 批量删除通知公告
     */
    public Boolean deleteWithValidByIds(Collection<Long> ids, Boolean isValid) {
        if(isValid){
            //TODO 做一些业务上的校验,判断是否需要校验
        }
        return baseMapper.deleteBatchIds(ids) > 0;
    }
}
