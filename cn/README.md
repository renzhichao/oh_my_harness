# Spec Coding 规范编码模板 — 参考指南与使用教程

> 面向基础设施与平台工程项目的结构化规范体系。

**版本**: 1.4 | **最后更新**: 2026-07-25 | **模板数量**: 9 份文档，约 7,750 行 | **集成**: spec-kit（方案 A）

---

## 1. Spec Coding 规范编码方法论概述

### 什么是 Spec Coding？

Spec Coding（规范编码）是一种**以结构化规范驱动编码过程**的开发实践。工程师在动手实现之前，先通过一系列相互关联的文档定义问题、需求、设计和任务分解。

**核心原则**: 先想清楚再编码，先写规范再动手。

### 为什么需要 Spec Coding？

| 收益 | 说明 |
|------|------|
| **减少返工** | 在纸面上发现设计错误的成本是代码阶段的十分之一 |
| **提升对齐** | 跨团队评审规范可以避免沟通偏差 |
| **审计追溯** | 每个决策都有记录和理由 |
| **驱动自动化** | 结构化规范可以驱动自动化任务执行 |
| **加速上手** | 新工程师通过规范理解系统，无需代码考古 |

### 适用场景

- 基础设施和平台工程项目
- 需要跨团队协调的功能开发
- 有合规或审计要求的系统
- 失败成本较高的项目
- 跨多个迭代周期（Sprint）的项目

---

## 更新日志

### v1.4（2026-07-25）— spec-kit 集成包（方案 A）

