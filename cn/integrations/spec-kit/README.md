# oh_my_harness × spec-kit 集成包（方案 A）

> 一个**内容包**，在不修改 spec-kit 本身的前提下，为 GitHub [spec-kit](https://github.com/github/spec-kit) 补上基础设施 / 平台工程的严谨性。

集成策略的**方案 A**：最轻量的绑定。spec-kit 继续作为团队的 L2 工作流引擎标准；oh_my_harness 作为 L1 领域内容包（模板 + slash 命令）插在它旁边。

---

## 1. 这个包是什么 —— 以及不是什么

| | 是 | 不是 |
|---|---|---|
| **层级** | L1 内容（模板 + 命令） | 运行时、调度器、或 spec-kit 的 fork |
| **是否改 spec-kit** | 否 | 不打补丁、不改源码 |
| **领域** | 基础设施 / 平台（AWS、Terraform、ALB/Fargate、RDS） | 通用产品 / Web 应用功能 |
| **是否替换 spec-kit 命令** | 否 —— 并存 | `/speckit-*` 照常工作；`/omh-*` 补 infra 阶段 |
| **License** | 专有（本包）消费 MIT（spec-kit） | 不可再分发 |

spec-kit 产出通用的 `spec.md / plan.md / tasks.md`；oh_my_harness 产出 infra 特化的 `GAP / REQ / FIP / TASK_LIST / AUTO_TASK_CONFIG / BAR` 文档，并带有 spec-kit 原生没有的交叉引用（命名规范、故障模式、基础设施依赖）。

---

## 2. 流水线一览

```
spec-kit                          oh_my_harness（本包）
─────────                         ──────────────────────
/speckit-spec  ─┐                 /omh-gap  ───────────► docs/specs/GAP_*.md
                │  (互通)               │
                ▼                       ▼
spec.md  ─────────────────────►  /omh-requirements ──► docs/specs/REQ_*.md
                                         │
                                         ▼
                                /omh-review (评审门) ─► docs/specs/REVIEW_*.md
                                         │
/speckit-plan  ─┐                        ▼
                │  (互通)        /omh-fip ───────────► docs/specs/FIP_*.md
                ▼                        │
plan.md ───────────────────────► /omh-review (评审门)
                                         │
                                         ▼
                                /omh-task-list ─────► docs/specs/TASK_LIST_*.md
                                         │
/speckit-tasks ─┐                        ▼
                │  (单一事实源)   /omh-auto-task-config ──► AUTO_TASK_CONFIG_*.yaml
                ▼
tasks.md ─────────────────────── （由 OMH Task List 喂入）

跨阶段贯穿应用：
   05 命名规范 · 06 故障模式 · 08 基础设施依赖
缺陷旁路（独立于主流水线）：
   /omh-bug ─────────────────────► docs/specs/BAR_*.md
```

REQ→FIP 与 FIP→Task 之间强制的**评审门**（`/omh-review`）是 OMH 特有、spec-kit 不强制的质量层 —— 这正是产出能在审计 / 合规场景下站得住脚的原因。

---

## 3. 安装

```bash
# 在 oh_my_harness 仓库中，把包安装到 <target> 这个 spec-kit 项目
./integrations/spec-kit/install.sh /path/to/your/project

# 或：你已经在目标项目内
/path/to/oh_my_harness/integrations/spec-kit/install.sh .
```

会落地：
- `.claude/commands/omh-*.md` —— 7 个 slash 命令
- `.specify/templates-omh/01..09_*.md` —— 9 个模板（若存在则附 `cn/` 子集）

spec-kit 自己的命令（`.claude/commands/speckit-*.md`）原封不动。

**前置条件**：spec-kit 已初始化（`specify init --integration claude` 等）。若没装 spec-kit 也没关系 —— OMH 流水线可独立运行，spec-kit 只是可选的互通对端。

---

## 4. 命令速查

| 命令 | 阶段 | 模板 | 产出 |
|---|---|---|---|
| `/omh-gap <issue> <project>` | 1 | 01 | `GAP_<project>.md` |
| `/omh-requirements <issue> <project>` | 2 | 02 | `REQ_<issue>_<project>.md` |
| `/omh-review <REQ\|FIP> <path>` | 评审门 | — | `REVIEW_*.md` |
| `/omh-fip <issue> <project>` | 3 | 03 | `FIP_<project>.md` |
| `/omh-task-list <issue> <project>` | 4 | 04 | `TASK_LIST_<issue>_<project>.md` |
| `/omh-auto-task-config <issue> <project>` | 5 | 07 | `AUTO_TASK_CONFIG_<issue>_<project>.yaml` |
| `/omh-bug <issue> <title>` | 旁路 | 09 | `BAR_<issue>_<title>.md` |

辅助模板 05 / 06 / 08 由各阶段命令**引用**，没有独立 slash 命令 —— 因为它们是横切约束，不是工作流阶段。

---

## 5. spec-kit 互通：FR-ID 映射

当 spec-kit 的 `/speckit-spec` 先跑时，它会自动给 feature 编号（`1, 2, 3, …`）。oh_my_harness 用层级化 `FR-X.Y.Z`。**约定主编号 `X` 等于 spec-kit 的 feature 编号**，这样两个 ID 空间双向可追溯。

```
spec-kit feature #3  ⟷  FR-3.Y.Z
```

完整约定 + ALB/Fargate 落地示例：见英文版 [`../../integrations/spec-kit/mapping/fr-id-mapping.md`](../../../integrations/spec-kit/mapping/fr-id-mapping.md)。

---

## 6. 四文档流水线与 spec-kit 的对应关系

| oh_my_harness 阶段 | spec-kit 对应 | 关系 |
|---|---|---|
| 01 GAP 分析 | （无） | **OMH 新增** 现状基线；spec-kit 直接从 spec 开始 |
| 02 需求 | `spec.md`（`/speckit-spec`） | OMH 是超集（FR/NFR/infra/集成/部署/测试 全类别） |
| 03 FIP | `plan.md`（`/speckit-plan`） | OMH 是超集（Mermaid、安全/性能设计、风险登记、灰度） |
| 04 Task List | `tasks.md`（`/speckit-tasks`） | OMH 更严（粒度阈值：500 LOC / 4 人时 / HIGH） |
| 07 AUTO_TASK_CONFIG | （延后到外部运行时） | **OMH 新增** 执行契约 schema |
| 09 缺陷分析报告 | （无） | **OMH 新增** 系统化根因 + 多方案修复 |
| 跨上下文评审门 | （无） | **OMH 新增** 审计可辩护的质量门 |

标 **OMH 新增** 的项就是差异化价值 —— 也是为什么在 infra 场景要把这个包叠在 spec-kit 之上，而不是单用 spec-kit。

---

## 7. 并存规则

1. **不要重命名或删除 `speckit-*.md`**。OMH 命令与它们并列。
2. **每类产出只有一个事实源**。若 `/speckit-plan` 和 `/omh-fip` 都为同一 issue 产出设计文档，以 `FIP_*.md` 为权威设计（它是超集），让 `plan.md` 引用它。
3. **Task List 喂给 spec-kit tasks**。先跑 `/omh-task-list`，其产出可种子 `/speckit-tasks`，保证 spec-kit 的任务账本与粒度受控的 OMH 列表一致。
4. **强监管场景下评审门不可跳过**。涉及生产环境的 infra 变更，即便 spec-kit 流程允许直接推进，也不要跳过 `/omh-review`。

---

## 8. 方案 B 将补充什么（前向引用）

本包（方案 A）刻意做成**被动**：只有模板 + 命令，没有校验逻辑。**方案 B** 会补一个主动的 `.specify/extensions/omh-infra/` 扩展，提供：

- 自动校验交叉引用（GAP → FR → FIP → Task 无孤立项）
- 从 `spec.md` 自动生成 FR-ID 映射
- 从 Task List 确定性地生成 `AUTO_TASK_CONFIG` YAML
- 在 CI 里强制粒度阈值与评审门通过状态

方案 A 是内容层，方案 B 是强制层，二者组合使用。

---

## 9. License

本包为**专有 —— 仅限个人非商业学习使用**。版权所有 © 2026 Ren Zhichao。本包消费 spec-kit（MIT），但不修改它、也不重新许可它。
