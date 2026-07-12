
--
-- 1、用户信息表
--
CREATE TABLE `sys_user` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `dept_id` bigint DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'sys_user' COMMENT '用户类型（sys_user系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '密码',
  `is_enabled` tinyint(1) DEFAULT '1' COMMENT '是否启用（0:否，1:是）',
  `is_deleted` tinyint(1) DEFAULT '0' COMMENT '是否删除(0:否，1:是)',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime DEFAULT NULL COMMENT '最后登录时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户信息表';

--
-- 初始化用户表数据
--
INSERT INTO `sys_user` VALUES (1,103,'admin','超级管理员','sys_user','','15888888888','1','','$2a$10$zQxR0NQDT5uD85znOHMn1.JXec/KPJm.LSCBxKaDnVyjOoI/EueW2',1,0,'127.0.0.1','2024-02-22 14:05:37','admin','2023-11-23 11:34:38','admin','2024-02-22 14:05:37','管理员'),(1759874766193635330,1760201103181643777,'developer','开发人员','sys_user','123@qq.com','13800138000','1','','$2a$10$zQxR0NQDT5uD85znOHMn1.JXec/KPJm.LSCBxKaDnVyjOoI/EueW2',0,0,'',NULL,'admin','2024-02-20 17:36:56','admin','2024-02-22 15:11:20','开发人员');

