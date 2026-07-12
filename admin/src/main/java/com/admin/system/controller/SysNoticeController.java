package com.admin.system.controller;

import java.util.List;
import java.util.Arrays;

import lombok.RequiredArgsConstructor;
import javax.servlet.http.HttpServletResponse;
import javax.validation.constraints.*;
import cn.dev33.satoken.annotation.SaCheckPermission;
import org.springframework.web.bind.annotation.*;
import org.springframework.validation.annotation.Validated;
import com.admin.common.annotation.RepeatSubmit;
import com.admin.common.annotation.Log;
import com.admin.common.core.controller.BaseController;
import com.admin.common.core.domain.R;
import com.admin.common.core.validate.AddGroup;
import com.admin.common.core.validate.EditGroup;
import com.admin.common.enums.BusinessType;
import com.admin.common.utils.poi.ExcelUtil;
import com.admin.system.domain.vo.SysNoticeQuery;
import com.admin.system.domain.SysNotice;
import com.admin.system.domain.vo.SysNoticeVo;
import com.admin.system.domain.bo.SysNoticeBo;
import com.admin.system.service.SysNoticeService;
import com.admin.common.core.page.TableDataInfo;

/**
 * 通知公告
 *
 * @author admin
 * @date 2026-07-12
 */
@Validated
@RequiredArgsConstructor
@RestController
@RequestMapping("/system/notice")
public class SysNoticeController extends BaseController {

    private final SysNoticeService sysNoticeService;

    /**
     * 查询通知公告列表
     */
    @SaCheckPermission("system:notice:list")
    @PostMapping("/list")
    public TableDataInfo<SysNoticeVo> list(@RequestBody SysNoticeQuery bo) {
        return sysNoticeService.queryPageList(bo);
    }

    /**
     * 导出通知公告列表
     */
    @SaCheckPermission("system:notice:export")
    @Log(title = "通知公告", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(@RequestBody SysNoticeQuery bo, HttpServletResponse response) {
        List<SysNoticeVo> list = sysNoticeService.queryList(bo);
        ExcelUtil.exportExcel(list, "通知公告", SysNoticeVo.class, response);
    }

    /**
     * 获取通知公告详细信息
     *
     * @param id 主键
     */
    @SaCheckPermission("system:notice:detail")
    @PostMapping("/detail/{id}")
    public R<SysNoticeVo> getInfo(@NotNull(message = "主键不能为空")
                                     @PathVariable Long id) {
        return R.ok(sysNoticeService.queryById(id));
    }

    /**
     * 新增通知公告
     */
    @SaCheckPermission("system:notice:add")
    @Log(title = "通知公告", businessType = BusinessType.INSERT)
    @RepeatSubmit()
    @PostMapping("/add")
    public R<Void> add(@Validated(AddGroup.class) @RequestBody SysNoticeBo bo) {
        return toAjax(sysNoticeService.insertByBo(bo));
    }

    /**
     * 修改通知公告
     */
    @SaCheckPermission("system:notice:update")
    @Log(title = "通知公告", businessType = BusinessType.UPDATE)
    @RepeatSubmit()
    @PostMapping("/update")
    public R<Void> edit(@Validated(EditGroup.class) @RequestBody SysNoticeBo bo) {
        return toAjax(sysNoticeService.updateByBo(bo));
    }

    /**
     * 启/禁用通知公告
     */
    @SaCheckPermission("system:notice:toggle")
    @Log(title = "通知公告", businessType = BusinessType.UPDATE)
    @PostMapping("/toggle")
    public R<Void> toggle(@RequestBody SysNotice entity) {
        return toAjax(sysNoticeService.toggle(entity));
    }

    /**
     * 删除通知公告
     *
     * @param ids 主键串
     */
    @SaCheckPermission("system:notice:delete")
    @Log(title = "通知公告", businessType = BusinessType.DELETE)
    @PostMapping("/delete/{ids}")
    public R<Void> remove(@NotEmpty(message = "主键不能为空")
                          @PathVariable Long[] ids) {
        return toAjax(sysNoticeService.deleteWithValidByIds(Arrays.asList(ids), true));
    }
}
