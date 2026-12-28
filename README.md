# 匠集 · 非遗文创电商系统（JavaEE 期末作业）

- **抽题编号**：**AX. 17B**
- **选题题目**：非遗文创作品展示与电商（作品 / 分类 / 下单 / 后台）
- **系统名称**：匠集 · 非遗文创电商系统
- **课程**：JavaEE 开发与实训　|　**学号**：`24110741056`　|　**姓名**：李林美

> 模拟非遗文创作品展示与交易的电商系统，**不接入真实支付**，所有支付环节为模拟操作。
> 技术栈：**Struts2 2.5.33 + Spring 5.3.39 + MyBatis 3.5.13**（传统 SSM，非 SpringBoot），打包为 war，部署到外部 **Tomcat 9** 运行。

---

## AI 工具使用声明

本项目在开发过程中使用了 **AI 编程助手（WorkBuddy）** 辅助完成代码编写、文档撰写、配置排查与问题修复，人工负责需求确认、运行验证与最终取舍。AI 输出均经 Maven 编译打包、配置核验与真实数据库集成测试验证后才采纳。具体协作时间、工具、目的、提示要点、输出摘要及采纳/修改情况详见 **`AI_LOG.md`**；缺陷与修复记录详见 `docs/测试/缺陷登记与回归记录.md`。本声明与 `AI_LOG.md` 记录一致。

---

## 一、系统功能

### 前台用户端
| 模块 | 功能 |
|---|---|
| 首页 | 后台可管理的轮播 Banner、非遗分类导航、热门文创（按销量）、新品推荐（按上架时间） |
| 商品浏览 | 分页展示；支持**非遗分类筛选**、**价格区间筛选**、**商品名称模糊搜索**、销量/最新/价格升降序 |
| 商品详情 | 主图 + 多张详情图切换、非遗文化介绍、库存价格、加入购物车、收藏 / 取消收藏 |
| 用户模块 | 注册、登录、退出、修改个人信息、修改密码（MD5 加密，密码不明文入库） |
| 收货地址 | 新增、编辑、删除、设置默认地址（默认地址唯一） |
| 购物车 | 加入商品、修改数量、删除、勾选结算、**自动计算已选商品总金额** |
| 订单模块 | 结算下单（**Spring 声明式事务**）、模拟支付、我的订单、订单详情、确认收货、取消订单（回补库存） |
| 我的收藏 | 查看已收藏文创、取消收藏 |

### 管理员后台（session 权限校验，非管理员禁止访问）
| 模块 | 功能 |
|---|---|
| 轮播管理 | 上传图片、设置排序、启用/禁用、新增、编辑、删除 |
| 分类管理 | 新增、编辑、删除；**分类下存在商品时禁止删除**（业务校验） |
| 商品管理 | 新增（上传主图 + 多张详情图）、编辑、上架/下架、删除、分页搜索 |
| 用户管理 | 查看全部用户、禁用/启用账号（不能禁用管理员与当前登录账号） |
| 订单管理 | 查看全部订单、**按订单状态筛选**、订单号/收货人搜索、**发货**、查看订单明细 |

### 公共功能
- 文件上传：图片保存到 `webapp/upload` 目录，限制 jpg/jpeg/png、限制 5MB、**UUID 自动重命名**；
- 权限控制：普通用户 `USER`、管理员 `ADMIN`；未登录拦截个人中心/购物车/订单等页面；非管理员拦截后台；
- 预置数据：管理员 `admin/123456`、普通用户 `test/123456`；4 个非遗分类（剪纸、扎染、木雕、银饰）、12 件文创商品、2 条轮播、2 条收货地址、购物车与收藏数据；
- 预置图片：`src/main/webapp/upload/demo/` 下 17 张实拍风格图（12 件商品主图 `p1~p12.png`、3 张工艺细节图 `d1~d3.png`、2 张首页轮播 `banner1~banner2.png`），数据库里存的是相对路径 `/upload/demo/xxx.png`，启动即不裂图。

---

## 二、数据库设计（MySQL 8，库名 `heritage`，9 张表）

| 表名 | 说明 | 主要字段 |
|---|---|---|
| `user` | 用户（前台用户 + 管理员共用） | user_id, username, password, real_name, phone, email, **role**, status, create_time |
| `category` | 非遗分类 | category_id, category_name, category_desc, sort_order, create_time |
| `banner` | 首页轮播 | banner_id, title, image_url, link_url, sort_order, status, create_time |
| `product` | 文创商品 | product_id, category_id, product_name, product_desc, main_image, detail_images, price, stock, sales, status, is_hot, is_new |
| `cart` | 购物车 | cart_id, user_id, product_id, quantity, checked, create_time |
| `address` | 收货地址 | address_id, user_id, receiver, phone, address_detail, is_default |
| `orders` | 订单主表 | order_id, order_no, user_id, total_amount, **status**, receiver, phone, address_detail（收货快照）, remark, create_time, pay_time, send_time, finish_time |
| `order_item` | 订单明细 | item_id, order_id, product_id, product_name, product_image, price, quantity, subtotal（商品快照） |
| `collect` | 我的收藏 | collect_id, user_id, product_id, create_time |

