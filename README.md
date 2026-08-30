# HarmonyCourseLab

<div align="center">

# HarmonyOS 操作系统课程设计

### HarmonyOS Application Development Practice

基于 **HarmonyOS 6.1 + ArkTS + ArkUI** 开发的操作系统课程设计项目

**科学计算器 · 本地通讯录 · 本地数据持久化 · HarmonyOS 应用开发实践**

</div>

---

## 📖 项目简介

`HarmonyCourseLab` 是一个基于 HarmonyOS 开发的操作系统课程设计项目。

项目以 HarmonyOS 应用程序开发实践为基础，使用 ArkTS 与 ArkUI 完成移动端应用开发，并结合 HarmonyOS 提供的 Preferences 与 RelationalStore 实现本地数据持久化。

当前已经完成课程设计任务一中的两个核心应用：

- 🧮 科学计算器
- 👤 本地通讯录

在完成课程设计基础要求的同时，本项目还进一步实现了科学函数、自定义函数、计算历史、数据持久化、联系人 CRUD、搜索、分组、收藏、输入校验等扩展功能。

项目主要用于学习和实践：

- HarmonyOS 应用体系结构
- ArkTS 编程
- ArkUI 声明式 UI
- Navigation 页面导航
- Preferences 数据持久化
- RelationalStore 关系型数据库
- CRUD 数据管理
- 应用生命周期
- 输入校验与异常处理
- UI 设计与交互
- 软件测试
- Git / GitHub 版本管理

---

# 🎯 课程设计目标

本项目对应 HarmonyOS 应用程序开发实践课程设计。

主要目标包括：

1. 配置 HarmonyOS 应用开发环境；
2. 熟悉 HarmonyOS 应用程序工程结构；
3. 掌握 ArkTS 与 ArkUI 基础开发方式；
4. 完成具有实际功能的 HarmonyOS 应用；
5. 掌握页面导航与状态管理；
6. 掌握本地数据存储与关系型数据库；
7. 对应用进行功能测试和异常测试；
8. 为后续操作系统进程调度机制设计奠定基础。

---

# 🏗️ 系统功能结构

```text
HarmonyCourseLab
│
├── 🏠 项目主页
│
├── 🧮 科学计算器
│   │
│   ├── 基础四则运算
│   ├── 运算优先级
│   ├── 括号运算
│   ├── 小数与正负数
│   ├── 百分比
│   ├── 科学函数
│   ├── DEG / RAD
│   ├── 任意次幂
│   ├── 自定义函数
│   ├── 计算历史
│   ├── 异常处理
│   └── Preferences 本地持久化
│
└── 👤 本地通讯录
    │
    ├── 联系人列表
    ├── 添加联系人
    ├── 联系人详情
    ├── 编辑联系人
    ├── 删除联系人
    ├── 删除二次确认
    ├── 联系人搜索
    ├── 联系人分组
    ├── 分组筛选
    ├── 联系人收藏
    ├── 收藏筛选
    ├── 收藏优先排序
    ├── 手机号校验
    ├── 邮箱校验
    ├── 重复手机号检查
    └── RelationalStore 数据持久化
```

---

# 🧮 一、科学计算器

科学计算器模块不仅实现了课程设计要求中的基础计算，同时扩展实现了完整的科学计算、自定义函数以及计算历史等功能。

---

## 1. 基础运算

支持：

- 加法 `+`
- 减法 `-`
- 乘法 `×`
- 除法 `÷`
- 小数
- 正负数
- 百分比 `%`
- 括号 `( )`
- 运算优先级
- 任意次幂 `xʸ`

### 测试示例

```text
2 + 3 × 4 = 14

(2 + 3) × 4 = 20

1.5 + 2.3 = 3.8

10 ÷ 4 = 2.5
```

系统能够正确按照数学运算优先级完成表达式求值。

---

## 2. 科学计算功能

当前支持以下科学函数：

