package com.admin.system.service;

import com.admin.common.annotation.DataColumn;
import com.admin.common.annotation.DataPermission;
import com.admin.common.constant.ScheduleConstants;
import com.admin.common.core.domain.entity.SysDictData;
import com.admin.common.core.page.TableDataInfo;
import com.admin.common.exception.ServiceException;
import com.admin.common.exception.job.TaskException;
import com.admin.common.utils.BeanCopyUtils;
import com.admin.common.utils.StringUtils;
import com.admin.system.domain.SysJob;
import com.admin.system.domain.vo.SysJobQuery;
import com.admin.system.mapper.SysJobMapper;
import com.admin.task.util.CronUtils;
import com.admin.task.util.ScheduleUtils;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import org.quartz.JobDataMap;
import org.quartz.JobKey;
import org.quartz.Scheduler;
import org.quartz.SchedulerException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.PostConstruct;
import javax.annotation.Resource;
import java.util.List;


/**
 * 定时任务调度信息 服务层
 *
 * @author ruoyi
 */
@Service
public class SysJobService {
    @Autowired
    private Scheduler scheduler;

    @Resource
    private SysJobMapper baseMapper;

    @Value("${startup:false}")
    private boolean startup;

    /**
     * 项目启动时，初始化定时器 主要是防止手动修改数据库导致未同步到定时任务处理（注：不能手动修改数据库ID和任务组名，否则会导致脏数据）
     */
    @PostConstruct
    public void init() throws SchedulerException, TaskException {
        if (!startup) {
            return;
        }
        scheduler.clear();
        LambdaQueryWrapper<SysJob> queryWrapper = new LambdaQueryWrapper<SysJob>()
            .eq(SysJob::getIsDeleted, false);
        List<SysJob> jobList = baseMapper.selectList(queryWrapper);
        for (SysJob job : jobList) {
            ScheduleUtils.createScheduleJob(scheduler, job);
        }
    }

    /**
     * 获取quartz调度器的计划任务列表
     *
     * @param job 调度信息
     * @return
     */
    @DataPermission({
        @DataColumn(key = "userName", value = "u.user_name")
    })
    public List<SysJob> selectJobList(SysJob job) {
        return baseMapper.selectList(new LambdaQueryWrapper<SysJob>());
    }

    public TableDataInfo<SysJob> selectPageJobList(SysJobQuery job) {
        LambdaQueryWrapper<SysJob> lqw = new LambdaQueryWrapper<SysJob>()
            .eq(SysJob::getIsDeleted, false)
            .like(StringUtils.isNotBlank(job.getJobName()), SysJob::getJobName, job.getJobName())
            .like(StringUtils.isNotBlank(job.getInvokeTarget()), SysJob::getInvokeTarget, job.getInvokeTarget())
            .eq(StringUtils.isNotBlank(job.getJobGroup()), SysJob::getJobGroup, job.getJobGroup())
            .eq(job.getIsEnabled() != null, SysJob::getIsEnabled, job.getIsEnabled());
        Page<SysJob> page = baseMapper.selectPage(job.getPage().build(), lqw);
        return TableDataInfo.build(page);
    }

    /**
     * 通过调度任务ID查询调度信息
     *
     * @param jobId 调度任务ID
     * @return 调度任务对象信息
     */

    public SysJob selectJobById(Long jobId) {
        return baseMapper.selectById(jobId);
    }

    /**
     * 暂停任务
     *
     * @param job 调度信息
     */

    @Transactional(rollbackFor = Exception.class)
    public int pauseJob(SysJob job) throws SchedulerException {
        Long jobId = job.getId();
        String jobGroup = job.getJobGroup();
        job.setIsEnabled(false);
        int rows = baseMapper.updateById(job);
        if (rows > 0) {
            scheduler.pauseJob(ScheduleUtils.getJobKey(jobId, jobGroup));
        }
        return rows;
    }

    /**
     * 恢复任务
     *
     * @param job 调度信息
     */

