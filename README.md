# base-api
### [若依-单体-后端服务](https://gitee.com/y_project/RuoYi)
### 后台管理系统

### 基于若依单体后端服务，做了一些修改，规范了一些字段类型、命名和使用方式，如下：
- 化繁为简，去掉了 RestFull 规范，统一使用 Post 请求
- 去掉多余的 Service 接口层 IXxxService
- 是否类字段统一使用 Boolean 类型，字段名统一使用 isXxxx 命名
- 规范 0、1 的意义，统一使用 0 代表否定，1 代表肯定
- 数据表主键字段后续统一命名为 id，状态 status 的[0=正常、1=停用]统一改为是否启用 is_enabled[true、false]
- 去掉了多余的 ruoyi 前缀
- 其他优化
