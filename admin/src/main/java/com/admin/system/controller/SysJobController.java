package com.admin.system.controller;

import cn.dev33.satoken.annotation.SaCheckPermission;
import com.admin.common.annotation.Log;
import com.admin.common.constant.Constants;
import com.admin.common.core.controller.BaseController;
import com.admin.common.core.domain.R;
import com.admin.common.core.domain.entity.SysDictType;
import com.admin.common.core.page.TableDataInfo;
import com.admin.common.enums.BusinessType;
import com.admin.common.exception.job.TaskException;
import com.admin.common.utils.StringUtils;
import com.admin.common.utils.poi.ExcelUtil;
import com.admin.system.domain.SysJob;
import com.admin.system.domain.vo.SysJobQuery;
import com.admin.system.service.SysJobService;
import com.admin.task.util.CronUtils;
import com.admin.task.util.ScheduleUtils;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.quartz.SchedulerException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * 调度任务信息操作处理
 *
 * @author ruoyi
 */
@Slf4j
@RequiredArgsConstructor
@RestController
@RequestMapping("/system/job")
public class SysJobController extends BaseController {
    @Autowired
    private SysJobService jobService;

    /**
     * 查询定时任务列表
     */
    @SaCheckPermission("system:job:list")
    @PostMapping("/list")
    public TableDataInfo list(@RequestBody SysJobQuery sysJob) {
        return jobService.selectPageJobList(sysJob);
    }

    /**
     * 导出定时任务列表
     */
    @SaCheckPermission("system:job:export")
    @Log(title = "定时任务", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SysJob sysJob) {
        List<SysJob> list = jobService.selectJobList(sysJob);
        ExcelUtil.exportExcel(list, "定时任务", SysJob.class, response);
    }

    /**
     * 获取定时任务详细信息
     */
    @SaCheckPermission("system:job:list")
    @PostMapping(value = "/detail/{jobId}")
    public R getInfo(@PathVariable("jobId") Long jobId) {
        return R.ok(jobService.selectJobById(jobId));
    }

    /**
     * 新增定时任务
     */
    @SaCheckPermission("system:job:add")
    @Log(title = "定时任务", businessType = BusinessType.INSERT)
    @PostMapping(value = "add")
    public R add(@RequestBody SysJob job) throws SchedulerException, TaskException {
        if (!CronUtils.isValid(job.getCronExpression())) {
            return R.fail(job.getJobName() + "'失败，Cron表达式不正确");
        } else if (StringUtils.containsIgnoreCase(job.getInvokeTarget(), Constants.LOOKUP_RMI)) {
            return R.fail(job.getJobName() + "'失败，目标字符串不允许'rmi'调用");
        } else if (StringUtils.containsAnyIgnoreCase(job.getInvokeTarget(), new String[]{Constants.LOOKUP_LDAP, Constants.LOOKUP_LDAPS})) {
            return R.fail(job.getJobName() + "'失败，目标字符串不允许'ldap(s)'调用");
        } else if (StringUtils.containsAnyIgnoreCase(job.getInvokeTarget(), new String[]{Constants.HTTP, Constants.HTTPS})) {
            return R.fail(job.getJobName() + "'失败，目标字符串不允许'http(s)'调用");
        } else if (StringUtils.containsAnyIgnoreCase(job.getInvokeTarget(), Constants.JOB_ERROR_STR)) {
            return R.fail(job.getJobName() + "'失败，目标字符串存在违规");
        } else if (!ScheduleUtils.whiteList(job.getInvokeTarget())) {
            return R.fail(job.getJobName() + "'失败，目标字符串不在白名单内");
        }
        job.setCreateBy(getUsername());
        return toAjax(jobService.insertJob(job));
    }

    /**
     * 修改定时任务
     */
    @SaCheckPermission("system:job:update")
    @Log(title = "定时任务", businessType = BusinessType.UPDATE)
    @PostMapping(value = "update")
    public R edit(@RequestBody SysJob job) throws SchedulerException, TaskException {
        if (!CronUtils.isValid(job.getCronExpression())) {
            return R.fail(job.getJobName() + "'失败，Cron表达式不正确");
        } else if (StringUtils.containsAnyIgnoreCase(job.getInvokeTarget(), new String[]{Constants.HTTP, Constants.HTTPS})) {
            return R.fail(job.getJobName() + "'失败，目标字符串不允许'http(s)'调用");
        } else if (StringUtils.containsAnyIgnoreCase(job.getInvokeTarget(), Constants.JOB_ERROR_STR)) {
            return R.fail(job.getJobName() + "'失败，目标字符串存在违规");
        } else if (!ScheduleUtils.whiteList(job.getInvokeTarget())) {
            return R.fail(job.getJobName() + "'失败，目标字符串不在白名单内");
        }
        job.setUpdateBy(getUsername());
        return toAjax(jobService.updateJob(job));
    }

    /**
     * 启/禁用
     */
    @SaCheckPermission("system:job:toggle")
    @Log(title = "定时任务", businessType = BusinessType.UPDATE)
    @PostMapping("/toggle")
    public R<Void> toggle(@RequestBody SysJob job) throws SchedulerException {
        return toAjax(jobService.toggle(job));
    }

    /**
     * 定时任务立即执行一次
     */
    @SaCheckPermission("system:job:run")
    @Log(title = "定时任务", businessType = BusinessType.UPDATE)
    @PostMapping("/run")
    public R<Void> run(@RequestBody SysJob job) throws SchedulerException {
        boolean result = jobService.run(job);
        return result ? R.ok() : R.fail();
    }

    /**
     * 删除定时任务
     */
    @SaCheckPermission("system:job:remove")
    @Log(title = "定时任务", businessType = BusinessType.DELETE)
    @PostMapping("/delete/{jobIds}")
    public R<Void> remove(@PathVariable Long[] jobIds) throws SchedulerException {
        jobService.deleteJobByIds(jobIds);
        return R.ok();
    }
}
