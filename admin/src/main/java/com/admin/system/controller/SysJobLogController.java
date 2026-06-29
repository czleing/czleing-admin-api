package com.admin.system.controller;

import cn.dev33.satoken.annotation.SaCheckPermission;
import com.admin.common.annotation.Log;
import com.admin.common.annotation.RepeatSubmit;
import com.admin.common.core.controller.BaseController;
import com.admin.common.core.domain.R;
import com.admin.common.core.page.TableDataInfo;
import com.admin.common.core.validate.AddGroup;
import com.admin.common.core.validate.EditGroup;
import com.admin.common.enums.BusinessType;
import com.admin.common.utils.poi.ExcelUtil;
import com.admin.system.domain.SysJobLog;
import com.admin.system.domain.bo.SysJobLogBo;
import com.admin.system.domain.vo.SysJobLogQuery;
import com.admin.system.service.SysJobLogService;
import lombok.RequiredArgsConstructor;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import javax.validation.constraints.NotEmpty;
import javax.validation.constraints.NotNull;
import java.util.Arrays;
import java.util.List;

/**
 * 定时任务调度日志
 *
 * @author admin
 * @date 2025-06-13
 */
@Validated
@RequiredArgsConstructor
@RestController
@RequestMapping("/system/job/log")
public class SysJobLogController extends BaseController {

    private final SysJobLogService sysJobLogService;

    /**
     * 查询定时任务调度日志列表
     */
    @SaCheckPermission("system:jobLog:list")
    @PostMapping("/list")
    public TableDataInfo<SysJobLog> list(@RequestBody SysJobLogQuery bo) {
        return sysJobLogService.queryPageList(bo);
    }

    /**
     * 导出定时任务调度日志列表
     */
    @SaCheckPermission("system:jobLog:export")
    @Log(title = "定时任务调度日志", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(@RequestBody SysJobLogQuery bo, HttpServletResponse response) {
        List<SysJobLog> list = sysJobLogService.queryList(bo);
        ExcelUtil.exportExcel(list, "定时任务调度日志", SysJobLog.class, response);
    }

    /**
     * 获取定时任务调度日志详细信息
     *
     * @param jobLogId 主键
     */
    @SaCheckPermission("system:jobLog:detail")
    @PostMapping("/detail/{jobLogId}")
    public R<SysJobLog> getInfo(@NotNull(message = "主键不能为空")
                                @PathVariable Long jobLogId) {
        return R.ok(sysJobLogService.queryById(jobLogId));
    }

    /**
     * 新增定时任务调度日志
     */
    @SaCheckPermission("system:jobLog:add")
    @Log(title = "定时任务调度日志", businessType = BusinessType.INSERT)
    @RepeatSubmit()
    @PostMapping("/add")
    public R<Void> add(@Validated(AddGroup.class) @RequestBody SysJobLog bo) {
        return toAjax(sysJobLogService.insertByBo(bo));
    }

    /**
     * 修改定时任务调度日志
     */
    @SaCheckPermission("system:jobLog:update")
    @Log(title = "定时任务调度日志", businessType = BusinessType.UPDATE)
    @RepeatSubmit()
    @PostMapping("/update")
    public R<Void> edit(@Validated(EditGroup.class) @RequestBody SysJobLogBo bo) {
        return toAjax(sysJobLogService.updateByBo(bo));
    }

    /**
     * 删除定时任务调度日志
     *
     * @param jobLogIds 主键串
     */
    @SaCheckPermission("system:jobLog:delete")
    @Log(title = "定时任务调度日志", businessType = BusinessType.DELETE)
    @PostMapping("/delete/{jobLogIds}")
    public R<Void> remove(@NotEmpty(message = "主键不能为空")
                          @PathVariable Long[] jobLogIds) {
        return toAjax(sysJobLogService.deleteWithValidByIds(Arrays.asList(jobLogIds), true));
    }
}
