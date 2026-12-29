CREATE TABLE `eas_base_course`  (
  `id` int(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '课程id',
  `coursename` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '课程名',
  `synopsis` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '课程简介',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `eas_class`  (
  `id` int(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `classes` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '班级',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `eas_course`  (
  `id` int(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `start_date` date NULL DEFAULT NULL COMMENT '开设日期',
  `end_date` date NULL DEFAULT NULL COMMENT '结束日期',
  `class_hour` smallint(6) NULL DEFAULT NULL COMMENT '总课时',
  `test_mode` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '考核方式',
  `student_num` int(20) NULL DEFAULT NULL COMMENT '学生数量',
  `choice_num` int(20) NULL DEFAULT 0 COMMENT '选课人数',
  `complete` int(20) UNSIGNED NULL DEFAULT 0 COMMENT '是否是完成的课程',
  `t_id` int(20) UNSIGNED NOT NULL COMMENT '外键-教师号',
  `base_course_id` int(20) UNSIGNED NOT NULL COMMENT '外键-课程号',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `techer_msg`(`t_id`) USING BTREE,
  INDEX `course_mag`(`base_course_id`) USING BTREE,
  CONSTRAINT `course_mag` FOREIGN KEY (`base_course_id`) REFERENCES `eas_base_course` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `techer_msg` FOREIGN KEY (`t_id`) REFERENCES `eas_teacher` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `eas_notice`  (
  `id` int(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '标题',
  `author` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '作者',
  `content` varchar(1000) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '内容',
  `type` int(20) NOT NULL DEFAULT 3 COMMENT '权限',
  `releasedate` date NOT NULL COMMENT '发布日期',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `eas_permission`  (
  `id` int(20) NOT NULL COMMENT '功能id',
  `text` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '功能名称',
  `type` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '功能类型',
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '路径',
  `percode` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '别名',
  `parentid` int(20) NULL DEFAULT NULL COMMENT '父级编号',
  `sortstring` int(20) NULL DEFAULT NULL COMMENT '进行排序',
  `available` int(20) NULL DEFAULT NULL COMMENT '是否启用',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `eas_role`  (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '角色id',
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '角色名称',
  `available` int(20) NOT NULL DEFAULT 0 COMMENT '是否启用',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `eas_role_permission`  (
  `id` int(20) NOT NULL AUTO_INCREMENT,
  `eas_role_id` int(20) NOT NULL COMMENT '角色id',
  `eas_permission_id` int(20) NOT NULL COMMENT '功能id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 508 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `eas_score`  (
  `id` int(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `score` int(255) NOT NULL DEFAULT 0 COMMENT '考试分数',
  `result` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '考试结果',
  `s_id` int(20) UNSIGNED NOT NULL COMMENT '学生id',
  `c_id` int(20) UNSIGNED NOT NULL COMMENT '课程id',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `student_msg`(`s_id`) USING BTREE,
  INDEX `course_msg`(`c_id`) USING BTREE,
  CONSTRAINT `course_msg` FOREIGN KEY (`c_id`) REFERENCES `eas_course` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `student_msg` FOREIGN KEY (`s_id`) REFERENCES `eas_student` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `eas_student`  (
  `id` int(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `username` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '账号',
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '姓名',
  `sex` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '性别',
  `birthday` date NULL DEFAULT NULL COMMENT '出生日期',
  `phone` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '电话号码',
  `class_id` int(20) UNSIGNED NULL DEFAULT NULL COMMENT '班级id',
  `motto` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '座右铭',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `username`(`username`) USING BTREE,
  INDEX `class_msg`(`class_id`) USING BTREE,
  CONSTRAINT `class_msg` FOREIGN KEY (`class_id`) REFERENCES `eas_class` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `username` FOREIGN KEY (`username`) REFERENCES `eas_user` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `eas_teacher`  (
  `id` int(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `username` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '教师姓名',
  `sex` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '性别',
  `birthday` date NULL DEFAULT NULL COMMENT '出生年月',
  `phone` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '电话',
  `education` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '学历',
  `motto` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '座右铭',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_name`(`username`) USING BTREE,
  CONSTRAINT `user_name` FOREIGN KEY (`username`) REFERENCES `eas_user` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `eas_user`  (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '用户id',
  `username` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '账号',
  `password` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `salt` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '盐值',
  `locked` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '是否锁定',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `username`(`username`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

CREATE TABLE `eas_user_role`  (
  `id` int(20) NOT NULL AUTO_INCREMENT,
  `eas_user_id` int(20) NOT NULL COMMENT '用户id',
  `eas_role_id` int(20) NOT NULL DEFAULT 1000 COMMENT '角色id',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `userid`(`eas_user_id`) USING BTREE,
  INDEX `roleid`(`eas_role_id`) USING BTREE,
  CONSTRAINT `roleid` FOREIGN KEY (`eas_role_id`) REFERENCES `eas_role` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `userid` FOREIGN KEY (`eas_user_id`) REFERENCES `eas_user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 64 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;