**订单状态：0待付款 → 1待发货 → 2待收货 → 3已完成；4已取消**

建库脚本：`db/heritage.sql`（与 `src/main/resources/sql/heritage.sql` 内容一致，含全部表结构与预置数据，可重复执行重置数据）。详见 `docs/设计/数据库设计说明书.md`。

---

## 三、项目目录结构

```
Heritage/
├─ pom.xml
├─ README.md                 本文件（题目、技术栈、运行步骤、目录说明、AI 声明）
├─ AI_LOG.md                 AI 协作记录（时间/工具/目的/提示/输出/采纳与修改）
├─ .gitignore                排除编译产物、IDE 配置、数据库本地配置与密钥
├─ 项目进度记录.md            开发进度备忘
├─ db/
│  └─ heritage.sql           建库脚本与初始化数据（可一键建库并跑通）
├─ docs/
│  ├─ 需求/
│  │  └─ 需求分析说明书.md     需求规格（功能/非功能清单、验收标准、追踪矩阵）
│  ├─ 设计/
│  │  ├─ 架构设计说明书.md     分层图、调用链（下单/状态机）、事务属性、模块图、部署图、ADR
│  │  ├─ 数据库设计说明书.md   9 张表结构、E-R 图、业务约束
│  │  └─ 接口清单.md           57 个 Action 接口
│  └─ 测试/
│     ├─ 测试用例集.md         主路径/异常路径/权限/安全/状态机边界用例
│     ├─ 测试报告.md           构建、集成与验收结果
│     ├─ 缺陷登记与回归记录.md  缺陷登记与回归验证
│     └─ 演示数据与检查准备.md  标准化演示数据、回滚造数方式、下次检查状态
└─ src/main/
   ├─ java/com/heritage/
   │  ├─ common/       Constant常量  Page分页  UploadUtil上传  BaseAction基类
   │  ├─ listener/     InitListener（启动时加载分类到 application）
   │  ├─ interceptor/  LoginInterceptor  AdminInterceptor
   │  ├─ entity/       User Category Banner Product Cart Address Orders OrderItem Collect
   │  ├─ dao/          9 个 Mapper 接口
   │  ├─ service/      8 个业务接口 + impl 实现（下单事务在 OrderServiceImpl）
   │  └─ action/
   │     ├─ front/     Index Product User Cart Order Address CollectAction
   │     └─ admin/     Banner Category Product User OrderAction
   ├─ resources/
   │  ├─ struts.xml  applicationContext.xml  mybatis-config.xml
   │  ├─ jdbc.properties.example  数据库配置模板（本地复制为 jdbc.properties 填写）
   │  ├─ logback.xml
   │  ├─ mapper/      9 个 XxxMapper.xml
   │  └─ sql/heritage.sql
   └─ webapp/
      ├─ index.jsp（转发到 /index.action）
      ├─ assets/css/style.css   ← 不能叫 static（Struts2 保留前缀，会 404）
      ├─ upload/         上传图片存放目录（banner/、product/、demo/）
      └─ WEB-INF/
         ├─ web.xml
         └─ jsp/
            ├─ front/   首页、商品、登录注册、个人中心、购物车、订单、地址、收藏
            ├─ admin/   商品、分类、轮播、订单、用户管理页面
            └─ common/  页头、页脚、提示信息、商品卡片、后台布局
```

---

## 四、部署指南（含数据库初始化）

### 1. 初始化数据库
```bash
# 在项目根目录执行（Windows 用 cmd，PowerShell 不支持 < 重定向）
mysql -uroot -p --default-character-set=utf8mb4 < db/heritage.sql
```
或在 Navicat / IDEA 数据库控制台中直接执行 `db/heritage.sql` 内容。该脚本会自动 `CREATE DATABASE IF NOT EXISTS heritage`、建 9 张表并写入预置数据（4 个非遗分类、12 件文创商品、admin/test 演示账号），可重复执行重置数据。

初始化后验证：
```bash
mysql -uroot -p -e "USE heritage; SHOW TABLES; SELECT COUNT(*) FROM category; SELECT COUNT(*) FROM product;"
```
应看到 9 张表、4 条分类、12 件商品。`db/heritage.sql` 与 `src/main/resources/sql/heritage.sql` 内容完全一致，可用 `diff -q db/heritage.sql src/main/resources/sql/heritage.sql` 校验。

> 首次运行前，把 `src/main/resources/jdbc.properties.example` 复制为 `src/main/resources/jdbc.properties`，并按本机 MySQL 账号密码填写 `jdbc.username` / `jdbc.password`（该文件含本地凭据，已被 `.gitignore` 排除，不纳入版本库）。

### 2. 打包
```bash
mvn clean package -DskipTests
```
生成 `target/heritage.war`。

### 3. 部署到 Tomcat 9
- 方式 A（推荐，IDEA 内）：Run/Debug Configurations → 添加 **Tomcat Server → Local** → Deployment 中添加 `heritage:war exploded`；
- 方式 B（手工）：把 `target/heritage.war` 复制到 Tomcat 的 `webapps/` 目录，执行 `bin/startup.bat` 启动。