| 功能 | 说明 |
| --- | --- |
| `sin` | 正弦函数 |
| `cos` | 余弦函数 |
| `tan` | 正切函数 |
| `ln` | 自然对数 |
| `log` | 常用对数 |
| `√x` | 平方根 |
| `x²` | 平方 |
| `xʸ` | 任意次幂 |
| `1/x` | 倒数 |
| `\|x\|` | 绝对值 |
| `n!` | 阶乘 |
| `π` | 圆周率 |
| `e` | 自然常数 |

### 示例

```text
√81 = 9

5! = 120

log(100) = 2

ln(e) = 1

12² = 144

|-8| = 8
```

---

## 3. DEG / RAD 角度模式

三角函数支持两种计算模式：

```text
DEG
```

角度制。

```text
RAD
```

弧度制。

例如在 DEG 模式下：

```text
sin(30°) = 0.5

cos(60°) = 0.5
```

通过 DEG / RAD 切换，可以满足不同三角函数计算需求。

---

## 4. 自定义函数

计算器支持用户创建自己的数学函数。

例如创建：

```text
f(x) = x² + 2x + 1
```

输入：

```text
x = 3
```

可以得到：

```text
f(3) = 16
```

还可以创建：

```text
g(y) = 2y³ - 5y + 4
```

自定义函数模块目前支持：

- 自定义函数名称
- 自定义变量
- 自定义数学表达式
- 函数格式化预览
- 函数合法性检查
- 函数保存
- 函数计算
- 函数删除
- 自定义函数数据持久化

---

## 5. 计算历史

每次成功完成计算后，系统会自动保存计算记录。

计算历史包含：

- 运算表达式
- 运算结果
- 计算时间

例如：

```text
f(3)
= 16

(5)!
= 120

√(81)
= 9

(2+3)×4
= 20
```

计算历史支持：

- 查看历史记录
- 单条删除
- 全部清空
- 科学函数记录
- 自定义函数记录
- 本地持久化

重新启动应用后，历史记录仍然可以恢复。

---

## 6. 异常处理

计算器针对非法数学运算进行了错误处理。

例如：

### 除数为 0

```text
10 ÷ 0
```

系统提示：

```text
除数不能为 0
```

### 负数平方根

```text
√(-4)
```

系统提示：

```text
负数不能进行实数平方根运算
```

同时还对以下情况进行了处理：

- 非法表达式
- 非法阶乘
- 非法自然对数
- 非法常用对数
- 除零
- 平方根定义域错误

避免应用因为非法数学输入发生异常。

---

# 💾 二、计算器数据持久化

科学计算器中的轻量级数据使用 HarmonyOS `Preferences` 实现本地持久化。

主要保存：

```text
计算历史
自定义函数
```

数据流程：

```text
用户完成计算
        ↓
保存数据
        ↓
Preferences
        ↓
关闭应用
        ↓
重新启动应用
        ↓
重新加载数据
        ↓
历史记录 / 自定义函数恢复
```

经过实际测试，应用重新启动以后：

- 计算历史仍然存在；
- 自定义函数仍然存在；
- 自定义函数仍然能够继续计算。

---

# 👤 三、本地通讯录

本地通讯录使用 HarmonyOS RelationalStore 关系型数据库实现。

相比简单的内存数组，数据库可以在应用重新启动之后继续保存联系人信息。

---

## 1. 联系人信息

当前联系人可以保存：

```text
姓名
手机号码
电子邮箱
联系人分组
备注
收藏状态
创建时间
```

---

## 2. 添加联系人

用户可以通过添加联系人页面录入：

- 姓名
- 手机号
- 邮箱
- 联系人分组
- 备注

添加成功以后：

```text
添加联系人
      ↓
写入数据库
      ↓
返回联系人列表
      ↓
列表自动刷新
```

无需手动刷新页面。

---

## 3. 联系人分组

当前提供以下联系人分组：

```text
家人
同学
老师
其他
```

联系人列表支持快速筛选：

```text
全部
收藏
家人
同学
老师
其他
```

用户点击相应分组后，只显示对应联系人。

---

## 4. 联系人搜索

联系人列表支持实时搜索。

可以根据：

