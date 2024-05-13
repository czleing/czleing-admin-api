package com.admin.demo.mapper;


import com.admin.common.annotation.DataColumn;
import com.admin.common.annotation.DataPermission;
import com.admin.common.core.mapper.BaseMapperPlus;
import com.admin.demo.domain.TestTree;
import com.admin.demo.domain.vo.TestTreeVo;

/**
 * 测试树表Mapper接口
 *
 * @author Lion Li
 * @date 2021-07-26
 */
@DataPermission({
    @DataColumn(key = "deptName", value = "dept_id"),
    @DataColumn(key = "userName", value = "user_id")
})
public interface TestTreeMapper extends BaseMapperPlus<TestTreeMapper, TestTree, TestTreeVo> {

}
