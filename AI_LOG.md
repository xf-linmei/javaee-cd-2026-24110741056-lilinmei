# AI 协作记录（AI_LOG.md）

> 记录格式：时间、工具、目的、提示要点、输出摘要、采纳与修改情况。
> 说明：本表依据《项目进度记录.md》与各文件修改时间追溯整理，并包含本次交付规范化协作；
> 提交前请按实际提交历史（git log）核对记录条数与时间，使其与实际提交匹配。

---

## 1. 协作记录表

| 序号 | 时间 | 工具 | 目的 | 提示要点 | 输出摘要 | 采纳与修改情况 |
|---|---|---|---|---|---|---|
| 1 | 2026-10-22 | AI 编程助手 | 搭建项目骨架、pom 与数据库脚本 | 用 Struts2+Spring+MyBatis 传统 SSM 整合，MySQL 8，9 张表，打 war 部署 Tomcat 9，不用 SpringBoot | `pom.xml`、`web.xml`、`struts.xml`、`applicationContext.xml`、`mybatis-config.xml`、`jdbc.properties`、`sql/heritage.sql` 初版 | 采纳；MySQL 驱动坐标由 `mysql` 修正为 `com.mysql`（BUG-04）；`web.xml` 改 Servlet 4.0 + `el-ignored=false`（BUG-03） |
| 2 | 2026-10-22 ~ 10-27 | AI 编程助手 | 实现 Entity、Mapper 接口与 XML、Service 层 | 严格分层 Action→Service→Mapper；MyBatis 用 `#{}` 预编译；下单放同一事务并防超卖 | 9 个 Entity、9 个 Mapper 接口 + XML、8 个 Service 接口与实现、`Common`（BaseAction/Constant/Page/UploadUtil） | 采纳；扣库存 SQL 加 `AND stock >= #{quantity}`，影响行数 0 抛异常回滚（BUG-07）；事务三件套织入 `com.heritage.service` |
| 3 | 2026-10-27 ~ 10-29 | AI 编程助手 | 实现 Action 层、拦截器、JSP 前后台页面 | 前台商城 + 后台管理；登录/管理员拦截器；JSP + Struts2 标签 + EL + OGNL + Bootstrap5；国风配色 | 13 个 Action、2 个拦截器、2 个 Listener、前台 13 页 + 后台 9 页 + 公共片段、`assets/css/style.css`、17 张演示图 | 采纳并修复多处：Action Bean 改全限定类名（BUG-01）；静态目录 `static` 改 `assets`（BUG-02）；JSTL URI 统一（BUG-06）；XML 注释去 `--`（BUG-11） |
| 4 | 2026-10-29 | AI 编程助手 | 真实数据库集成验证与问题修复 | 跑通登录、检索、下单、取消回补、防超卖、完整状态流转、分类删除保护 | 集成测试输出（见《项目进度记录.md》阶段 4）；验证完删除临时测试类 | 采纳；确认事务回滚与防超卖生效；`initialSize=0` 保证数据库未就绪时容器可部署（BUG-08） |
| 5 | 2026-12-21 | AI 编程助手 | 编写《需求分析说明书》V1.1 与《项目进度记录》 | 明确角色权限矩阵、补非功能需求、每条需求附验收标准与优先级、需求→代码追踪矩阵、把未实现功能列为演进规划 | `需求分析说明书.md`（FR-01~FR-20、5 类非功能需求、业务规则、追踪矩阵、验收测试用例）；`项目进度记录.md` | 采纳；将 V1.0→V1.1 演进与修订说明显式化，避免答辩口径不一致 |
| 6 | 2026-12-21 | AI 编程助手 | V1.1 差异化改造（FR-10/11/17/18/19/20 + Druid 监控） | 订单状态筛选、低库存提示、后台经营概览、购物车全选、商品标签、订单超时自动取消、Druid 监控面板 | 新增 `admin/IndexAction.java`、`listener/OrderTimeoutListener.java` 及对应 Mapper/SQL/JSP；`struts.xml` 排除 `/druid/*` | 采纳并修复：定时任务从 Spring 容器取代理 Bean 保证事务生效（BUG-09）；`mvn clean package` BUILD SUCCESS，9 项静态核验全通过 |
| 7 | 2026-12-23 | AI 编程助手（WorkBuddy） | 按课程仓库目录规范补齐交付文档并脱敏 | 建 `docs/需求`、`docs/设计`、`docs/测试`、`db/`；补架构/数据库/接口/测试/缺陷文档与 AI_LOG；README 补抽题编号与 AI 声明；脱敏密码与绝对路径；修正 .gitignore | 归位《需求分析说明书.md》与 `heritage.sql`；新增 6 份文档；README 与 .gitignore 修订 | 采纳；全部文档依据现有代码与进度记录如实撰写，未虚构运行结果；当时 Tomcat 端到端验收标注为「待执行」（后续见第 8 条） |
| 8 | 2026-12-23 | AI 编程助手（WorkBuddy） | 回填 Tomcat 9 端到端验收结果 | 项目执行人确认第 5 节 8 项验收全部通过，按实测结论如实回填，不编造量化数据 | 更新《测试报告.md》第 1/4/5/6 节、《缺陷登记与回归记录.md》追加 R-04、《项目进度记录.md》四之二补验收结果 | 采纳；仅回填执行人确认的「8 项全部通过」结论，并同步消除文档中「待执行」表述 |

---

## 2. 说明

- **工具**：本项目开发过程使用 AI 编程助手辅助完成代码生成、文档撰写与问题排查，人工负责需求确认、运行验证与最终取舍。
- **一致性声明**：本表记录与 `README.md`「AI 工具使用声明」一致；记录条数应与实际提交历史对应，提交前请按 `git log` 核对补齐。
- **采纳原则**：AI 输出均经编译打包、配置核验与真实数据库集成测试验证后才采纳；发现的问题（BUG-01~BUG-12）已在《docs/测试/缺陷登记与回归记录.md》登记并修复。