- 联系人姓名
- 手机号码

进行查询。

例如：

```text
搜索：张
```

会显示姓名中包含“张”的联系人。

输入：

```text
138
```

会查询手机号中包含 `138` 的联系人。

---

## 5. 联系人详情

点击联系人列表中的：

```text
详情 >
```

可以进入联系人详情页面。

详情页面显示：

- 联系人头像标识
- 姓名
- 分组
- 手机号码
- 电子邮箱
- 备注
- 收藏状态

并提供：

```text
编辑联系人
删除联系人
```

等操作。

---

## 6. 编辑联系人

联系人详情页面可以进入编辑页面。

支持修改：

- 姓名
- 手机号码
- 邮箱
- 分组
- 备注

修改以后：

```text
编辑页面
   ↓
保存数据库
   ↓
联系人详情
   ↓
联系人列表
```

数据能够实时更新。

---

## 7. 删除联系人

联系人详情页面支持删除联系人。

为了避免误操作，删除之前会弹出二次确认：

```text
删除联系人

确定要删除该联系人吗？
删除后无法恢复。

取消        删除
```

只有用户再次确认后才会真正删除数据库中的联系人。

---

# ⭐ 四、联系人收藏

联系人支持收藏功能。

未收藏状态：

```text
☆
```

点击后变为：

```text
★
```

收藏联系人支持：

- 收藏状态实时刷新
- 取消收藏
- 收藏联系人优先排序
- 收藏联系人筛选
- 收藏状态数据库持久化

收藏联系人会自动排列在普通联系人之前。

例如：

```text
妈妈      ★
李老师    ★
张三      ☆
王五      ☆
```

点击：

```text
收藏
```

筛选标签后，只显示已经收藏的联系人。

---

# ✅ 五、联系人输入校验

为了保证联系人数据质量，添加和编辑联系人时进行了输入校验。

---

## 1. 姓名校验

联系人姓名不能为空。

---

## 2. 手机号校验

系统检查：

- 手机号是否为空
- 是否为 11 位
- 是否全部由数字组成
- 是否符合手机号码基本格式
- 是否已经被其他联系人使用

例如：

```text
12345
```

会拒绝保存。

---

## 3. 重复手机号检测

如果数据库已经存在：

```text
张三
13812345678
```

再次创建：

```text
李四
13812345678
```

系统会提示手机号已经存在，不允许重复保存。

---

## 4. 邮箱校验

邮箱为可选信息。

如果用户填写邮箱，则系统会检查其基本格式。

正确示例：

```text
user@example.com
```

错误示例：

```text
abc
```

非法邮箱无法保存。

---

# 🗄️ 六、RelationalStore 数据库

通讯录使用 HarmonyOS `RelationalStore` 实现数据持久化。

数据库名称：

```text
harmony_course_contacts.db
```

主要数据表：

```text
contacts
```

数据库字段：

| 字段 | 说明 |
| --- | --- |
| `id` | 联系人唯一 ID |
| `name` | 姓名 |
| `phone` | 手机号码 |
| `group_name` | 联系人分组 |
| `email` | 邮箱 |
| `note` | 备注 |
| `created_at` | 创建时间 |
| `favorite` | 收藏状态 |

支持完整 CRUD：

```text
Create
Read
Update
Delete
```

即：

```text
新增联系人
查询联系人
修改联系人
删除联系人
```

重新启动应用后，联系人以及收藏状态仍然能够正常恢复。

---

# 🧰 七、技术栈

| 技术 | 用途 |
| --- | --- |
| HarmonyOS 6.1 | 应用运行平台 |
| ArkTS | 主要开发语言 |
| ArkUI | 声明式 UI |
| Navigation | 页面导航 |
| NavPathStack | 页面栈管理 |
| Preferences | 计算器轻量数据持久化 |
| RelationalStore | 通讯录关系型数据库 |
| RdbStore | 数据库 CRUD |
| Hvigor | HarmonyOS 构建系统 |
| DevEco Studio | HarmonyOS IDE |
| Git | 本地版本控制 |
| GitHub | 远程代码托管 |

