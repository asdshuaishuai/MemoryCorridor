# 技能经验层（WikiSkill 引擎侧）

这是 WikiSkill 思路在 MemoryCorridor 的引擎侧落地：把 Agent 的**执行经验**、**持久 wiki 知识**和**可执行技能**分开，技能提案只在 validation 严格提升时激活，而 wiki 永不随技能回滚。推理、Wiki Maintainer、Proposer 和 benchmark 评分仍在宿主；引擎只校验、记账和原子提交。

## 存储

```
state/skills/
├── ledger.json          # 权威账本：active / previous / patterns / logs / impact / proposals
└── raw/<sha256>.json    # 不可变执行轨迹，内容寻址
```

`ledger.json` 是唯一权威；它包含：

- `active`：当前技能集，每项 `{name, skill, purpose, sha256}`，`skill`/`purpose` 就是宿主注入的文本；核心校验会重算 `sha256`，形状正确但哈希被外部改写的账本仍会被拒绝。
- `previous`：上一次 accepted 前的技能集与 best score，供 `skill-rollback` 只回滚技能。
- `patterns`：持久 wiki 模式，`{id,title,body,created_at,updated_at}`。
- `logs`：pattern/proposal/resolve/rollback 的追加日志，最多 512 条。
- `impact`：每次 resolve 的 `{id,name,decision,score,at}`，最多 512 条。
- `proposals`：提案记录；pending 提案未激活，resolved 提案保留审计。
- `generation`/`iteration`/`best_score`：accepted 代数、总迭代和严格门禁基线。
- `updated_at`：最后写入时间。

`raw/<sha256>.json` 保存 `run/task/trajectory/score/at/skills_sha256`；id 是六个身份字段的 canonical 哈希，核心读取时会重算，轨迹不可修改，相同内容重放，不同内容同 id 冲突。它不进入知识目录、检索、OKF 或工作区投影。

## 操作

| op | 作用 |
| --- | --- |
| `skill-snapshot` | 只读返回 active、patterns、logs、impact、proposals 与 `state_sha256`；未初始化时 `state_sha256=""` |
| `skill-trace-submit` | 写入不可变轨迹，绑定当前技能集哈希；同内容 `replayed` |
| `skill-trace-list` | 按 run/limit 列出轨迹；默认元数据，`include_trajectory=true` 才返回正文 |
| `skill-wiki-apply` | Maintainer 创建/更新一个 pattern 并追加日志；`base_sha256` 防并发覆盖 |
| `skill-proposal-submit` | 提交单个原子技能提案，绑定 wiki refs 与账本基线；不激活。账本尚未初始化时拒绝，需先 `skill-wiki-apply` |
| `skill-proposal-resolve` | validation gating：accepted 必须严格超过 `best_score`；rejected 只写 impact。技能可回滚，wiki 不回滚 |
| `skill-rollback` | 恢复 `previous` 的 active 与 best score；patterns/logs/impact 保留 |

## 宿主闭环

```text
Inference Agent（只注入 active skills，不读 wiki）
  → skill-trace-submit
  → Wiki Maintainer（外部 LLM）→ skill-wiki-apply
  → Skill Proposer（外部 LLM，按需读 snapshot/traces）
  → skill-proposal-submit
  → validation 跑分
  → skill-proposal-resolve(accepted/rejected)
  → 失败/人工回滚：skill-rollback（wiki 保留）
```

与论文一致，第一版故意不做技能检索/触发、不做 wiki 自动剪枝、不接受 neutral 提案；这些是后续能力，不写成已交付。

## 边界

- 引擎不调用模型、不跑 benchmark；`skill`/`purpose`/`body` 都是宿主提交的数据。
- skill 经验层独立于 `index.mbt.md`、`wiki/`、OKF、`state/memory` 和 `workspaces/`；不进入知识目录、检索、pack 的知识页投影。
- `state/skills/` 参与目录指纹、事务恢复、`verify`、`pack`；`state/skills` 加入 `state_directories()` 的单一白名单。
- `scripts/skills_e2e.py` 覆盖轨迹重放、pattern 基线、proposal 初始化门槛、gating、rejected 不改 active、外部编辑检测、rollback 保留 wiki、rebuild/verify；`core/skills_wbtest.mbt` 覆盖伪造 active 哈希与轨迹内容地址。二者入快速/全量门禁。