oh_my_harness 现以**与 GitHub [spec-kit](https://github.com/github/spec-kit) 组合的内容包**形态发布——spec-kit 是团队的 Spec-Driven Development 标准引擎，本包在其之上叠加基础设施 / 平台工程层，不修改 spec-kit 本身。

- **7 个 slash 命令**——`/omh-gap`、`/omh-requirements`、`/omh-review`、`/omh-fip`、`/omh-task-list`、`/omh-auto-task-config`、`/omh-bug`——与 spec-kit 自带的 `/speckit-spec`、`/speckit-plan`、`/speckit-tasks` 并存。
- **一键安装**——`./integrations/spec-kit/install.sh <目标项目>`，命令落到 `.claude/commands/`，9 个模板落到 `.specify/templates-omh/`。
- **FR-ID 映射约定**——`FR-X.Y.Z ⟷ spec-kit feature #X`，两套 ID 空间双向可追溯，便于审计。
- **保留差异化**——GAP 基线、跨上下文评审门、`AUTO_TASK_CONFIG` 契约、缺陷分析报告、infra 辅助文档（命名 / 故障模式 / 基础设施依赖）补齐 spec-kit 不覆盖的部分。
- **中英双语**——集成指南同步提供。

详见 [`integrations/spec-kit/README.md`](../integrations/spec-kit/README.md)（[中文版](integrations/spec-kit/README.md)）。方案 B（主动式 `.specify/extensions/omh-infra/` 校验器）进行中。

### v1.3（2026-06）— Skills 系统 + 中英对等

- 3 个可加载的 Claude Code 技能（`spec:workflow`、`spec:review`、`spec:bug`）。
- 完整中文翻译（`cn/`）。
- 新增模板 09（缺陷分析报告）。

---

## 2. 四文档流水线

Spec Coding 遵循顺序流水线，每个文档基于前一个文档构建：

```
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐     ┌─────────────────────┐
│                 │     │                 │     │                 │     │                 │     │                     │
│  1. GAP 差距分析 │────>│ 2. 需求规格说明 │────>│  3. FIP 功能    │────>│  4. 任务清单    │────>│ 5. 自动任务配置   │
│                 │     │                 │     │  实现计划       │     │                 │     │ (AUTO_TASK_CONFIG)  │
│ "现状是什么？"  │     │ "要建什么？"    │     │ "怎么设计？"    │     │ "怎么执行？"    │     │ "怎么自动化？"     │
│                 │     │                 │     │                 │     │                 │     │                     │
│ "差距在哪里？"  │     │ "怎么验收？"    │     │                 │     │ "按什么顺序？"  │     │ "自动化规则是什么" │
│                 │     │                 │     │                 │     │                 │     │                     │
└─────────────────┘     └─────────────────┘     └─────────────────┘     └─────────────────┘     └─────────────────────┘
        |                       |                       |                       |
        v                       v                       v                       v
  评估现状，明确          定义验收标准，          含 Mermaid 图的         按阶段划分任务，
  差距与投资方向          非功能需求，            架构设计与风险评估      含依赖与工作量估算
                          基础设施需求
```

### 流水线流程

| 阶段 | 文档 | 输入 | 输出 | 评审人 |
|------|------|------|------|--------|
| 1 | GAP 差距分析 | 业务问题、现有基础设施 | 差距清单、投资论证 | 技术负责人、产品负责人 |
| 2 | 需求规格说明 | GAP 分析结论 | 功能/非功能/基础设施/集成需求 | 技术负责人、QA、安全 |
| 3 | FIP 功能实现计划 | 需求规格说明 | 架构设计、实现方案、风险评估 | 架构师、高级工程师 |
| 4 | 任务清单 | FIP 实现方案 | 分阶段任务（含依赖关系、工作量估算） | 工程团队 |

---

## 3. 辅助规范文档

除四文档流水线外，还有四份辅助文档提供跨领域的规则和自动化配置：

| 文档 | 作用 | 应用时机 |
|------|------|----------|
| **命名规则** (05) | 标准化所有环境的资源命名 | 创建任何新资源时参考 |
| **故障模式** (06) | 记录已知故障模式和恢复流程 | FIP 风险评估阶段参考 |
| **AUTO_TASK_CONFIG** (07) | 带验证关卡的自动化任务执行**规范配置** | 任务清单定稿后应用 |
| **基础设施依赖规则** (08) | 定义环境提升、组件依赖、部署阻断条件 | FIP 架构设计阶段参考 |

```
                         ┌──────────────────────────┐
                         │      辅助规范文档         │
                         │                           │
                         │  ┌─────────────────────┐ │
                         │  │ 05: 命名规则         │ │──── 应用于所有资源
                         │  └─────────────────────┘ │
                         │  ┌─────────────────────┐ │
                         │  │ 06: 故障模式         │ │──── 在 FIP 第5节中引用
                         │  └─────────────────────┘ │
                         │  ┌─────────────────────┐ │
                         │  │ 07: 自动任务配置     │ │──── 规定任务清单的执行契约
                         │  └─────────────────────┘ │
                         │  ┌─────────────────────┐ │
                         │  │ 08: 基础设施依赖规则 │ │──── 约束 FIP 第1节设计
                         │  └─────────────────────┘ │
                         └──────────────────────────┘
```

---

## 4. 模板索引

| # | 模板名称 | 文件 | 约行数 | 用途 |
|---|----------|------|--------|------|
| 01 | GAP 差距分析 | `templates/01_GAP_Analysis_Template.md` | ~1,073 | 评估现状、识别差距、论证投资价值 |
| 02 | 需求规格说明 | `templates/02_Requirements_Template.md` | ~1,022 | 定义功能、非功能、基础设施和集成需求 |
| 03 | 功能实现计划 (FIP) | `templates/03_FIP_Template.md` | ~990 | 含架构图和实现方案的详细技术设计 |
| 04 | 任务清单 | `templates/04_Task_List_Template.md` | ~927 | 将实现方案分解为含粒度阈值、复杂度评级和工作量估算的分阶段任务 |
| 05 | 命名规则 | `templates/05_Naming_Rules_Template.md` | ~685 | 标准化所有环境的资源命名规范 |
| 06 | 故障模式 | `templates/06_Failure_Patterns_Template.md` | ~650 | 记录已知故障模式、根因和恢复流程 |
| 07 | 自动任务配置 | `templates/07_Auto_Task_Config_Template.md` | ~550 | 带验证关卡的自动化任务执行 YAML 配置 |
| 08 | 基础设施依赖规则 | `templates/08_Infra_DevOps_Dependency_Rules_Template.md` | ~654 | 环境提升规则、组件依赖关系、部署阻断条件 |
| 09 | 缺陷分析报告 (BAR) | `templates/09_Bug_Analysis_Report_Template.md` | ~750 | 系统化缺陷调查，含根因分析、方案对比和修复策略 |

**总计**: 约 7,750 行结构化规范模板。

---

## 5. 快速开始

### 第一步：将模板复制到你的项目

```bash
# 将整个 templates 目录复制到你的项目中
cp -r spec-coding-templates/templates/ /path/to/your/project/docs/specs/

# 或按需复制单个模板
cp spec-coding-templates/templates/01_GAP_Analysis_Template.md \
   /path/to/your/project/docs/GAP_MyProject.md
```

### 第二步：遵循流水线

```
1. 开始 ────→ 填写 GAP 差距分析（模板 01）
   │              评估现状，识别差距
   │
2. 下一步 ──→ 编写需求规格说明（模板 02）
   │              将差距转化为可度量的需求
   │
3. 然后 ────→ 创建 FIP 功能实现计划（模板 03）
   │              设计架构，规划实现方案
   │
4. 最后 ────→ 编写任务清单（模板 04）
   │              分解为分阶段的、可跟踪的任务
   │
5. 全程贯穿→ 应用命名规则（模板 05）
              参考故障模式（模板 06）
              配置 AUTO_TASK_CONFIG（模板 07）
              执行基础设施依赖规则（模板 08）
```

### 第三步：填写与评审

每个模板遵循相同的模式：
1. 将 `[PLACEHOLDER]` 占位符替换为项目实际内容
2. 阅读并遵循 `<!-- INSTRUCTION: ... -->` 指令注释，完成后删除
3. 使用一致的风险等级标识：`🔴 严重`、`🟡 高`、`🟢 中`
4. 用以下标记跟踪状态：`✅`（完成）、`❌`（待处理）、`🔄`（进行中）、`⏳`（受阻）

---

## 6. 模板使用指南

### 占位符标记

所有模板使用 `[PLACEHOLDER]` 占位符表示需要替换的项目内容：

```markdown
<!-- 填写前 -->
**Issue**: #[ISSUE_NUMBER] - [Issue Title]
**Branch**: [BRANCH_NAME]
**Author**: [AUTHOR_NAME]

<!-- 填写后 -->
**Issue**: #1880 - ALB + Fargate Infrastructure for Java Container Deployment
**Branch**: feature/1880-alb-fargate-java-card-service
**Author**: arthurren
```

### 指令注释

模板中嵌入了 HTML 注释形式的指导说明。阅读并遵循后删除：

```markdown
<!-- INSTRUCTION: 提供 3-5 个要点描述差距。
     每个要点应说明缺少什么以及为什么重要。
     填写完成后删除此注释。 -->
```

### 风险等级体系

所有模板使用一致的风险等级标识：

| 等级 | 含义 | 需要的操作 |
|------|------|------------|
| 🔴 严重 | 阻碍交付 | 必须在继续之前解决 |
| 🟡 高 | 必需但不立即阻碍 | 计划解决 |
| 🟢 中 | 重要但可延期 | 迭代处理 |

### 状态标记

| 标记 | 含义 |
|------|------|
| ✅ | 已完成 / 已通过 |
| ❌ | 待处理 / 未完成 |
| 🔄 | 进行中 |
| ⏳ | 受阻 / 等待中 |
| 🚫 | 已取消 / 已移除 |

### 已填写模板的文件命名规范

```
{文档类型}_{项目名称}.md

示例:
GAP_ALB_Fargate_java_service.md
REQ_1880_alb_fargate_java_service.md
FIP_1928_pipeline_improvement.md
TASK_LIST_1880_alb_fargate_java_service.md
NAMING_card_service_v2.md
```

---

## 7. 典型使用场景

### 场景 A：全新基础设施服务（完整流水线）

**背景**: 在 ECS Fargate 上部署新的 Java 微服务，包含 ALB、API Gateway 和 VPC Link。

```
GAP 差距分析 ──→ 需求规格说明 ──→ FIP 实现计划 ──→ 任务清单 ──→ AUTO_TASK_CONFIG
      │                                       │
      │                                       ├── 命名规则（用于所有资源）
      │                                       ├── 故障模式（风险评估）
      │                                       └── 基础设施依赖规则（组件排序）
      │
      └── 记录现有基础设施差距：
          "没有容器编排平台"
          "没有标准化的 Java 服务部署流水线"
```

**使用模板**: 01 + 02 + 03 + 04 + 05 + 06 + 07 + 08（全部模板）

### 场景 B：Bug 修复或小型增强（精简流水线）

**背景**: 修复开发环境 PostgreSQL 集群的 NLB 路由问题。

```
（无需 GAP 分析 — 问题已明确定义）

简要需求 ──→ 针对性 FIP ──→ 聚焦任务清单

需求规格说明：仅包含路由修复相关的功能需求
FIP：仅涉及受影响组件的设计
任务清单：单阶段 3-5 个任务
```

**使用模板**: 02（部分）+ 03（部分）+ 04（部分）

### 场景 C：安全加固（横切关注点）

**背景**: 在所有微服务之间实施 mTLS。

```
GAP 差距分析 ──→ 安全相关需求 ──→ FIP（侧重安全设计）
      │                                        │
      └── 评估现有安全态势                      └── 参考故障模式
          "服务间无加密通信"                        （模板 06）用于威胁建模
          "没有证书轮换策略"
```

**使用模板**: 01 + 02 + 03 + 06

### 场景 D：命名规范推广（独立使用）

**背景**: 标准化所有 Lambda 函数和 DynamoDB 表的命名。

```
命名规则模板 ──→ CI/CD 验证脚本 ──→ 迁移计划
      │
      └── 定义所有资源类型的命名模式
          创建验证脚本（第 6 节）
          规划现有资源的迁移（第 7 节）
```

**使用模板**: 仅 05（配合第 6 节验证和第 7 节迁移）

### 场景 E：多环境部署自动化

**背景**: 自动化 Fargate 服务在 dev、staging、prod 之间的部署。

```
基础设施依赖规则 ──→ AUTO_TASK_CONFIG
      │                    │
      └── 定义环境提升      └── 配置带验证关卡的
          顺序和阻断条件        每环境自动化执行
```

**使用模板**: 08 + 07

---

## 8. 模板间引用关系

模板在整个流水线中相互引用：

```
01: GAP 差距分析
 └──► 02: 需求规格说明（差距转化为需求）
      └──► 03: FIP 实现计划（需求驱动架构）
           ├──► 04: 任务清单（设计分解为任务）
           ├──► 06: 故障模式（风险评估）
           ├──► 08: 基础设施依赖规则（组件排序）
           └──► 05: 命名规则（资源命名）

04: 任务清单
 └──► 07: AUTO_TASK_CONFIG（任务驱动自动化）

05: 命名规则 ──► 应用于所有模板
06: 故障模式 ──► 在 FIP 第5节（风险评估）中引用
07: AUTO_TASK_CONFIG ──► 驱动模板 04 的执行
08: 基础设施依赖规则 ──► 约束 FIP 第1节（架构设计）
```

### 交叉引用检查清单

编写 FIP（模板 03）时，请确认已引用以下内容：

- [ ] 需求规格说明文档用于需求追溯（REQ- 编号）
- [ ] 所有新资源的命名规则（模板 05）
- [ ] 风险评估中的故障模式（模板 06）
- [ ] 组件排序的基础设施依赖规则（模板 08）
- [ ] 实现阶段划分的任务清单（模板 04）
- [ ] 自动化配置的 AUTO_TASK_CONFIG（模板 07）

---

## 9. 目录结构

```
spec-coding-templates/
├── README.md                                      ← 你在这里
├── cn/                                            ← 中文版
│   ├── README.md                                  ← 中文版指南
│   ├── templates/                                 ← 中文版模板
│   └── examples/                                  ← 中文版示例
├── templates/                                     ← 英文版模板
│   ├── 01_GAP_Analysis_Template.md                ← 流水线阶段 1
│   ├── 02_Requirements_Template.md                ← 流水线阶段 2
│   ├── 03_FIP_Template.md                         ← 流水线阶段 3
│   ├── 04_Task_List_Template.md                   ← 流水线阶段 4
│   ├── 05_Naming_Rules_Template.md                ← 辅助：命名
│   ├── 06_Failure_Patterns_Template.md            ← 辅助：故障
│   ├── 07_Auto_Task_Config_Template.md            ← 辅助：自动化
│   └── 08_Infra_DevOps_Dependency_Rules_Template.md ← 辅助：依赖
├── integrations/                                  ← 外部框架集成包
│   └── spec-kit/                                  ← GitHub spec-kit 内容包（方案 A）
│       ├── README.md                              ← 集成指南 + FR-ID 映射
│       ├── install.sh                             ← 一键安装脚本
│       └── commands/omh-*.md                      ← 7 个 slash 命令
└── examples/                                      ← 英文版示例
    ├── README.md                                  ← 示例说明
    ├── filled-gap-analysis.md                     ← 已填写的 GAP 分析
    ├── filled-requirements.md                     ← 已填写的需求规格
    ├── filled-fip.md                              ← 已填写的 FIP
    └── filled-task-list.md                        ← 已填写的任务清单
```

---

## 10. AI Coding Agent 技能（Skills）

### 什么是技能（Skills）？

技能（Skills）是可加载的指令文件，让 AI Coding Agent（如 Claude Code）能够系统化地应用 Spec Coding 模板。可以把它们理解成"可执行工作流"，引导 AI 和用户共同完成结构化的规范开发。

### 可用技能

| 技能 | 用途 | 使用时机 |
|------|------|----------|
| **spec:workflow** | 执行完整的 Spec Coding 工作流 | 启动新项目、运行端到端流水线 |
| **spec:review** | 进行跨上下文评审 | Requirements 或 FIP 完成后 |
| **spec:bug** | 系统化的 Bug 分析 | 收到 Bug 报告、需要根因分析时 |

### 安装

```bash
# 将技能复制到 Claude Code 的 skills 目录
cp -r skills/* ~/.claude/skills/

# 或者使用软链，方便后续更新
ln -s $(pwd)/skills/spec-*.md ~/.claude/skills/
```

### 使用示例

```bash
# 启动新项目工作流
/spec:workflow project_name="MyService" work_type="new_service" issue_number="123"

# 进行评审
/spec:review document_type="REQ" document_path="docs/specs/REQ_MyService.md"

# 分析 Bug
/spec:bug issue_number="456" issue_title="Auth_Failure" error_evidence="401 Unauthorized"
```

### 技能参数

**spec:workflow**：
- `project_name`（必填）：项目标识符
- `work_type`（可选）：new_service、enhancement、bugfix、migration
- `issue_number`（可选）：GitHub/Jira Issue 编号

**spec:review**：
- `document_type`（必填）：REQ 或 FIP
- `document_path`（必填）：规范文档路径

**spec:bug**：
- `issue_number`（必填）：Bug Issue 编号
- `issue_title`（必填）：Bug 标题
- `error_evidence`（可选）：错误日志或证据

### 技能架构

```
┌─────────────────────────────────────────────────────────────┐
│                    Spec Coding 技能系统                       │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  用户请求 ──→ 技能加载 ──→ 参数校验                          │
│                                ↓                            │
│                       模板集成                                │
│                                ↓                            │
│                       引导式执行                              │
│                                ↓                            │
│                       质量校验                                │
│                                ↓                            │
│                       文档生成                                │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### 技能开发

参见 `skills/README.md`：
- 完整技能参考
- 扩展开发指南
- 质量保障清单
- 故障排查建议

---

## 11. 框架对比：oh_my_harness 与主流 AI Coding 框架

### 总览对比表

| 维度 | oh_my_harness | GitHub Spec Kit | Superpowers | GSD | GStack |
|------|---------------|------------------|-------------|-----|--------|
| **GitHub Stars** | 开源 | GitHub 官方 | 94,000 | 35,000 | 85,000+ |
| **作者** | Arthur Ren（任志超） | GitHub | 社区 | 社区 | Gary Tan（YC CEO） |
| **核心定位** | Spec Coding 方法论模板 | Spec-Driven 开发工具包 | TDD 强制执行框架 | 防止上下文腐化 | 角色化 AI 团队治理 |
| **语言** | **中文 + 英文** | 英文 | 英文 | 英文 | 英文 |
| **主要用途** | 企业培训、方法论落地 | GitHub 集成、工具无关 | 测试驱动开发 | 长会话质量保障 | 个人创始人、AI 团队模拟 |

### 核心特性对比

#### oh_my_harness 独有特性

**方法论导向**：
- **原创 Spec Coding 方法论**，包含四条工程原则：Spec First / Living Documents / Traceability / Validation
- **8 个核心模板**（约 7,750 行结构化规范）
- **全生命周期覆盖**：需求 → 设计 → 实现 → 测试 → 部署

**企业级特性**：
- **中文本地化**，国内团队可无缝采纳
- **金融行业验证**，已在三菱日联银行（MUFG）、国信证券等真实项目中落地
- **培训导向设计**，专门面向 AI Coding 教育培训项目
- **基于 Git 的版本管理**，规范与代码共同演进

**模板体系**：
```
需求：requirement-spec + functional-impact
设计：api-spec + component-spec + data-model
实现：implementation-plan + tech-design
测试：testing-strategy + regression-checklist
部署：deployment-plan + rollback-plan
```

#### 其他框架特性

**GitHub Spec Kit**：
- Agent 无关（支持多种 AI 工具）
- 自动化特性编号系统
- YAML 校验工作流
- **优势**：GitHub 官方支持，工具生态成熟

**Superpowers**：
- 以 **TDD 强制执行**为核心纪律
- 覆盖 6 大 AI Coding 领域
- 规划 + 调试 + 验证能力
- 基于 Markdown 的文档体系
- **优势**：工程纪律严格，测试驱动方法

**GSD**：
- **解决长 AI Coding 会话的上下文腐化问题**
- 69 个命令 + 24 个专用 Agent
- Phase → Plan → Execute 生命周期
- Meta-prompting 框架
- **优势**：长时间会话的质量保障

**GStack**：
- **角色化治理**（CEO Review、Security Audit、Browser QA）
- 6 个专用技能
- 每周 10K+ 行代码产能
- 面向个人的 AI 团队模拟
- **优势**：为个人开发者提供完整的 AI 团队模拟能力

### 差异化矩阵

| 差异化维度 | oh_my_harness 独有优势 |
|------------|--------------------------|
| **方法论深度** | **原创 Spec Coding 方法论**，不是单纯的工具集合 |
| **语言本地化** | **原生中文支持**，消除语言障碍 |
| **行业适配** | **金融行业验证**（三菱日联、国信证券） |
| **培训导向** | 定位为**企业培训课程**，而非纯粹的工具 |
| **生产验证** | **mal.ai 10 倍生产力提升**的真实结果 |
| **企业合规** | 内置**金融级合规**（7 年审计日志、数据安全） |
| **遗留系统支持** | 提供**考古方法论**和逆向工程支持 |

### 推荐使用场景

**适合选择 oh_my_harness 的场景**：
- 金融、证券等高合规行业
- 需要中文文档的团队
- 企业级 AI Coding 培训项目
- 遗留系统标准化需求
- 需要完整方法论而非单纯工具
- 需要审计轨迹的规范驱动开发

**适合选择其他框架的场景**：
- **GitHub Spec Kit**：已在用 GitHub 工具链，需要官方集成
- **Superpowers**：TDD 实践者，强调测试驱动开发
- **GSD**：长 AI Coding 会话，关注上下文腐化
- **GStack**：需要完整 AI 团队模拟的个人创始人

### 核心价值主张

**oh_my_harness 的根本价值**：
1. **方法论原创性**：从零创建 Spec Coding 方法论，不是对工具的封装
2. **企业生产验证**：在金融（三菱日联）和汽车（蔚来）行业的大规模验证
3. **中文本地化**：无语言或文化障碍，团队采纳率更高
4. **合规内建**：从立项之初就内置金融级合规要求
5. **培训生态**：完整的培训课程，附带真实案例研究

**与其他框架的本质区别**：
- **其他框架**：工具优先，解决特定技术问题
- **oh_my_harness**：方法论优先，解决工程体系挑战

### 与 spec-kit / Superpowers / GStack 的集成

oh_my_harness 与这些框架处于不同层级（L1 内容/Schema vs L2 工作流 / L3 执行纪律 / L4 治理），所以集成是**组合而非竞争**。已在 [`integrations/spec-kit/`](../integrations/spec-kit/README.md)（[中文版](integrations/spec-kit/README.md)）提供具体的内容包：

- **方案 A（已交付）**：7 个 slash 命令（`/omh-gap`、`/omh-requirements`、`/omh-review`、`/omh-fip`、`/omh-task-list`、`/omh-auto-task-config`、`/omh-bug`）+ 9 个模板，与 spec-kit 自带的 `/speckit-*` 命令并存，并约定 `FR-X.Y.Z ⟷ spec-kit feature #` 的双向追溯映射。
- **方案 B（进行中）**：主动式 `.specify/extensions/omh-infra/` 校验器，自动检查交叉引用、强制粒度阈值、生成 `AUTO_TASK_CONFIG` YAML。

一键安装到任意 spec-kit 项目：`./integrations/spec-kit/install.sh <目标项目>`。

---

*参考资料：*
- *[GitHub Spec Kit - Official Repository](https://github.com/github/spec-kit)*
- *[Superpowers Skills Framework - Termdock](https://www.termdock.com/en/blog/superpowers-framework-agent-skills)*
- *[Superpowers, GSD, GStack Comparison - Medium](https://medium.com/@tentenco/superpowers-gsd-and-gstack-what-each-claude-code-framework-actually-constrains-12a1560960ad)*
- *[GSD Context Rot Prevention - The New Stack](https://thenewstack.io/beating-the-rot-and-getting-stuff-done/)*
- *[GStack by Gary Tan - GitHub](https://github.com/garrytan/gstack)*

---

## 12. 最佳实践

### 规范编写

1. **从 GAP 分析开始**，即使是"显而易见"的项目 — 这一步往往能发现隐藏的差距
2. **至少 2 名团队成员评审**模板后再进入实现阶段
3. **保留指令注释**直到模板全部填写完成，然后再删除
4. **在一个项目中使用一致的风险等级**标识
5. **将每份规范关联到 GitHub/Jira Issue**，确保可追溯

### 文档生命周期

| 阶段 | 状态 | 含义 |
|------|------|------|
| 编写 | `Draft` | 初始创建，正在编写 |
| 评审 | `Under Review` | 同行评审阶段 |
| 批准 | `Approved` | 设计已获得签字确认 |
| 实现 | `Implementation In Progress` | 工程团队正在执行 |
| 完成 | `Complete` | 已交付并验证通过 |

### 版本控制

- 将已填写的规范与代码变更一起提交
- 实现偏离计划时更新规范
- 利用每份 FIP 末尾的 `Review History` 表格跟踪变更
- 每次重大更新时递增文档版本号

### 常见反模式

| 反模式 | 为什么有问题 | 正确做法 |
|--------|-------------|----------|
| 跳过 GAP 分析 | 遗漏隐藏需求 | 始终先评估现状 |
| 不读指令就复制模板 | 产出空泛、未填写的规范 | 逐条阅读每条 INSTRUCTION 注释 |
| 先写代码再补规范 | 文档形式主义 | 先写规范再编码 |
| 变更后从不更新规范 | 规范变得误导 | 实现偏离时及时更新 |
| 一个人写规范 | 盲点、偏见 | 至少 2 人评审 |
| 小任务也走全套流程 | 浪费时间在仪式上 | 使用精简流水线（场景 B） |

---

## 13. 模板详细参考

### 模板 01：GAP 差距分析（约 1,073 行）
- **章节**: 概述、现状评估、差距分析矩阵、战略路线图、风险评估、成功指标
- **关键交付物**: 含量化差距的投资论证报告

### 模板 02：需求规格说明（约 1,022 行）
- **章节**: 摘要、功能需求（FR-X.X.X）、非功能需求、基础设施需求、集成需求、部署需求、测试需求、验收标准
- **关键交付物**: 含验收标准勾选框的可度量需求

### 模板 03：功能实现计划 FIP（约 990 行）
- **章节**: 架构设计（Mermaid）、详细设计、安全设计、性能设计、风险评估、实现方案、测试策略、监控、发布计划
- **关键交付物**: 可直接进入实现阶段的完整技术设计

### 模板 04：任务清单（约 927 行）
- **章节**: 任务粒度标准（LOC/工作量/复杂度阈值）、阶段划分、含依赖的任务表、工作量和复杂度估算、拆解规则、关键路径、每阶段验收标准
- **关键交付物**: 带粒度强制约束的可行任务列表 — 超过 500 LOC、4 人时或高复杂度的任务必须拆解为子任务

### 模板 05：命名规则（约 685 行）
- **章节**: 通用原则、资源命名规则（10 种资源类型）、环境后缀规则、标签标准、验证脚本、迁移指南
- **关键交付物**: 可通过 CI/CD 验证执行的命名标准

### 模板 06：故障模式（约 650 行）
- **章节**: 故障分类、模式库、根因分析模板、恢复流程、预防检查清单
- **关键交付物**: 已知故障模式的运维手册

### 模板 07：自动任务配置（约 550 行）
- **章节**: 配置模板（YAML）、字段参考、使用示例、与任务清单集成、自定义指南、故障排除
- **关键交付物**: 规定自动化任务执行契约的 YAML 配置模式（需要外部运行时才能执行）

### 模板 08：基础设施依赖规则（约 654 行）
- **章节**: 环境依赖规则、组件依赖关系、跨服务规则、部署阻断条件、命名与标签依赖、验证检查清单、常用模式
- **关键交付物**: 防止乱序或不安全变更的部署安全规则

---

## 页脚

| 字段 | 值 |
|------|------|
| **版本** | 1.4 |
| **最后更新** | 2026-07-25 |
| **维护者** | 平台工程团队 |
| **许可** | 内部使用 |

---

*Spec Coding 规范编码模板集合的一部分。如有问题或改进建议，请联系平台工程团队。*