---

# 💻 八、开发环境

本项目主要开发环境：

```text
Operating System
Windows 11

DevEco Studio
6.1.1 Release

HarmonyOS SDK
HarmonyOS 6.1.1

API Version
API 24

Programming Language
ArkTS

UI Framework
ArkUI

Test Device
HarmonyOS Phone Emulator
```

模拟设备主要配置：

```text
Device:
Phone

HarmonyOS:
6.1.1

API:
24
```

---

# 📂 九、项目目录结构

主要代码结构如下：

```text
HarmonyCourseLab
│
├── AppScope
│   ├── app.json5
│   └── resources
│
├── entry
│   │
│   ├── build-profile.json5
│   ├── hvigorfile.ts
│   ├── oh-package.json5
│   │
│   └── src
│       │
│       ├── main
│       │   │
│       │   ├── ets
│       │   │   │
│       │   │   ├── entryability
│       │   │   │   └── EntryAbility.ets
│       │   │   │
│       │   │   ├── entrybackupability
│       │   │   │   └── EntryBackupAbility.ets
│       │   │   │
│       │   │   ├── pages
│       │   │   │   ├── Index.ets
│       │   │   │   ├── CalculatorPage.ets
│       │   │   │   ├── CalculatorHistoryPage.ets
│       │   │   │   ├── CustomFunctionPage.ets
│       │   │   │   ├── ContactListPage.ets
│       │   │   │   ├── ContactAddPage.ets
│       │   │   │   ├── ContactDetailPage.ets
│       │   │   │   └── ContactEditPage.ets
│       │   │   │
│       │   │   └── service
│       │   │       ├── CalculatorService.ets
│       │   │       ├── CalculatorHistoryStore.ets
│       │   │       ├── CustomFunctionStore.ets
│       │   │       └── ContactStore.ets
│       │   │
│       │   ├── module.json5
│       │   │
│       │   └── resources
│       │
│       ├── test
│       ├── ohosTest
│       └── mock
│
├── hvigor
│   └── hvigor-config.json5
│
├── .gitignore
├── build-profile.json5
├── code-linter.json5
├── hvigorfile.ts
├── oh-package.json5
├── oh-package-lock.json5
└── README.md
```

---

# 🚀 十、项目运行方法

## 1. 克隆项目

```bash
git clone https://github.com/Perfect-man888/HarmonyCourseLab.git
```

进入项目：

```bash
cd HarmonyCourseLab
```

---

## 2. 使用 DevEco Studio 打开

启动：

```text
DevEco Studio 6.1.1+
```

选择：

```text
Open Project
```

打开：

```text
HarmonyCourseLab
```

项目根目录。

---

## 3. 等待工程同步

DevEco Studio 打开以后会自动执行：

- Hvigor 初始化
- OHPM 依赖同步
- SDK 检查

等待底部显示类似：

```text
Build Init Success
```

即可。

---

## 4. 创建 HarmonyOS 模拟器

推荐使用：

```text
Device Type:
Phone

HarmonyOS:
6.1.1

API:
24
```

然后启动模拟器。

---

## 5. 运行项目

DevEco Studio 顶部选择：

```text
entry
```

选择已经创建的 HarmonyOS 模拟器。

点击：

```text
Run
```

即可启动项目。

---

# 🧪 十一、功能测试

项目已经完成科学计算器和本地通讯录的主要功能测试。

---

## 科学计算器测试

| 测试项目 | 状态 |
| --- | :---: |
| 加法 | ✅ |
| 减法 | ✅ |
| 乘法 | ✅ |
| 除法 | ✅ |
| 小数 | ✅ |
| 运算优先级 | ✅ |
| 括号 | ✅ |
| 正负数 | ✅ |
| 百分比 | ✅ |
| 任意次幂 | ✅ |
| sin | ✅ |
| cos | ✅ |
| tan | ✅ |
| ln | ✅ |
| log | ✅ |
| 平方根 | ✅ |
| 平方 | ✅ |
| 倒数 | ✅ |
| 绝对值 | ✅ |
| 阶乘 | ✅ |
| π | ✅ |
| e | ✅ |
| DEG / RAD | ✅ |
| 自定义函数 | ✅ |
| 自定义函数求值 | ✅ |
| 计算历史 | ✅ |
| 历史删除 | ✅ |
| 历史清空 | ✅ |
| 除零异常 | ✅ |
| 负数平方根异常 | ✅ |
| Preferences 持久化 | ✅ |