### 4. 访问
```
前台：http://localhost:8080/heritage/
后台：http://localhost:8080/heritage/admin/product_list.action
```
演示账号：
- 管理员：**admin / 123456**（可进入后台）
- 普通用户：**test / 123456**（注册新账号也可以）

### ⚠ 运行环境提醒
Spring 5.3 + Tomcat 9 建议使用 **JDK 8 或 JDK 11** 启动 Tomcat（`JAVA_HOME` 指向 JDK8/11）。
若使用 JDK 17+ 启动，可能出现 `Unable to compile class for JSP` 或 Spring ASM 解析异常——这不是代码问题，切换 JDK 即可。

---

## 五、技术要点说明（作业报告可直接引用）

### 1. 分层与调用链
```
JSP(视图) → Struts2 Filter → Action(控制器) → Service(业务+事务) → Mapper/DAO(MyBatis) → MySQL
                                    ↑ Spring IOC 注入      ↑ Spring AOP 织入事务
```

### 2. Struts2 控制层
- `web.xml` 注册 `StrutsPrepareAndExecuteFilter`（`/*`）；
- `struts.xml` 中 `base` 抽象包定义拦截器栈（`loginStack` / `adminStack`）、全局结果与全局异常映射，`front`（`/`）、`admin`（`/admin`）两个子包继承它；
- 关闭 DMI，所有 Action 方法都用 `method=""` 显式声明；写操作一律 `redirectAction` 跳转（防止刷新重复提交）；
- 表单参数自动注入：页面 `name="product.price"` → Action 的 `Product product` 属性。

### 3. Spring 声明式事务（核心加分点）
`applicationContext.xml` 中配置事务管理器 + `tx:advice` + `aop:config`，把事务织入 `com.heritage.service` 全部方法：

```xml
<tx:method name="createOrder*" propagation="REQUIRED" rollback-for="java.lang.Exception"/>
<tx:method name="get*/list*/find*" read-only="true" propagation="SUPPORTS"/>
```

`OrderServiceImpl.createOrder()` 一个事务内完成：
1. 校验购物车勾选商品、收货地址、商品上架状态与库存；
2. 插入 `orders` 主表（`useGeneratedKeys` 回填自增主键给明细表）；
3. 循环插入 `order_item` 明细（商品名称/主图/单价快照）；
4. 循环扣减库存（`UPDATE ... WHERE stock >= #{quantity}`，**影响行数 0 即抛异常**）；
5. 删除购物车中已购项。

任一步失败 → 抛 `RuntimeException` → **整体回滚**，不会出现"有订单没明细"或"库存被扣但订单没生成"的脏数据，也不会超卖。

### 4. 视图层
- JSP + **Struts2 标签**（`s:form`/`s:textfield`/`s:iterator`/`s:if`/`s:property`）+ **EL**（`${product.price}`）+ **OGNL**（`#session.loginUser.username`、`%{#session.loginUser.phone}`）；
- Bootstrap 5 栅格与组件；前台国风简约（朱红 + 洒金 + 宣纸底），后台简洁清晰。

### 5. 权限控制
- 登录拦截器：未登录访问个人中心/购物车/订单 → 返回 `login` 跳登录页；
- 管理员拦截器：非管理员访问 `/admin/**` → 返回 `noPermission` 提示页；
- 越权防护：购物车/订单/地址操作都校验数据归属（`userId` 一致才允许操作）。

### 6. 文件上传
`UploadUtil` 统一处理：校验大小（5MB）与后缀（jpg/jpeg/png）→ UUID 重命名 → 保存到 `webapp/upload/{banner|product}/` → 返回相对路径；替换或删除商品时同步清理磁盘旧图。

---

## 六、常见问题

| 现象 | 原因与解决 |
|---|---|
| 页面空白、显示 `${...}` 原样文本 | `web.xml` 需为 Servlet 4.0 且开启 EL（本项目已配置 `el-ignored=false`） |
| 启动时报 `Access denied for user 'root'@'localhost'` | `jdbc.properties` 的账号密码与本机 MySQL 不一致 |
| 图片不显示 | 确认 `webapp/upload/` 目录存在且有图片；数据库存的是相对路径，页面自动拼项目名 |
| 后台进不去 | 只有 `role=ADMIN` 的账号可进入后台，请用 `admin/123456` 登录 |
| IDEA 报"找不到某测试文件" | 编译缓存残留，**Build → Rebuild Project** 即可 |
| **页面没样式**（按钮/价格都是默认样式，F12 里 CSS 显示 404） | 静态资源目录**不能命名为 `static`**：Struts2 的 `DefaultStaticContentLoader` 把 `/static`、`/template` 当保留前缀接管，去 jar 里找资源、找不到就返回 404。本项目已改名 `assets/`，若自己新建目录请避开这两个名字 |
| 部署时 `ConflictingBeanDefinitionException` | 前后台有同名 Action 类（如两个 `OrderAction`），`@Controller` 默认短类名会重名。本项目已统一用**全限定类名**作 Bean 名，新增 Action 时照抄即可 |