    @Transactional(rollbackFor = Exception.class)
    public int resumeJob(SysJob job) throws SchedulerException {
        Long jobId = job.getId();
        String jobGroup = job.getJobGroup();
        job.setIsEnabled(true);
        int rows = baseMapper.updateById(job);
        if (rows > 0) {
            scheduler.resumeJob(ScheduleUtils.getJobKey(jobId, jobGroup));
        }
        return rows;
    }

    /**
     * 删除任务后，所对应的trigger也将被删除
     *
     * @param job 调度信息
     */

    @Transactional(rollbackFor = Exception.class)
    public int deleteJob(SysJob job) throws SchedulerException {
        Long jobId = job.getId();
        String jobGroup = job.getJobGroup();
        int rows = baseMapper.deleteById(jobId);
        if (rows > 0) {
            scheduler.deleteJob(ScheduleUtils.getJobKey(jobId, jobGroup));
        }
        return rows;
    }

    /**
     * 批量删除调度信息
     *
     * @param jobIds 需要删除的任务ID
     * @return 结果
     */
    @Transactional(rollbackFor = Exception.class)
    public void deleteJobByIds(Long[] jobIds) throws SchedulerException {
        for (Long jobId : jobIds) {
            SysJob job = baseMapper.selectVoById(jobId);
            deleteJob(job);
        }
    }

    @Transactional(rollbackFor = Exception.class)
    public int toggle(SysJob job) throws SchedulerException {
        if (job == null || job.getId() == null) {
            throw new ServiceException("任务id不能为空");
        }
        SysJob entity = baseMapper.selectById(job.getId());
        if (entity == null) {
            throw new ServiceException("任务不存在");
        }
        if (entity.getIsEnabled()) {
            return pauseJob(entity);
        } else {
            return resumeJob(entity);
        }
    }

    /**
     * 立即运行任务
     *
     * @param job 调度信息
     */
    @Transactional(rollbackFor = Exception.class)
    public boolean run(SysJob job) throws SchedulerException {
        boolean result = false;
        Long jobId = job.getId();
        String jobGroup = job.getJobGroup();
        SysJob properties = selectJobById(job.getId());
        // 参数
        JobDataMap dataMap = new JobDataMap();
        dataMap.put(ScheduleConstants.TASK_PROPERTIES, properties);
        JobKey jobKey = ScheduleUtils.getJobKey(jobId, jobGroup);
        if (scheduler.checkExists(jobKey)) {
            result = true;
            scheduler.triggerJob(jobKey, dataMap);
        }
        return result;
    }

    /**
     * 新增任务
     *
     * @param job 调度信息 调度信息
     */
    @Transactional(rollbackFor = Exception.class)
    public int insertJob(SysJob job) throws SchedulerException, TaskException {
        job.setIsEnabled(false);
        int rows = baseMapper.insert(job);
        if (rows > 0) {
            ScheduleUtils.createScheduleJob(scheduler, job);
        }
        return rows;
    }

    /**
     * 更新任务的时间表达式
     *
     * @param job 调度信息
     */
    @Transactional(rollbackFor = Exception.class)
    public int updateJob(SysJob job) throws SchedulerException, TaskException {
        SysJob properties = selectJobById(job.getId());
        job.setIsEnabled(properties.getIsEnabled());
        int rows = baseMapper.updateById(job);
        if (rows > 0) {
            updateSchedulerJob(job, properties.getJobGroup());
        }
        return rows;
    }

    /**
     * 更新任务
     *
     * @param job      任务对象
     * @param jobGroup 任务组名
     */
    public void updateSchedulerJob(SysJob job, String jobGroup) throws SchedulerException, TaskException {
        Long jobId = job.getId();
        // 判断是否存在
        JobKey jobKey = ScheduleUtils.getJobKey(jobId, jobGroup);
        if (scheduler.checkExists(jobKey)) {
            // 防止创建时存在数据问题 先移除，然后在执行创建操作
            scheduler.deleteJob(jobKey);
        }
        ScheduleUtils.createScheduleJob(scheduler, job);
    }

    /**
     * 校验cron表达式是否有效
     *
     * @param cronExpression 表达式
     * @return 结果
     */
    public boolean checkCronExpressionIsValid(String cronExpression) {
        return CronUtils.isValid(cronExpression);
    }
}