---

## 本地通讯录测试

| 测试项目 | 状态 |
| --- | :---: |
| 联系人列表 | ✅ |
| 添加联系人 | ✅ |
| 联系人详情 | ✅ |
| 编辑联系人 | ✅ |
| 删除联系人 | ✅ |
| 删除二次确认 | ✅ |
| 添加后实时刷新 | ✅ |
| 编辑后实时刷新 | ✅ |
| 姓名搜索 | ✅ |
| 手机号搜索 | ✅ |
| 联系人分组 | ✅ |
| 分组筛选 | ✅ |
| 联系人收藏 | ✅ |
| 取消收藏 | ✅ |
| 收藏筛选 | ✅ |
| 收藏优先排序 | ✅ |
| 姓名校验 | ✅ |
| 手机号校验 | ✅ |
| 邮箱校验 | ✅ |
| 重复手机号检测 | ✅ |
| RDB 持久化 | ✅ |
| 收藏状态持久化 | ✅ |

---

# 📸 十二、项目截图

建议项目截图统一存放在：

```text
docs/screenshots/
```

例如：

```text
docs
└── screenshots
    │
    ├── 01-home.png
    ├── 02-calculator.png
    ├── 03-calculator-result.png
    ├── 04-calculator-history.png
    ├── 05-custom-function.png
    ├── 06-contacts.png
    ├── 07-contact-add.png
    ├── 08-contact-search.png
    ├── 09-contact-favorite.png
    ├── 10-contact-detail.png
    ├── 11-contact-edit.png
    └── 12-contact-delete.png
```

添加截图以后，可以取消下面的注释，将运行效果直接展示在 GitHub 首页。

<!--

## 项目主页

![项目主页](docs/screenshots/01-home.png)

## 科学计算器

![科学计算器](docs/screenshots/02-calculator.png)

## 计算历史

![计算历史](docs/screenshots/04-calculator-history.png)

## 自定义函数

![自定义函数](docs/screenshots/05-custom-function.png)

## 本地通讯录

![本地通讯录](docs/screenshots/06-contacts.png)

## 联系人详情

![联系人详情](docs/screenshots/10-contact-detail.png)

-->

---

# 📊 十三、课程设计完成情况

## 任务一：HarmonyOS 应用程序开发实践

### 开发环境

```text
HarmonyOS 开发环境配置
```

✅ 已完成

### HarmonyOS 应用体系结构分析

```text
HarmonyOS 应用工程与应用程序结构
```

✅ 已完成开发实践基础

### 科学计算器

任务要求中的计算器功能已经实现，并进行了扩展。

```text
基础计算                ✅
科学函数                ✅
自定义函数              ✅
计算历史                ✅
异常处理                ✅
数据持久化              ✅
```

完成状态：

```text
✅ Completed
```

### 本地通讯录

任务要求中的通讯录核心功能已经全部实现。

```text
联系人显示              ✅
联系人信息              ✅
联系人分组              ✅
添加联系人              ✅
实时刷新                ✅
删除联系人              ✅
```

同时进一步完成：

```text
联系人详情              ✅
编辑联系人              ✅
搜索                    ✅
分组筛选                ✅
收藏                    ✅
收藏筛选                ✅
收藏排序                ✅
输入校验                ✅
重复手机号检测          ✅
RDB 持久化              ✅
```

完成状态：

```text
✅ Completed
```

---

# 🔄 十四、数据存储方案对比

本项目同时使用 HarmonyOS 的两种本地数据存储方案。

