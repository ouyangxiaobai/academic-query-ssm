# 教务信息查询与课程统计系统

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/52352) · [GitHub](https://github.com/ouyangxiaobai/academic-query-ssm) · [Gitee](https://gitee.com/asdfasdasdfe/academic-query-ssm)

教务系统按班级和课程组织信息，区分课程基础资料与开课记录。EasClassController 维护班级，EasCourseController 查询课程，EasEchartController 为统计图提供数据。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 教务登录

![教务登录](docs/1.png)

### 统计图表

![统计图表](docs/2.png)

### 课程查询

![课程查询](docs/3.png)

### 数据对比

![数据对比](docs/4.png)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 12 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE eas CHARACTER SET utf8mb4;
USE eas;
SOURCE schema.sql;
~~~

## 部署应用

在 [数据库配置](src/main/resources/db.properties) 填写 db.url、db.username 和 db.password。编译目标为 Java 7。使用 JDK 8 和 Maven 3，在 pom.xml 所在目录运行 `mvn clean package`，将 target 下的 WAR 部署至 Tomcat 8.5，按实际上下文路径访问。

请勿将本机数据库口令提交到仓库。

## 功能检查

录入一个测试班级和两门课程，按班级查询，再核对统计图与列表中的课程数量。

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