--
-- 2、部门表
--
CREATE TABLE `sys_dept` (
  `dept_id` bigint NOT NULL COMMENT '部门id',
  `parent_id` bigint DEFAULT '0' COMMENT '父部门id',
  `ancestors` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '部门名称',
  `sort` int DEFAULT '1' COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '邮箱',
  `is_enabled` tinyint(1) DEFAULT '1' COMMENT '是否启用',
  `is_deleted` tinyint(1) DEFAULT '0' COMMENT '是否删除',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='部门表';

--
-- 初始化部门表数据
--
INSERT INTO `sys_dept` VALUES (100,0,'0','总部',0,'管理员','15888888888','',1,0,'admin','2023-11-23 11:34:37','admin','2023-11-23 16:24:16'),(101,100,'0,100','深圳总公司',1,'管理员','15888888888','',1,0,'admin','2023-11-23 11:34:37','',NULL),(102,100,'0,100','长沙分公司',2,'管理员','15888888888','',1,0,'admin','2023-11-23 11:34:38','',NULL),(103,101,'0,100,101','研发部门',1,'管理员','15888888888','',1,0,'admin','2023-11-23 11:34:38','',NULL),(104,101,'0,100,101','市场部门',2,'管理员','15888888888','',1,0,'admin','2023-11-23 11:34:38','',NULL),(105,101,'0,100,101','测试部门',3,'管理员','15888888888','',1,0,'admin','2023-11-23 11:34:38','',NULL),(106,101,'0,100,101','财务部门',4,'管理员','15888888888','',1,0,'admin','2023-11-23 11:34:38','',NULL),(107,101,'0,100,101','运维部门',5,'管理员','15888888888','',1,0,'admin','2023-11-23 11:34:38','',NULL),(108,102,'0,100,102','市场部门',1,'管理员','15888888888','',1,0,'admin','2023-11-23 11:34:38','',NULL),(109,102,'0,100,102','财务部门',2,'管理员','15888888888','',1,0,'admin','2023-11-23 11:34:38','',NULL),(1760201103181643777,102,'0,100,102','技术部',3,'张三','13333333333','123@123.com',1,0,'admin','2024-02-21 15:13:41','admin','2024-02-21 15:13:41');


--
-- 3、菜单权限表
--
CREATE TABLE `sys_menu` (
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint DEFAULT '0' COMMENT '父菜单ID',
  `sort` int DEFAULT '1' COMMENT '排序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '组件路径',
  `query_param` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '路由参数json对象字符串',
  `is_frame` tinyint(1) DEFAULT '0' COMMENT '是否为外链（0否 1是）',
  `is_cache` tinyint(1) DEFAULT '1' COMMENT '是否缓存（0否 1是）',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `is_hidden` tinyint(1) DEFAULT '0' COMMENT '是否隐藏（0否 1是）',
  `is_enabled` tinyint(1) DEFAULT '1' COMMENT '是否启用（0否 1是）',
  `permission` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '备注',
  `need_login` tinyint(1) DEFAULT '1' COMMENT '是否需要登录才能访问',
  PRIMARY KEY (`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='菜单权限表';

--
-- 初始化菜单表数据
--

INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `sort`, `path`, `component`, `query_param`, `is_frame`, `is_cache`, `menu_type`, `is_hidden`, `is_enabled`, `permission`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`, `need_login`) VALUES
(1, '系统管理', 0, 99, 'system', 'RouterView', '', 0, 0, 'M', 0, 1, '', 'SettingFilled', 'admin', '2023-11-23 11:34:39', 'admin', '2024-02-19 16:13:14', '系统管理目录', 1),
(2, '系统监控', 0, 97, 'monitor', 'RouterView', '', 0, 0, 'M', 0, 0, '', '', 'admin', '2023-11-23 11:34:39', 'admin', '2025-01-06 15:12:15', '系统监控目录', 1),
(3, '系统工具', 0, 98, 'tool', '', '', 0, 0, 'M', 0, 0, '', 'ToolOutlined', 'admin', '2023-11-23 11:34:39', 'admin', '2025-01-10 17:25:51', '系统工具目录', 1),
(100, '用户管理', 1, 1, 'user', 'modules/system/user/index', '', 0, 1, 'C', 0, 1, 'system:user:list', 'TeamOutlined', 'admin', '2023-11-23 11:34:39', 'admin', '2024-02-19 16:14:18', '用户管理菜单', 1),
(101, '角色管理', 1, 2, 'role', 'modules/system/role/index', '', 0, 1, 'C', 0, 1, 'system:role:list', 'SolutionOutlined', 'admin', '2023-11-23 11:34:39', 'admin', '2024-02-19 16:15:24', '角色管理菜单', 1),
(102, '菜单管理', 1, 3, 'menu', 'modules/system/menu/index', '', 0, 1, 'C', 0, 1, 'system:menu:list', 'BarsOutlined', 'admin', '2023-11-23 11:34:39', 'admin', '2024-02-19 16:16:06', '菜单管理菜单', 1),
(103, '部门管理', 1, 4, 'dept', 'modules/system/dept/index', '', 0, 0, 'C', 0, 1, 'system:dept:list', 'ClusterOutlined', 'admin', '2023-11-23 11:34:40', 'admin', '2024-02-19 16:18:38', '部门管理菜单', 1),
(104, '岗位管理', 1, 5, 'post', 'modules/system/post/index', '', 0, 0, 'C', 0, 1, 'system:post:list', 'IdcardOutlined', 'admin', '2023-11-23 11:34:40', 'admin', '2024-05-15 22:29:08', '岗位管理菜单', 1),
(105, '字典管理', 1, 6, 'dict', 'modules/system/dict/index', '', 0, 1, 'C', 0, 1, 'system:dict:list', 'HddOutlined', 'admin', '2023-11-23 11:34:40', 'admin', '2024-02-19 16:17:40', '字典管理菜单', 1),
(106, '参数设置', 1, 7, 'config', 'modules/system/config/index', '', 0, 0, 'C', 0, 0, 'system:config:list', '', 'admin', '2023-11-23 11:34:40', 'admin', '2024-01-28 19:48:18', '参数设置菜单', 1),
(107, '通知公告', 1, 8, 'notice', 'modules/system/notice/index', '', 0, 0, 'C', 0, 1, 'system:notice:list', '', 'admin', '2023-11-23 11:34:40', 'admin', '2024-01-28 19:48:24', '通知公告菜单', 1),
(108, '日志管理', 1, 9, 'log', '', '', 0, 0, 'M', 0, 1, '', 'FileTextOutlined', 'admin', '2023-11-23 11:34:40', 'admin', '2025-01-09 20:48:24', '日志管理菜单', 1),
(109, '在线用户', 2, 1, 'online', 'modules/monitor/online/index', '', 0, 0, 'C', 0, 0, 'monitor:online:list', '', 'admin', '2023-11-23 11:34:40', 'admin', '2025-01-06 15:05:36', '在线用户菜单', 1),
(112, '缓存列表', 2, 6, 'cacheList', 'modules/monitor/cache/list', '', 0, 0, 'C', 0, 0, 'monitor:cache:list', '', 'admin', '2023-11-23 11:34:40', 'admin', '2025-01-06 15:05:43', '缓存列表菜单', 1),
(113, '缓存监控', 2, 5, 'cache', 'modules/monitor/cache/index', '', 0, 0, 'C', 0, 0, 'monitor:cache:list', '', 'admin', '2023-11-23 11:34:40', 'admin', '2025-01-06 15:05:40', '缓存监控菜单', 1),
(118, '文件管理', 1, 10, 'oss', 'modules/system/oss/index', '', 0, 0, 'C', 0, 0, 'system:oss:list', '', 'admin', '2023-11-23 11:34:40', 'admin', '2024-01-28 19:48:29', '文件管理菜单', 1),
(500, '操作日志', 108, 1, 'operate', 'modules/system/log/operate-log/index', '', 0, 0, 'C', 0, 1, 'system:operlog:list', '', 'admin', '2023-11-23 11:34:41', 'admin', '2025-01-10 17:58:29', '操作日志菜单', 1),
(501, '登录日志', 108, 2, 'login', 'modules/system/log/login-log/index', '', 0, 0, 'C', 0, 1, 'monitor:loginlog:list', '', 'admin', '2023-11-23 11:34:41', 'admin', '2025-01-10 17:58:37', '登录日志菜单', 1),
(1001, '用户详情', 100, 1, '', '', '', 0, 0, 'F', 0, 1, 'system:user:detail', '', 'admin', '2023-11-23 11:34:41', 'admin', '2024-02-19 16:53:00', '', 1),
(1002, '用户新增', 100, 2, '', '', '', 0, 0, 'F', 0, 1, 'system:user:add', '', 'admin', '2023-11-23 11:34:41', '', NULL, '', 1),
(1003, '用户修改', 100, 3, '', '', '', 0, 0, 'F', 0, 1, 'system:user:update', '', 'admin', '2023-11-23 11:34:41', '', NULL, '', 1),
(1004, '用户删除', 100, 4, '', '', '', 0, 0, 'F', 0, 1, 'system:user:delete', '', 'admin', '2023-11-23 11:34:41', '', NULL, '', 1),
(1005, '用户导出', 100, 5, '', '', '', 0, 0, 'F', 0, 1, 'system:user:export', '', 'admin', '2023-11-23 11:34:41', '', NULL, '', 1),
(1006, '用户导入', 100, 6, '', '', '', 0, 0, 'F', 0, 1, 'system:user:import', '', 'admin', '2023-11-23 11:34:41', '', NULL, '', 1),
(1007, '重置密码', 100, 7, '', '', '', 0, 0, 'F', 0, 1, 'system:user:resetPwd', '', 'admin', '2023-11-23 11:34:41', '', NULL, '', 1),
(1008, '启/禁用', 100, 8, '', '', '', 0, 0, 'F', 0, 1, 'system:user:toggle', '', 'admin', '2023-11-23 11:34:41', '', NULL, '', 1),
(1010, '角色查询', 101, 1, '', '', '', 0, 0, 'F', 0, 1, 'system:role:detail', '', 'admin', '2023-11-23 11:34:41', '', NULL, '', 1),
(1011, '角色新增', 101, 2, '', '', '', 0, 0, 'F', 0, 1, 'system:role:add', '', 'admin', '2023-11-23 11:34:41', '', NULL, '', 1),
(1012, '角色修改', 101, 3, '', '', '', 0, 0, 'F', 0, 1, 'system:role:update', '', 'admin', '2023-11-23 11:34:41', '', NULL, '', 1),
(1013, '角色删除', 101, 4, '', '', '', 0, 0, 'F', 0, 1, 'system:role:delete', '', 'admin', '2023-11-23 11:34:41', '', NULL, '', 1),
(1014, '角色导出', 101, 5, '', '', '', 0, 0, 'F', 0, 1, 'system:role:export', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1015, '启/禁用', 101, 6, '', '', '', 0, 0, 'F', 0, 1, 'system:role:toggle', '', 'admin', '2023-11-23 11:34:41', '', NULL, '', 1),
(1020, '菜单查询', 102, 1, '', '', '', 0, 0, 'F', 0, 1, 'system:menu:detail', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1021, '菜单新增', 102, 2, '', '', '', 0, 0, 'F', 0, 1, 'system:menu:add', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1022, '菜单修改', 102, 3, '', '', '', 0, 0, 'F', 0, 1, 'system:menu:update', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1023, '菜单删除', 102, 4, '', '', '', 0, 0, 'F', 0, 1, 'system:menu:delete', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1024, '启/禁用', 102, 5, '', '', '', 0, 0, 'F', 0, 1, 'system:menu:toggle', '', 'admin', '2023-11-23 11:34:41', '', NULL, '', 1),
(1030, '部门查询', 103, 1, '', '', '', 0, 0, 'F', 0, 1, 'system:dept:detail', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1031, '部门新增', 103, 2, '', '', '', 0, 0, 'F', 0, 1, 'system:dept:add', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1032, '部门修改', 103, 3, '', '', '', 0, 0, 'F', 0, 1, 'system:dept:update', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1033, '部门删除', 103, 4, '', '', '', 0, 0, 'F', 0, 1, 'system:dept:delete', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1034, '启/禁用', 103, 5, '', '', '', 0, 0, 'F', 0, 1, 'system:dept:toggle', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1040, '岗位查询', 104, 1, '', '', '', 0, 0, 'F', 0, 1, 'system:post:detail', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1041, '岗位新增', 104, 2, '', '', '', 0, 0, 'F', 0, 1, 'system:post:add', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1042, '岗位修改', 104, 3, '', '', '', 0, 0, 'F', 0, 1, 'system:post:update', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1043, '岗位删除', 104, 4, '', '', '', 0, 0, 'F', 0, 1, 'system:post:delete', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1044, '岗位导出', 104, 5, '', '', '', 0, 0, 'F', 0, 1, 'system:post:export', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1045, '岗位导出', 104, 6, '', '', '', 0, 0, 'F', 0, 1, 'system:post:toggle', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1050, '字典查询', 105, 1, NULL, '', '', 0, 0, 'F', 0, 1, 'system:dict:detail', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1051, '字典新增', 105, 2, NULL, '', '', 0, 0, 'F', 0, 1, 'system:dict:add', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1052, '字典修改', 105, 3, NULL, '', '', 0, 0, 'F', 0, 1, 'system:dict:update', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1053, '字典删除', 105, 4, NULL, '', '', 0, 0, 'F', 0, 1, 'system:dict:delete', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1054, '字典导出', 105, 5, NULL, '', '', 0, 0, 'F', 0, 1, 'system:dict:export', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1055, '启/禁用', 105, 6, NULL, '', '', 0, 0, 'F', 0, 1, 'system:dict:toggle', '', 'admin', '2023-11-23 11:34:42', '', NULL, '', 1),
(1060, '参数查询', 106, 1, NULL, '', '', 0, 0, 'F', 0, 0, 'system:config:detail', '', 'admin', '2023-11-23 11:34:43', '', NULL, '', 1),
(1061, '参数新增', 106, 2, NULL, '', '', 0, 0, 'F', 0, 0, 'system:config:add', '', 'admin', '2023-11-23 11:34:43', '', NULL, '', 1),
(1062, '参数修改', 106, 3, NULL, '', '', 0, 0, 'F', 0, 0, 'system:config:update', '', 'admin', '2023-11-23 11:34:43', '', NULL, '', 1),
(1063, '参数删除', 106, 4, NULL, '', '', 0, 0, 'F', 0, 0, 'system:config:delete', '', 'admin', '2023-11-23 11:34:43', '', NULL, '', 1),
(1064, '参数导出', 106, 5, NULL, '', '', 0, 0, 'F', 0, 0, 'system:config:export', '', 'admin', '2023-11-23 11:34:43', '', NULL, '', 1),
(1070, '公告查询', 107, 1, NULL, '', '', 0, 0, 'F', 0, 1, 'system:notice:detail', '', 'admin', '2023-11-23 11:34:43', '', NULL, '', 1),
(1071, '公告新增', 107, 2, NULL, '', '', 0, 0, 'F', 0, 1, 'system:notice:add', '', 'admin', '2023-11-23 11:34:43', '', NULL, '', 1),
(1072, '公告修改', 107, 3, NULL, '', '', 0, 0, 'F', 0, 1, 'system:notice:update', '', 'admin', '2023-11-23 11:34:43', '', NULL, '', 1),
(1073, '公告删除', 107, 4, NULL, '', '', 0, 0, 'F', 0, 1, 'system:notice:delete', '', 'admin', '2023-11-23 11:34:43', '', NULL, '', 1),
(1080, '操作查询', 500, 1, '', '', '', 0, 0, 'F', 0, 1, 'system:operlog:detail', '', 'admin', '2023-11-23 11:34:43', 'admin', '2025-01-10 18:44:11', '', 1),
(1081, '操作删除', 500, 2, '', '', '', 0, 0, 'F', 0, 1, 'system:operlog:delete', '', 'admin', '2023-11-23 11:34:43', 'admin', '2025-01-10 18:44:16', '', 1),
(1082, '日志导出', 500, 4, '', '', '', 0, 0, 'F', 0, 1, 'system:operlog:export', '', 'admin', '2023-11-23 11:34:43', 'admin', '2025-01-10 21:38:47', '', 1),
(1090, '登录查询', 501, 1, '', '', '', 0, 0, 'F', 0, 1, 'system: loginlog:detail', '', 'admin', '2023-11-23 11:34:43', 'admin', '2025-01-09 22:28:20', '', 1),
(1091, '登录删除', 501, 2, '', '', '', 0, 0, 'F', 0, 1, 'system:loginlog:delete', '', 'admin', '2023-11-23 11:34:43', 'admin', '2025-01-09 22:29:25', '', 1),
(1092, '日志导出', 501, 3, '', '', '', 0, 0, 'F', 0, 1, 'system:loginlog:export', '', 'admin', '2023-11-23 11:34:43', 'admin', '2025-01-09 22:29:18', '', 1),
(1093, '账户解锁', 501, 4, '', '', '', 0, 0, 'F', 0, 1, 'system:loginlog:unlock', '', 'admin', '2023-11-23 11:34:43', 'admin', '2025-01-09 22:29:33', '', 1),
(1100, '在线查询', 109, 1, NULL, '', '', 0, 0, 'F', 0, 0, 'monitor:online:detail', '', 'admin', '2023-11-23 11:34:43', '', NULL, '', 1),
(1101, '批量强退', 109, 2, NULL, '', '', 0, 0, 'F', 0, 0, 'monitor:online:batchLogout', '', 'admin', '2023-11-23 11:34:43', '', NULL, '', 1),
(1102, '单条强退', 109, 3, NULL, '', '', 0, 0, 'F', 0, 0, 'monitor:online:forceLogout', '', 'admin', '2023-11-23 11:34:43', '', NULL, '', 1),
(1130, '文件查询', 118, 1, NULL, '', '', 0, 0, 'F', 0, 1, 'system:oss:detail', '', 'admin', '2023-11-23 11:34:44', '', NULL, '', 1),
(1131, '文件上传', 118, 2, NULL, '', '', 0, 0, 'F', 0, 1, 'system:oss:upload', '', 'admin', '2023-11-23 11:34:44', '', NULL, '', 1),
(1132, '文件下载', 118, 3, NULL, '', '', 0, 0, 'F', 0, 1, 'system:oss:download', '', 'admin', '2023-11-23 11:34:44', '', NULL, '', 1),
(1133, '文件删除', 118, 4, NULL, '', '', 0, 0, 'F', 0, 1, 'system:oss:delete', '', 'admin', '2023-11-23 11:34:44', '', NULL, '', 1),
(1134, '配置添加', 118, 5, NULL, '', '', 0, 0, 'F', 0, 1, 'system:oss:add', '', 'admin', '2023-11-23 11:34:44', '', NULL, '', 1),
(1135, '配置编辑', 118, 6, NULL, '', '', 0, 0, 'F', 0, 1, 'system:oss:update', '', 'admin', '2023-11-23 11:34:44', '', NULL, '', 1),
(1136, '定时任务管理', 1, 11, 'job', 'modules/system/job/index', NULL, 0, 0, 'C', 0, 1, 'system:job:list', 'ClockCircleOutlined', 'admin', '2026-06-28 23:10:51', 'admin', '2026-06-28 23:11:59', '', 1);
(1137, '定时任务详情', 1136, 1, '', '', '', 0, 0, 'F', 0, 1, 'system:job:detail', '', 'admin', '2026-06-28 23:13:07', 'admin', '2026-06-28 23:14:56', '', 1);
(1138, '定时任务新增', 1136, 2, '', '', '', 0, 0, 'F', 0, 1, 'system:job:add', '', 'admin', '2026-06-28 23:14:06', 'admin', '2026-06-28 23:14:06', '', 1);
(1139, '定时任务修改', 1136, 3, '', '', '', 0, 0, 'F', 0, 1, 'system:job:update', '', 'admin', '2026-06-28 23:14:38', 'admin', '2026-06-28 23:14:38', '', 1);
(1140, '定时任务删除', 1136, 4, '', '', '', 0, 0, 'F', 0, 1, 'system:job:delete', '', 'admin', '2026-06-28 23:15:23', 'admin', '2026-06-28 23:15:23', '', 1);
(1141, '定时任务运行', 1136, 5, '', '', '', 0, 0, 'F', 0, 1, 'system:job:run', '', 'admin', '2026-06-28 23:16:02', 'admin', '2026-06-28 23:16:02', '', 1);
(1142, '定时任务启/禁用', 1136, 6, '', '', '', 0, 0, 'F', 0, 1, 'system:job:toggle', '', 'admin', '2026-06-28 23:17:13', 'admin', '2026-06-28 23:17:13', '', 1);
(1143, '定时任务日志管理', 1, 12, 'job/log', 'modules/system/job/log/index', NULL, 0, 0, 'C', 0, 1, 'system:jobLog:list', 'FieldTimeOutlined', 'admin', '2026-06-29 21:44:15', 'admin', '2026-06-29 21:44:42', '', 1);
(1144, '定时任务日志详情', 1143, 1, '', '', '', 0, 0, 'F', 0, 1, 'system:jobLog:detail', '', 'admin', '2026-06-29 21:45:27', 'admin', '2026-06-29 21:48:01', '', 1);
(1145, '定时任务日志导出', 1143, 2, '', '', '', 0, 0, 'F', 0, 1, 'system:jobLog:export', '', 'admin', '2026-06-29 21:46:57', 'admin', '2026-06-29 21:47:52', '', 1);
(1146, '定时任务日志删除', 1143, 3, '', '', '', 0, 0, 'F', 0, 1, 'system:jobLog:delete', '', 'admin', '2026-06-29 21:47:42', 'admin', '2026-06-29 21:47:42', '', 1);

--
-- 4、字典类型表
--
CREATE TABLE `sys_dict_type` (
  `dict_id` bigint NOT NULL COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典类型',
  `is_enabled` tinyint(1) DEFAULT '1' COMMENT '是否启用',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`),
  UNIQUE KEY `dict_type` (`dict_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='字典类型表';

--
-- 初始字典类型表数据
--
INSERT INTO sys_dict_type VALUES
	 (1,'用户性别','sys_user_sex',1,'admin','2023-11-23 11:34:54','admin','2024-02-17 17:56:22','用户性别列表'),
	 (7,'通知类型','sys_notice_type',1,'admin','2023-11-23 11:34:54','admin','2024-02-19 10:09:16','通知类型列表'),
	 (9,'操作类型','sys_oper_type',1,'admin','2023-11-23 11:34:54','admin','2024-02-19 10:09:19','操作类型列表'),
	 (10,'成功状态','sys_common_status',1,'admin','2023-11-23 11:34:55','admin','2024-02-19 10:19:46','成功、失败'),
	 (12,'代码生成状态','gen_status',1,'admin','2024-04-05 16:26:27','admin','2024-04-05 16:26:27','0：未生成，1：已生成'),
	 (13,'定时任务组名','sys_job_group',1,'admin','2024-04-05 16:26:27','admin','2024-04-05 16:26:27','');


--
-- 5、字典数据表
--
CREATE TABLE `sys_dict_data` (
  `dict_code` bigint NOT NULL COMMENT '字典编码',
  `dict_sort` int DEFAULT '0' COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `tag_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '表格tag类型',
  `is_default` tinyint(1) DEFAULT '0' COMMENT '是否默认',
  `is_enabled` tinyint(1) DEFAULT '1' COMMENT '是否启用',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='字典数据表';

--
-- 初始化字典数据表数据
--
INSERT INTO sys_dict_data VALUES
	 (1,1,'男','1','sys_user_sex','','',1,1,'admin','2023-11-23 11:34:55','admin','2024-02-17 17:57:39','性别男'),
	 (2,2,'女','2','sys_user_sex','','',0,1,'admin','2023-11-23 11:34:55','admin','2024-02-17 17:57:43','性别女'),
	 (3,3,'未知','0','sys_user_sex','','',0,1,'admin','2023-11-23 11:34:55','admin','2024-02-17 17:57:46','性别未知'),
	 (14,1,'通知','1','sys_notice_type','','warning',1,1,'admin','2023-11-23 11:34:55','',NULL,'通知'),
	 (15,2,'公告','2','sys_notice_type','','success',0,1,'admin','2023-11-23 11:34:55','',NULL,'公告'),
	 (18,1,'新增','1','sys_oper_type','','processing',0,1,'admin','2023-11-23 11:34:56','admin','2024-03-13 22:55:15','新增操作'),
	 (19,2,'修改','2','sys_oper_type','','processing',0,1,'admin','2023-11-23 11:34:56','admin','2024-03-13 22:55:03','修改操作'),
	 (20,3,'删除','3','sys_oper_type','','error',0,1,'admin','2023-11-23 11:34:56','admin','2024-03-13 22:55:23','删除操作'),
	 (21,4,'授权','4','sys_oper_type','','warning',0,1,'admin','2023-11-23 11:34:56','admin','2024-03-13 22:55:32','授权操作'),
	 (22,5,'导出','5','sys_oper_type','','warning',0,1,'admin','2023-11-23 11:34:56','admin','2024-02-19 10:08:41','导出操作'),
	 (23,6,'导入','6','sys_oper_type','','warning',0,1,'admin','2023-11-23 11:34:56','admin','2024-02-19 10:08:44','导入操作'),
	 (24,7,'强退','7','sys_oper_type','','error',0,1,'admin','2023-11-23 11:34:56','admin','2024-03-13 22:55:46','强退操作'),
	 (25,8,'生成代码','8','sys_oper_type','','warning',0,1,'admin','2023-11-23 11:34:56','admin','2024-02-19 10:08:50','生成操作'),
	 (26,9,'清空数据','9','sys_oper_type','','error',0,1,'admin','2023-11-23 11:34:56','admin','2024-03-13 22:55:55','清空操作'),
	 (27,1,'成功','1','sys_common_status','','success',0,1,'admin','2023-11-23 11:34:56','admin','2024-03-13 22:47:11','正常状态'),
	 (28,2,'失败','0','sys_common_status','','error',0,1,'admin','2023-11-23 11:34:56','admin','2024-03-13 22:47:19','停用状态'),
	 (29,99,'其他','0','sys_oper_type','','default',0,1,'admin','2023-11-23 11:34:56','admin','2024-03-13 22:56:02','其他操作'),
	 (35,1,'未生成','0','gen_status',NULL,'processing',0,1,'admin','2024-04-05 16:43:25','admin','2024-04-05 16:43:25',NULL),
	 (36,2,'已生成','1','gen_status',NULL,'success',0,1,'admin','2024-04-05 16:45:12','admin','2024-04-05 16:45:12',NULL),
	 (37,1,'组1','1','sys_job_group',NULL,'gold', 0, 1, 'admin', '2026-06-28 20:39:26', 'admin', '2026-06-28 20:39:26', NULL);


--
-- 6、角色信息表
--
CREATE TABLE `sys_role` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) DEFAULT '1' COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) DEFAULT '1' COMMENT '部门树选择项是否关联显示',
  `is_enabled` tinyint(1) NOT NULL DEFAULT '1' COMMENT '是否启用',
  `is_deleted` tinyint(1) DEFAULT '0' COMMENT '是否删除',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='角色信息表';

--
-- 初始化角色信息表数据
--
INSERT INTO `sys_role` VALUES (1,'超级管理员','admin',1,'1',1,1,1,0,'admin','2023-11-23 11:34:39','',NULL,'超级管理员'),(2,'系统管理员','SystemManager',2,'1',1,1,1,0,'admin','2023-11-23 11:34:39','admin','2024-02-22 11:06:18','普通角色'),(1729431829557075970,'系统用户','SystemUser',3,'1',1,1,1,0,'admin','2023-11-28 17:27:34','admin','2023-11-28 17:27:34',NULL);

--
-- 7、角色和部门关联表
--
CREATE TABLE `sys_role_dept` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`,`dept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='角色和部门关联表';

--
-- 8、角色和菜单关联表
--
CREATE TABLE `sys_role_menu` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`,`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='角色和菜单关联表';

--
-- 初始化角色和菜单关联表
--
INSERT INTO `sys_role_menu` VALUES (2,100),(2,101),(2,103),(2,105),(2,1001),(2,1002),(2,1003),(2,1004),(2,1005),(2,1006),(2,1007),(2,1010),(2,1011),(2,1012),(2,1013),(2,1014),(2,1030),(2,1031),(2,1032),(2,1033),(2,1050),(2,1051),(2,1052),(2,1053),(2,1054);

--
-- 9、参数配置表
--
CREATE TABLE `sys_config` (
  `config_id` bigint NOT NULL COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '参数键值',
  `config_type` tinyint(1) DEFAULT '0' COMMENT '是否系统内置',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  `is_deleted` tinyint(1) DEFAULT '0' COMMENT '是否删除',
  PRIMARY KEY (`config_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='参数配置表';

--
-- 初始化参数配置
--
INSERT INTO `sys_config` VALUES (2,'用户管理-账号初始密码','sys.user.initPassword','123456',1,'admin','2023-11-23 11:34:57','',NULL,'初始化密码 123456','0'),(4,'账号自助-验证码开关','sys.account.captchaEnabled','true',1,'admin','2023-11-23 11:34:57','',NULL,'是否开启验证码功能（true开启，false关闭）','0');

--
-- 10、系统访问记录
--
CREATE TABLE `sys_login_log` (
  `info_id` bigint NOT NULL COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '操作系统',
  `status` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '登录状态（字典：sys_common_status）',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '提示消息',
  `login_time` datetime DEFAULT NULL COMMENT '访问时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`info_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='系统登录日志';

--
-- 11、通知公告表
--
CREATE TABLE `sys_notice` (
  `notice_id` bigint NOT NULL COMMENT '公告ID',
  `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告标题',
  `notice_type` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告类型（字典: sys_nontice_type 1通知 2公告）',
  `notice_content` longblob COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  `is_deleted` tinyint(1) DEFAULT '0' COMMENT '是否删除',
  PRIMARY KEY (`notice_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='通知公告表';

--
-- 12、操作日志记录
--
CREATE TABLE `sys_oper_log` (
  `oper_id` bigint NOT NULL COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '模块标题',
  `business_type` varchar(10) DEFAULT '0' COMMENT '业务类型（字典 sys_oper_type）',
  `method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '请求方式',
  `operator_type` int DEFAULT '0' COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '返回参数',
  `status` int DEFAULT '0' COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime DEFAULT NULL COMMENT '操作时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`oper_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='操作日志记录';

--
-- 13、对象存储表
--
CREATE TABLE `sys_oss` (
  `oss_id` bigint NOT NULL COMMENT '对象存储主键',
  `file_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '文件名',
  `original_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '原名',
  `file_suffix` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '文件后缀名',
  `url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'URL地址',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '上传人',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新人',
  `service` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'minio' COMMENT '服务商',
  `is_deleted` tinyint(1) DEFAULT '0' COMMENT '是否删除(0:否，1:是)',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`oss_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='OSS对象存储表';

--
-- 14、对象存储配置表
--
CREATE TABLE `sys_oss_config` (
  `oss_config_id` bigint NOT NULL COMMENT '主建',
  `config_key` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '配置key',
  `access_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT 'accessKey',
  `secret_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '秘钥',
  `bucket_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '桶名称',
  `prefix` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '前缀',
  `endpoint` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '访问站点',
  `domain` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '自定义域名',
  `is_https` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'N' COMMENT '是否https（Y=是,N=否）',
  `region` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '域',
  `access_policy` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '1' COMMENT '桶权限类型(0=private 1=public 2=custom)',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '1' COMMENT '状态（0=正常,1=停用）',
  `ext1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '扩展字段',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  `is_deleted` tinyint(1) DEFAULT '0' COMMENT '是否删除(0:否，1:是)',
  PRIMARY KEY (`oss_config_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='对象存储配置表';

--
-- 初始化对象存储配置表
--
INSERT INTO `sys_oss_config` VALUES (1,'minio','ruoyi','ruoyi123','ruoyi','','127.0.0.1:9000','','N','','1','0','','admin','2023-11-23 11:34:58','admin','2023-11-23 11:34:58',NULL,'0'),(2,'qiniu','XXXXXXXXXXXXXXX','XXXXXXXXXXXXXXX','ruoyi','','s3-cn-north-1.qiniucs.com','','N','','1','1','','admin','2023-11-23 11:34:58','admin','2023-11-23 11:34:58',NULL,'0'),(3,'aliyun','XXXXXXXXXXXXXXX','XXXXXXXXXXXXXXX','ruoyi','','oss-cn-beijing.aliyuncs.com','','N','','1','1','','admin','2023-11-23 11:34:58','admin','2023-11-23 11:34:58',NULL,'0'),(4,'qcloud','XXXXXXXXXXXXXXX','XXXXXXXXXXXXXXX','ruoyi-1250000000','','cos.ap-beijing.myqcloud.com','','N','ap-beijing','1','1','','admin','2023-11-23 11:34:58','admin','2023-11-23 11:34:58',NULL,'0'),(5,'image','ruoyi','ruoyi123','ruoyi','image','127.0.0.1:9000','','N','','1','1','','admin','2023-11-23 11:34:58','admin','2023-11-23 11:34:58',NULL,'0');

--
-- 15、岗位信息表
--
CREATE TABLE `sys_post` (
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int COMMENT '显示顺序',
  `is_enabled` tinyint(1) NOT NULL DEFAULT 1 COMMENT '是否启用',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='岗位信息表';

--
-- 初始化岗位信息表
--
INSERT INTO `sys_post` VALUES (1,'ceo','董事长',1,1,'admin','2023-11-23 11:34:38','',NULL,''),(2,'se','项目经理',2,1,'admin','2023-11-23 11:34:38','',NULL,''),(3,'hr','人力资源',3,1,'admin','2023-11-23 11:34:38','',NULL,''),(4,'user','普通员工',4,1,'admin','2023-11-23 11:34:39','',NULL,'');
--
-- 16、用户与岗位关联表
--
CREATE TABLE `sys_user_post` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`,`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户与岗位关联表';

--
-- 17、用户和角色关联表
--
CREATE TABLE `sys_user_role` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`,`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户和角色关联表';

--
-- 初始化用户和角色关联表
--
INSERT INTO `sys_user_role` VALUES (1,1),(2,2),(1759874766193635330,2);

--
-- 18、代码生成业务表
--
CREATE TABLE `gen_table` (
  `table_id` bigint NOT NULL COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成功能作者',
  `parent_menu_id` bigint DEFAULT NULL,
  `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '1' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '/' COMMENT '后端生成路径',
  `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '其它生成选项',
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '状态（0：未生成；1：已生成）',
  `menu_ids_json` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  `gen_ui_path` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '前端代码生成路径，前端项目根目录',
  `gen_controller` int DEFAULT '1' COMMENT '是否生成controller',
  `gen_service` int DEFAULT '1' COMMENT '是否生成service',
  `gen_page` int DEFAULT '1' COMMENT '是否生成页面',
  `gen_menu` int DEFAULT '1' COMMENT '是否生成菜单',
  PRIMARY KEY (`table_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='代码生成业务表';

--
-- 19、代码生成业务表字段
--
CREATE TABLE `gen_table_column` (
  `column_id` bigint NOT NULL COMMENT '编号',
  `table_id` bigint DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '字典类型',
  `sort` int DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='代码生成业务表字段';

--
-- 20、定时任务表
--
CREATE TABLE `sys_job` (
  `id` bigint NOT NULL COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` tinyint(1) DEFAULT '1' COMMENT '是否并发执行',
  `is_enabled` tinyint(1) DEFAULT '1' COMMENT '是否启用',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '备注信息',
  `is_deleted` tinyint(1) DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='定时任务调度表';


--
-- 21、定时任务记录表
--

CREATE TABLE `sys_job_log` (
  `id` bigint NOT NULL COMMENT '任务日志ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '执行状态（字典：sys_common_statu，1成功 0失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '异常信息',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `start_time` datetime DEFAULT NULL,
  `stop_time` datetime DEFAULT NULL,
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '创建者',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='定时任务调度日志表';