| 模块 | 数据类型 | 存储方式 |
| --- | --- | --- |
| 计算历史 | 少量键值/JSON 数据 | Preferences |
| 自定义函数 | 少量结构化数据 | Preferences |
| 联系人 | 多字段结构化数据 | RelationalStore |
| 收藏状态 | 联系人字段 | RelationalStore |

通过两个应用分别实践了不同的数据持久化方案。

---

# ✨ 十五、项目特点

本项目相比最基础的课程设计版本具有以下特点：

### 1. 完整的 UI 设计

没有直接使用简单文本控件堆叠，而是进行了统一的：

- 卡片布局
- 圆角设计
- 分层配色
- 功能标签
- 状态反馈
- 导航设计

---

### 2. 完整的数据持久化

不仅实现应用运行期间的数据管理，同时实现：

```text
关闭应用
↓
重新启动
↓
数据仍然存在
```

---

### 3. 两种 HarmonyOS 数据存储技术

同时实践：

```text
Preferences
```

和：

```text
RelationalStore
```

---

### 4. 完整 CRUD

通讯录实现：

```text
Create
Read
Update
Delete
```

完整数据管理流程。

---

### 5. 较完整的异常处理

对计算器数学异常以及通讯录输入错误均进行了处理，提高应用可靠性。

---

### 6. 功能超过基础任务要求

在课程设计任务基础功能之外增加：

- 科学计算
- DEG / RAD
- 自定义函数
- 计算历史
- 联系人搜索
- 联系人编辑
- 联系人详情
- 收藏系统
- 收藏筛选
- 数据校验
- 数据持久化

---

# 🛣️ 十六、后续开发计划

完成 HarmonyOS 应用开发实践以后，项目将继续扩展操作系统课程设计相关内容。

下一阶段计划完成：

## 进程调度机制设计

计划实现：

```text
进程创建
PCB 管理
进程状态管理
就绪队列
运行队列
完成队列
```

并实现多种 CPU 调度算法：

```text
FCFS
SJF
Priority
Round Robin
```

后续可扩展：

```text
SRTF
动态优先级
多级反馈队列
```

---

## 调度结果可视化

计划实现：

```text
甘特图
进程运行时间线
就绪队列变化
当前运行进程
完成队列
```

---

## 调度性能指标

自动计算：

```text
完成时间
周转时间
带权周转时间
等待时间
响应时间
平均等待时间
平均周转时间
```

---

## 多算法对比

使用同一组进程测试：

```text
FCFS
SJF
Priority
RR
```

并比较不同调度算法的性能表现。

---

# 🔧 十七、Git 使用

项目已经使用 Git 进行版本管理。

查看状态：

```bash
git status
```

添加修改：

```bash
git add .
```

提交：

```bash
git commit -m "Update project"
```

推送 GitHub：

```bash
git push
```

远程仓库：

```text
https://github.com/Perfect-man888/HarmonyCourseLab
```

---

# 🌐 GitHub

Repository:

**HarmonyCourseLab**

GitHub：

https://github.com/Perfect-man888/HarmonyCourseLab

---

# 📚 项目用途

本项目主要用于：

- 操作系统课程设计
- HarmonyOS 开发学习
- ArkTS 学习
- ArkUI 实践
- HarmonyOS 数据持久化学习
- 软件工程实践
- Git / GitHub 学习

---

# ⚠️ 说明

本项目为课程设计与学习实践项目。

项目代码可以用于：

- 学习 HarmonyOS
- 学习 ArkTS
- 学习 ArkUI
- 学习本地数据库
- 研究课程设计实现方法

请勿直接复制作为个人课程作业提交。

---

# 📄 License

This project is intended primarily for educational and course-design purposes.

---

# 👨‍💻 Author

GitHub:

**Perfect-man888**

Project:

**HarmonyCourseLab**

Repository:

```text
https://github.com/Perfect-man888/HarmonyCourseLab
```

---

<div align="center">

### HarmonyCourseLab

**HarmonyOS Operating System Course Design**

HarmonyOS · ArkTS · ArkUI · Preferences · RelationalStore

Made for Operating System Course Design

</div>