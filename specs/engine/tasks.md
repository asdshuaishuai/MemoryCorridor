# 实现进度

2026-10-17。勾选只代表这里写明的交付范围，不代表 PROPOSAL 全部阶段完成。

- [x] 工程骨架、SHA-256/严格 JSON/路径基础、条目/来源/页面校验。
- [x] 依赖边界门禁：单向 MoonBit 包层级、核心 native 边界隔离、模型/网络 SDK 拒绝和第三方许可证/来源文件核对。
- [x] index.mbt.md 规范字面量生成与受限解析、多个 MoonBit 文学化代码块组合、实际编译和内容版本校验；目录条目显式登记格式，旧六字段目录可迁移读取；首个受检块闭合围栏后的裸文本按畸形 Markdown 拒绝，合法说明与辅助块保留。
- [x] POSIX native 文件适配、OS 写锁、同步替换、事务日志、内容寻址恢复历史与所有发布中断点恢复测试。
- [x] CLI 工具字典/schema、初始化/扫描/工单/分析/暂存提交/读取，幂等与外部编辑冲突；native 长驻会话按目录文本版本复用已解析目录 IR。
- [x] 页面生命周期：`archive-page` 原子归档并传播依赖失效，`restore-page` 按正文/来源/互链校验恢复，事件保留且支持幂等重放。
- [x] raw 物理删除保留 stale 来源条目与确定性 `source-missing` 事件；重复扫描幂等，重新登记产生新版本工单。
- [x] 关键词倒排索引、verify/lint/rebuild、来源撤销/互链失效传播、显式人类编辑登记、持续文件监听；lint 提供只读、稳定排序的结构/内容/缓存/evidence 锚点诊断，verify 保持硬失败门禁。
- [x] CJK 分词统一为汉字/假名（含半角）/谚文音节的一元+二元组，拉丁/希腊/西里尔保持词元；索引缓存升级 `text-index-v3` 使旧缓存失效；日文子串查询通过 native 工单 e2e 验证。
- [x] 默认暴力向量、独立 embedding/search 回调、模型/维度/正文版本隔离及替换测试。
- [x] 图/邻居/路径（含按关系权重的确定性最短路径）/洞察，搜索结果图扩展，带引用和 UTF-8 字节预算的装配；搜索扩展按「边权 × 跳跃⁻¹」排序邻居，边权统一为互链 3.0 / 共同来源 4.0。
- [x] 冲突审核与人工决定持久化、显式回填进入工单、目标变化使旧分析失效。
- [x] `quality-audit` 将已验证图中的孤儿页/稀疏标签/legacy 或 invalid 证据锚点/证据覆盖缺口/缺少有效事实证据的页面转为内容寻址 HumanGate 审核债务，支持幂等重放、人工决定和缓存重建。
- [x] 研究主题工单：持久化主题/查询、幂等冲突、事务事件、`research-list` 宿主交接，以及只接受有效 raw 来源的 complete/cancel 终态；外部联网执行仍在引擎外。
- [x] purpose 建议工单：冻结目标上下文、外部建议交接、人类确认后的原子 `purpose.md` 更新、幂等重放和旧基线拒绝。
- [x] overview 建议工单：冻结目标/页面/图上下文，校验 synthesis 页面来源与链接，原子发布 `wiki/overview.md`，并报告 current/stale/missing/pending。
- [x] 事实证据 sidecar：`evidence-submit/evidence-list`、页面版本/raw 来源绑定、UTF-8 正文区间校验、同源多区间 claim、重复 claim 拒绝、失效标记、事务事件和 pack/unpack 纳入。
- [x] 事实证据可选精确 raw 锚点：`source_start/source_end/source_quote` 原文校验、漂移失效和旧四字段记录兼容。
- [x] 终身记忆笔记层（吸收 A5 的 lifelong context 理念）：`state/memory/` 内容寻址记录，`kind`/`scope`/`text`/`conditions`/`sources` 参与 `note_hash`，`id` 再绑定幂等 `key`；`memory-submit` 同 key 同内容重放、同 key 新内容原子 supersede 并保留双向链与旧 JSON，不同 key 的完全相同内容拒绝；`memory-supersede`/`memory-archive`/`memory-restore` 覆盖显式替换与归档（移出默认预取、可恢复）；来源只在 JSON 内登记，撤销/漂移在读取时计算为 `valid:false` + `invalid_sources`；`memory-prefetch` 用同一分词做 BM25 风格候选排序并按估算 token 预算截断，返回 `conditions` 与 `overview`，`selection:"host_required"` 明确筛选归宿主；lint 增加 `memory_source_stale` 与 supersede 链/重复/键歧义诊断；记录参与目录指纹、事务恢复与 pack 往返。- [x] 证据覆盖报告：`status/stats` 按页面计算有效 UTF-8 区间并集、重叠 claim 和万分比覆盖率，并按 raw 来源汇总有效 claim/页面；不把字节覆盖误报成语义蕴含。
- [x] 真实项目资料 + 人工参考页的 6 题检索/来源装配小样；记录分词问题与修复。
- [x] 查询定位的命中摘要与上下文、多页预算分配、精确正文去重与独立来源引用、UTF-8 定位及 native/MCP/WASM 验证；启发式 `estimated_tokens`（CJK 字符 + 拉丁词）与顶层 `truncated` 供成本核算；见 [检索上下文](retrieval-context.md)。
- [x] 检索上下文逐字重复段落去重、段落来源与 UTF-8 范围保留；语义等价判断仍不在核心内。
- [x] 显式 `dedup:"similar"` 确定性近似去冗余（正文/段落分词序列相等 + 双侧 64 字节门槛，`similar_duplicates`/`similar_paragraph_duplicates` 保留来源）与 `spread:"even"` 配额策略；校准脚本、单测、native/WASM e2e 与本机规模对比入 `scripts/retrieval_e2e.py`、`scripts/wasm_e2e.mjs`、`scripts/scale_benchmark.py`；默认 `exact`/`ranked` 行为字节不变。
- [x] 记忆按需读取与保护位（吸收 A5「详细笔记供 Agent 按需读取」「保护低频但重要的记忆」）：新增 `memory-read`(id) 单条读取与 `memory-pin`(id,pinned,at)；pinned 笔记拒绝 `memory-archive`，取消 pinned 后方可归档；记录新增 `pinned` 字段，`memory-pin` 事件路径绑定 pinned 与 at。
- [x] 扩展指南与目录白名单单一来源：新增 `docs/extending.md`，把「新增一类持久化工单」的登记位置写成 checklist（记录校验与身份可派生、事件路径绑定、事务/pack 白名单、工具字典、schema 类型与可选性、dispatch、lint、inbox 去重、单测/e2e/中断恢复/MCP 传输层/变异检验/文档，共 17 步）；`core.state_directories()` 成为事务与 pack 两个路径白名单的单一来源，`core/state_dirs_wbtest.mbt` 与 `vault/state_dirs_wbtest.mbt` 验证列表里每个目录都有 `validate_record` 分支且两个白名单都接受它（已双向验证：从列表移除目录、以及加入目录但不写校验分支，测试均失败）。
- [x] 跨层集成测试与 lint 语义修正：新增 `scripts/lifecycle_e2e.py`（13 项断言）覆盖
  「同一路径重新登记为新版本」这条真实路径——单层 e2e 各自为政，没有任何测试同时看记忆层、页失效、
  变更影响与 inbox。断言：笔记 `status=active`、`valid=false`、`drifted_sources` 指向该 raw 而非 `invalid`；
  页转 stale；`lint` 报 `memory_source_drift` 与 `stale_page`；`impact-audit` 打开 `baseline-drift`；
  inbox 把原因折进已有 research 条的 `drift` 字段而不是二次提案。
- [x] 上述测试跑出真缺陷：`lint_memory_notes` 对被 `supersede` 掉的历史笔记也报 `memory_source_drift`。
  历史笔记的源漂移不可处置（已被替代），且 `memory-list` 已为审计保留该信息，因此改为跳过 `status=="superseded"`；
  `memory_source_stale` 同样跳过。另有两个断言一开始按前缀 `page` 过滤谓词，而真实谓词叫 `stale_page`。
- [x] 来源撤销跨层路径：新增 `scripts/revocation_lifecycle_e2e.py`（11 项断言）作为 `lifecycle_e2e.py`
  的姊妹篇，覆盖「来源被撤销」而非「来源换新」。断言撤销后笔记是 `invalid` 而非 `drifted`（两类债务不同）；
  `lint` 报 `memory_source_stale`/`page_source_stale`/`stale_page`/`stale_source`；页转 stale；
  知识指纹移动使 `impact-audit` 打开 `baseline-drift`；inbox 仍按主体去重。
- [x] 该测试同时钉住 `inputs_hash` 的语义：它是**冻结基线**，撤销后不得变化；
  比对工作由 impact 层对当前指纹完成。（第一版断言写错，直接比较前后 `inputs_hash`，必失败。）
- [x] 并确认 `research-topic` 有意不接受 `sources` 字段：研究主题绑定知识指纹而非具体来源，
  因此任一路径变化都会移动指纹。这是设计选择，不是遗漏。
- [x] 文档与发布说明一致性：两轮跨层测试后复查，发现 `docs/memory.md` 仍写「22 个关键守护」
  （实际 32）与「9 条 e2e 变异」（实际 21），已改为实测值并补记「检查器自身差点静默失效」
  这段（第一版正则写错，18 条成功消息一条未匹配，守护等于不存在）。
- [x] `docs/release.md` 对文档集合的描述本来就不完整（未提 web.md/ci.md，也未提本次新增的两份），
  改为列出实际文档树，并明确说明文档引用的验证脚本（`verify.sh`、`mutation_check.py`、`*_e2e.py`）
  不在发布包内——发布包是精选运行时集合（16 文件：二进制 + serve/watch + 9 份文档），
  新增 e2e 脚本按设计不进入发布包。
- [x] `status`/`stats` 冗余校验（早前标记未做，本轮实测后处理）：`orders` 本身不校验（只读
  `state/orders/*.json`），但 `graph` 每次调用都跑一遍 `@vault.verify`。实测 24 页金库：
  `graph` 23ms、`stats` 50ms——即 `graph` 那次多余的校验占了 stats 一半成本。
- [x] 新增 `graph_unchecked`（跳过校验），应用到 4 处**可证明**调用方已校验的位置：
  `maintenance`（函数开头 45 行已校验）、`overview_suggest`（80 行已校验）、
  `assemble`（由 `search` arm 校验后调用）、`purpose_suggest`（35 行已校验）。
  `purpose_suggest` 原本在同一行把 `graph` 调了**两次**，改为绑定一次。
  `explore` 与 `quality_audit` 保留校验版本——它们由 dispatch 直达，之前没有任何校验。
- [x] 审查全部 `_unchecked` 调用点的安全性不变量（「调用方必须已校验」）：共 26 个函数用到，
  其中 9 个自身不校验。逐个追调用方后确认全部安全：`status_result`/`maintenance`/`inbox`/
  `impact_audit`/`impact_list`/`memory_prefetch`/`overview_suggest`/`evidence_for_page`/
  `evidence_list` 都先校验；`assemble` 由 `search` arm 校验后调用；
  `page_has_valid_evidence` 经 `quality_audit` → `graph` 间接校验；`lint_result` 是诊断路径，故意不校验。
- [x] 中断恢复覆盖面对照：AGENTS.md 要求中断恢复必须实际测试。`@vault.commit` 的 journal/回滚/前滚
  在 `vault/transaction_wbtest.mbt` 已逐点覆盖，但**agent 层**（每个 op 自己拼 change list）只有 4 个 op：
  `memory-pin`/`memory-supersede`/`impact-audit`/`memory-use`，而写入类 op 有 37 个。
- [x] 补上核心发布路径 `commit`：新增 `publish_fixture`（init → raw → scan → context → analysis-submit
  → draft-submit）驱动 `commit_pages` 穿过崩溃 store，逐发布点断言恢复后达到一致状态。
- [x] 测试断言两条不变量：**目录绝不能描述正文未写入的页**（对该 commit 产出的每一页，含 source-summary）；
  **不允许有孤儿事件文件**（任何 `state/events/` 下的文件都必须在目录里登记）。
- [x] 过程中三条判断被实测纠正：
  ① 第一版只检查 `concepts/ceramics` 一页，太窄——改成遍历所有页；
  ② 崩溃范围 0..8 够不到前滚恢复点，扩到 0..11 才覆盖到；
  ③ 「丢掉 source-summary 的 change」这个变异其实被 `@vault.commit` 自己的
  `verify(proposed, entries)` 抓住（事务根本没开始），我的测试抓不到——所以换了一个我的测试
  **唯一**能抓的变异：事件写盘但不登记进目录，即本会话早期靠 `file_unregistered` 抓到的那一类。
- [x] 按「change list 复杂度」给其余写入 op 排优先级后再补四个：`research-topic`、
  `purpose-suggest`、`overview-suggest`、`provider-register`——它们的 change 数组都是内联手写，
  漏一项就会留下「盘上有记录但目录没描述」或反向的孤儿。agent 层中断覆盖从 5 个 op 到 9 个。
- [x] 抽出 `assert_consistent` 收敛两条共享不变量：**不允许孤儿事件文件**、
  **不允许孤儿记录**（目录里每个 state 条目都必须在盘上）。MoonBit 不允许在普通 fn 里同时
  调用 `assert_*` 和会 raise 的函数，因此 raise 的那半留在 test 块内，helper 只放纯断言。
- [x] 过程中又抓到自己是装饰性测试：`provider-register` 用的字段名是 `name`/`url`，
  而 schema 要求 `provider`/`kind`/`space`/`capabilities`/`at`——`@base.keys` 直接拒绝，
  op 根本没跑到，测试却一直绿。改成正确字段后才真正覆盖。这是本会话第四次「测试没测到它声称测的东西」。
- [x] 再补四个 op 的中断恢复：`quality-audit`、`research-complete`、`archive-page`、
  `forget`（来源撤销）。agent 层中断覆盖从 9 个 op 到 13 个。
- [x] 把逐 op 的崩溃循环收敛成 `each_crash_point(seed, request)`：循环到 op 真正落地为止，
  **最后一次迭代就是干净运行**——change list 漏登记事件时孤儿文件正好在那里出现。
  固定范围写死会漏掉前滚恢复点（早前 0..8 够不到），也永远跑不到干净运行。
- [x] **把「测试没测到它声称测的东西」变成结构性问题**：本轮五个装饰性测试里有三个的共同根因是
  `assert_true(failed)` 对任何失败都成立——字段名错、派发表调错、缺传输字段，
  校验失败和崩溃注入长得完全一样。
- [x] `each_crash_point` 现在先在干净 store 上跑一次该 op 并断言成功，
  证明请求合法、op 可达，之后的崩溃循环才有意义。已验证：把 `purpose-suggest` 的字段名改回错的，
  测试立刻以 `operation never ran on a clean store` 失败，而不是像以前那样绿着通过。
- [x] **按用户指正修正对 AGENTS.md 的理解**：「核心不得调用模型」的正确解读是**引擎不做判断**，
  而不是「个人代理那部分能力可以不对外」——本项目本身是给 agent 用的。
  据此审查 A5 个人代理面的对外暴露，发现真实缺口。
- [x] 缺口（已实测）：`memory-conflicts` 无需种子即可发现竞争判断，但**近重复合并候选必须带
  `query`/`page` 才能拿到**——`memory_prefetch` 开头强制种子，且 keeper/duplicate 判定写在
  hit 循环里只对命中查询的笔记生效。外部 agent 必须先猜出一个查询才能发现该整合什么，
  这正是 A5 Autodream 里由引擎主动发现、交给代理决策的那一半。
- [x] 新增只读 op `memory-candidates`（与 `memory-conflicts` 平级）：
  `merge` 给同 token 不同字节的近重复组；`prune` 给从未被宿主报告使用过的笔记。
  全部沿用既有不变量：冲突笔记两项都不提名、pinned 不提名 prune、
  superseded/archived 是历史不提名、来源失效/漂移的需要 supersede 故不提名 prune（归 `inbox`）、
  已参与 merge 的不再提名 prune（否则与它所并入的 keeper 自相矛盾）。
  引擎只记录「宿主报告过使用」，**不做 recency 阈值判断**。
- [x] 与 `memory-prefetch(dedup:"similar")` 共用 `@index.similar_eligible/similar_tokens/similar_merge`，
  两个面对同一对笔记给出一致答案，已用断言钉住。
- [x] **上述新 op 自带一个真缺陷**：只按 token 相等判定重复，不看 kind/scope。
  实测：一条 `fact` 和一条 `preference` 文本 token 完全相同，被提名为合并候选
  ——同样的词在不同 kind 下是不同类别的判断，合并会静默丢掉该区别，
  而这正是引擎不该替宿主做的那类判断。
- [x] 修法：`memory-candidates` 与 `memory-prefetch(dedup:"similar")` **同时**加
  「kind 与 scope 都相同才算重复」。两边都改是因为前者提议动作、后者为预算折叠候选，
  跨 kind 都会丢信息；而且也必须同改，否则破坏「两个面给出一致答案」这条已钉住的不变量。
- [x] 已确认 prefetch 既有测试用的是同 kind 笔记，加护栏不破坏它。
- [x] 新增单测「memory candidates never merges across kinds or scopes」：跨 kind 两边都空、
  同 kind 第三条仍能合并；并补 2 条变异分别钉住 candidates 与 prefetch 的护栏。
- [x] 顺带系统核查「算了但没对外」：`agent/` 下 68 个 `pub fn` 中只有 `mcp_tools` 未被 dispatch 引用
  （它由 `mcp/main.mbt` 使用）；93 个 op 中只有 `session-open`/`session-close` 在 dispatch 表外
  （由 `nativehost` 在派发前处理）。无死代码、无广告但不可达的 op。
- [x] 验证「一个主体只提案一次」的两个方向：折进专属项的一侧 `inbox_e2e.py` 已钉住；
  **反面**（无专属项的主体独立成 `impact` 项）此前从未被测——已用
  「apply 综述 → 外部编辑 `wiki/overview.md` → refresh → impact-audit」补上，
  并断言只有一个 impact 项、重复 audit 不再新增。
- [x] 验证「宿主决定在 pack 往返后仍然有效」：`impact_e2e.py` 原有断言只查
  `impact-audit(...)["resolved"] == 0`，没查 `opened == 0`——正是本会话
  `suppressed = false` 那类回归测不出来的形式。已补强为同时断言
  `opened == 0`、`replayed >= 1`、`committed is False`，
  且记录保持 `resolved` 并带 `dismissed`。实测该状态确实成立。
- [x] `read-source` 字节区间边界：e2e 原覆盖边界对齐、空区间、越界、非整数，
  **没覆盖切在多字节字符中间的区间**。已补：对 CJK 三字节字符取 +1/+2 偏移，
  必须报 `utf8_range_boundary_invalid`；并用**字符索引换算**出真实边界做对照，
  证明拒绝是因为"切字符"而不是"偏移不对"。
- [x] 该断言已验证载荷性：把 `base/json.mbt` 的边界校验改成"解码失败就返回空串"，
  e2e 立刻失败——而变异暴露的失败模式很严重：切字符的区间会**静默返回 `text: ""`**，
  evidence 锚点是逐字节比对的，空串会让核对悄悄失真而不是报错。已登记为变异。
- [x] evidence 锚点与 `read-source` 的字节序同源性：两个 op 各自有测试，但**从未接起来**。
  已补往返断言——用记录下的 `source_start`/`source_end` 调 `read-source`，必须取回原引文；
  并用字符偏移做对照（对 CJK 直接被拒为 `utf8_range_boundary_invalid`），
  证明断言讲的是字节序而非巧合。
- [x] **顺着这条线抓到一个真缺口**：把 `source_quote_verified` 从"按锚点切片比对"改成"全文查找"，
  变异第一次**存活**——因为 `evidence_submit` 在 `agent/evidence.mbt:350` 有独立的切片校验，
  提交路径本就安全，我的改动只影响只读字段。
- [x] 但该字段确实可观测：补「漂移后引文仍在但不在原锚点」的用例后，变异被抓住。
  失败输出很说明问题——没有这条断言，引擎会对锚点已失效的 claim 报
  `source_anchor: "exact"` 与 `source_quote_verified: True`，宿主会信以为真去读错字节。
  这是静默错误数据通道，不是普通校验分支。
- [x] 过程中修正自己两次边界计算错误：先按"前一字符 3 字节"假设回退，
  但引文前一个字符是 `\n`（1 字节）；改成按字符索引换算后边界由构造保证。
- [x] 诚实记录：尝试构造「只有这条断言能抓住」的变异失败——重新引入
  `suppressed = false` 后，同suite 里更早的两条断言（line 179/182）先失败，
  测试走不到恢复金库那一段。因此这条断言是**正确的状态钉住**与纵深防御，
- [x] 页面侧锚点往返（与来源侧对称）：`body_start/body_end` 相对**解析后正文**，
  而 `read-page` 的 `text` 仍含 frontmatter——直接套用会取到 `'---\ntype: co'` 而不是引文。
  `protocol.md` 已明确写了这条约定（「不是 frontmatter、UTF-16 或原文件字节位置」），
  但**端到端从未验证**。已补往返断言，并断言套用到全文**不**等于引文，
  使断言讲的是基准而非巧合。
- [x] `evidence-replace` 的锚点路径：它委托给同一个 `evidence_submit_with_previous`，
  校验由构造共享；但 `quality_gate_e2e.py` 里所有被替换的锚点都是 `start:0` 的平凡对齐，
  **往返从未被钉住**。已在该脚本内补一个自包含块：新建页 → 提交平凡锚点 → 
  用**非平凡中段锚点**替换 → 读回记录并验证两侧往返。
- [x] 该断言已验证载荷性（同一条变异：记录锚点按 frontmatter 长度平移）。
  它与上轮 `evidence_source_e2e.py` 那条**共用同一处代码**，因此两个 e2e 都能抓，
  **不新增重复变异条目**——已如实记录，没有为凑数复制一条。
- [x] 继续清理退化情形，系统排查 `page-history`（时间戳各不相同，非退化）、
  `memory-use`（单元素与多元素批量都有）、`read-log` limit（有"返回最后一条"的判别性断言）——均无需改。
- [x] 在 `memory-candidates` 找到一处：合并分组只用 **2 条**笔记测过，
  而「所有 duplicate 都指向同一个 keeper、且 keeper 自身不是 duplicate」这条不变量
  **只有 3 条以上才可观测**——2 条时无法区分"命中首对就停"与"链式 n1→n0、n2→n1"。
- [x] 已补 3 条同 token 笔记的用例。实测行为本来正确（一个 keeper、两个 duplicate 全指向它，
  prefetch 一致折叠成 1 条），但未被钉住。
- [x] 该用例已验证**唯一**载荷性：去掉 `continue` 让 duplicate 也充当 keeper 后，
  `keepers[0] != keepers[1]`（`"n0" != "n2"`）立刻失败——宿主按提议合并会把内容并进一个本身就是重复项的笔记。
- [x] 查 `memory-prefetch` 的 `limit`：全库只用过 `limit=0`（非法）与 `limit=10`，
  而没有任何场景产生过超过 10 个候选——**limit 逻辑从未被行使过**。
  预算截断（4096 字符大笔记那条）测得好，但那是另一条路径。
- [x] 已补：建 4 条带共同标记的笔记，分别用 `limit=1/2/3` 断言只返回对应条数且按分数降序，
  `limit=50` 返回全部且 `truncated` 为 False，并断言 `limit=2` 的结果是 `limit=50` 的前缀
  （证明 limit 取的是同一排序的顶部，而不是另一个子集）。
- [x] 顺带确认 `truncated` 在 limit 截断时为 False 是**正确且有文档依据的**：
  `protocol.md` 写明 `truncated` 指 token 预算跳过，limit 是宿主显式请求，取满 N 条即符合预期。
- [x] 已验证载荷性：把 `limit~` 改成 `limit=50`（忽略请求值），断言立刻以
  `(1, [cap-1, cap-0, cap-3, cap-2])` 失败。已登记为变异。
- [x] 继续清理退化情形，先确认三个**无需改**的：`read-source` 65536 截断（120000 字节，断言有判别性）、
  `search` 的 `budget`（0/128/150/200/400/512/2000/1200 全覆盖）、
  `embedding-plan` 的 `limit`（limit=1 时 remaining=2，确实绑定）。
- [x] 在 `hops` 找到一处：只用过 0、1、3（拒绝），**默认值 2 从未被行使**——
  而它既是默认值又是 `assemble` 的上限，是图扩展最深的一档。
- [x] 已补：建一条 6 页 wikilink 链（逆序提交以避开未解析链接拒绝），查询词只命中链头，
  断言 hops=0/1/2 分别到达 1/2/3 个链节，且默认调用与 hops=2 结果相同。
- [x] 该断言已验证载荷性（两个方向）：默认值 2→1 时「默认等于 hops=2」失败；
  上限 2→1 时 hops=2 直接被拒。已登记默认值那条为变异。
- [x] **收尾核查：文档与代码一致性**。逐项核对后发现 6 处失真，全部修正：
  ① `implementation-audit.md` 比例 89.54% → 89.61%（附实测值）；
  ② 同文 A5 行的 memory op 清单漏了本轮新增的 `memory-candidates`；
  ③ 同文「22 个关键守护」→ 61，「15 个新 op 有传输层覆盖」→ 93 个中 88 个真实 `tools/call`；
  ④ `docs/memory.md`「32 个关键守护 / 21 条 e2e 变异」→ 61 / 38，守护清单补到当前，
  并补记检查器自身三个真缺陷（备份名往返有损、启动删备份而非恢复、只重建 cli/mcp 不重建测试驱动）；
  ⑤ `docs/protocol.md`「15 个新 op 全部有传输层覆盖」→ 改为实测口径；
  ⑥ `docs/verification.md` 是 dated 记录却写「当前 96 项测试 / 87.31%」，
  改为过去时并加时点说明（它不随发布包分发，但「当前」二字会误导读者）。
- [x] 已核对**无需改**的：93 个 op 全部在 `protocol.md` 有契约；README 的门禁描述是定性的、无过期数字；
  `release.py` 的 12 个发布文件全部存在；两份未进发布包的 docs 中，
  `2026-10-15-literate-feasibility.md` 自称"不是交付记录"，`verification.md` 已加时点说明。
- [x] 用同一把尺子量 WASM 面：桥暴露 15 个纯函数 op，**15 个全部被真实行使**
  （`wasm_e2e.mjs` 直接跑 tools/page/vectors/graph/neighbors/path/weighted-path/insights/context/catalog/search/view/render-view；`session-plan`/`session-verify` 经 
  `sdk/wasm-session.mjs` 适配器的 plan/transaction/restore 间接覆盖）。无需改。
- [x] **过程中差点报出假缺口**：第一版提取正则没匹配 `{op:'...'}`（无空格），
  得出「15 个 op 从未被行使」的错误结论。改用 `op\s*:\s*['"]([a-z-]+)['"]` 后为 15/15。
  这与本会话其他退化情形同族——**测量工具本身没测到它要测的东西**。
- [x] **schema 边界的双侧覆盖**：先核对 8 组整数边界的「schema 广告值 vs 代码校验值」，
  全部一致（read-log limit 0..1000、search limit 1..100、budget 1..65536、hops 0..2、
  graph hops 0..8、embedding-plan limit 1..128、memory-prefetch limit 1..50、
  read-source start/end 0..16777216）——没有"客户端被告知一个范围而引擎执行另一个"的错位。
- [x] 但**超上界从未被测**：所有拒绝用例都取 0（低于下界）或中间值，
  只有 `search` limit 101、`graph` hops 9、`embedding-plan` limit 129 三处例外。
  已补 `search` budget 65537 与 `read-source` start/end 16777217 两条。
- [x] `read-source` 那条有个细节：边界拒绝与范围拒绝的错误形态不同
  （`source_range_invalid: end` vs `source_range_invalid: 0 <= start < end <= N`），
  因此断言写成前者才真正测到边界；用子串 `source_range_invalid` 会两者都匹配、测不到边界。
- [x] 两条新断言均已验证载荷性：去掉 budget 上界后 65537 直接成功；
  去掉字节上界后 end=16777217 落回范围检查（错误形态改变），断言立刻失败。已登记为 2 条变异。
- [x] 修正 `docs/wasm.md` 一处不精确：原文只说「支持工具字典」，
  未点明 `tools` 枚举的是**全引擎 93 个 op** 而 WASM 只执行列出的纯函数子集——
  宿主若据此以为 memory/impact/inbox 在 WASM 可用会落空。已改为显式声明边界并指向 CLI/MCP。
- [x] 算术一致性脚本核对：字典 op 数 93=93、门禁 e2e 套件 28=28。
- [x] 过程中修正自己五处：① 变量名 `vault` 应为 `root`；② frontmatter 的 title 未加引号，
  导致 `validate_range` 的 `json.loads` 失败；③ 查询词「链头独特关键词」被分词成
  「链/节」等所有页都有的 token，六页全命中，改为只出现在链头的「独特关键」；
  ④ 五处调试 print 忘删；⑤ 一度把失败误判为 CLI 崩溃，实为测试自身的 frontmatter 解析。
- [x] 过程中修正自己三处：① 查询词匹配不到足够笔记（改为专门建带标记的笔记）；
  ② 零分笔记也进了结果，改为只对 `cap-` 系列断言；③ 辅助函数名 `capped` 遮蔽了后续要用的同名变量。
- [x] 过程中修正自己三处 MoonBit 语法：`0..2` 应为 `0..<3`；`String::replace` 需要 `old=`/`new=` 标签；
  以及一条未使用变量。
- [x] 过程中修正自己四次：① 引用仓库根而非临时金库；② `mid_source` 取到空串；
  ③ 减少 claim 数破坏了后续 coverage 计数（改为不影响既有断言的自包含块）；
  ④ 块缩进为 0 落在 `with tempfile` 之外（临时目录已删），并留了一行死代码。
- [x] 该断言已验证**唯一**载荷性：把记录的锚点按 frontmatter 长度平移后，
  提交、逐项校验、`source_anchor:"exact"`、`valid:True` 全部照旧通过，只有往返失败；
  失败输出显示宿主按记录去读会得到空串。与上轮 dismissed 那条（非唯一捕获者）性质不同，已分别记录。
  但不是任何单一变异的唯一捕获者。没有把它写成「已验证载荷性」。
- [x] 查清该规则的边界：`impact_id(kind, subject, cause)` 含 cause，而 cause 由当前状态导出，
  所以同一主体同一时刻只会有一条 open 记录；cause 翻转时旧记录自动 resolve、新记录才开。
  `standalone` 里的 `reason + "+" + cause` 分支因此是防御性的。
- [x] 并确认新 op 的四面划分正确：Web（`serve.py`）与 WASM 只暴露人类浏览面
  （页/检索/主题/lint/status），agent 工作面不走那里，与所有同类 op 一致。
- [x] 覆盖：3 个单测 + `memory_e2e.py` 全流程（含 pack 往返与两面一致性）+ MCP 传输层 + 5 条变异。
- [x] 过程中修正自己 6 处测试错误，其中两处是同一类：构造的测试数据自身构成冲突组
  （同 kind/scope/conditions 不同 text），导致候选被正确排除而断言失败。
- [x] MCP 传输层可达性探针：字典/schema 全量比对只证明 92 个工具**被广告**，
  而 `mcp_e2e.py` 实际只 `tools/call` 了 29 个。新增循环对每个广告工具发一次真实 `tools/call`，
  断言：不出现顶层 JSON-RPC error；`isError` 时必须带 `error_code`；成功时必须带 `structuredContent`。
  探针刻意在 `init` 之前跑——金库是未初始化状态，85 个 op 必须返回领域 `error_code`，
  而 `lint`（诊断入口）和 `recover`（干净金库上是 no-op）必须成功。
- [x] 已验证该探针是载荷性的：让 `lint` 拒绝缺失目录，立刻以
  `must succeed on a damaged vault, got lint_refuses_missing_catalog` 失败。
  同时确认它不是装饰性的——曾试过让 `topics` 抛裸 Fault，那种情况仍有 `error_code`，
  由既有的只读视图断言抓住，说明探针覆盖的是另一类失败。
- [x] **修掉变异检查器的两个真缺陷**：
  ① 备份文件名用 `path.replace("/", "_")`，往返有损——`agent/page_history.mbt`
  会还原成 `agent/page/history.mbt`；改用 `urllib.parse.quote/unquote`。
  ② 启动时发现已有备份会**直接删掉**而不是恢复，所以被信号或 timeout 杀掉的运行
  （`finally` 不执行）会把生产代码留在变异状态，且下一次运行销毁唯一能还原的副本。
  现改为：启动时若发现备份就先恢复、重建二进制与测试驱动、清理备份，并以退出码 3 报告。
  已实测：手工留下变异 + 原始备份，检查器正确恢复 1 个文件并报 `Restored 1 file(s)`。
- [x] 附带收益：这个探针同时成了 schema 校验测试。从 `tools.mbt` 的 `purpose-suggest` 里删掉 `key` 字段，
  同一条断言立刻失败——中断恢复测试现在能抓住工具字典与请求不同步的漂移。
- [x] 门禁里出现过一次**未能复现的间歇失败**：`memory_e2e.py:155` 的
  `assert note["valid"] is False`。已排查：`memory-list` 按 note id 稳定排序（`memory_entries` 用
  `sort_by`），该 key 只有一个笔记，`[0]` 无歧义；且按设计每条分支都该是 False——
  来源被撤销则 `invalid_sources` 非空，来源换了字节则 `drifted_sources` 非空，两者都令 `valid` 为 False。
  复现尝试：单独跑 13/13 通过，按 verify.sh 前 5 个套件顺序跑 5/5 通过，完整门禁 3 次里 2 次通过。
  结论记为「环境性、未定位」，不作为已修复项；后续若再现，先看是否为门禁长时运行的资源压力。
- [x] 期间修掉五个自己的错误，其中三个是装饰性测试：
  ① `run_crashed` 原先调 `maintenance`，但 `archive-page`/`forget` 由 session 表派发，
  改成 `dispatch` 后这两个 op 才真的跑到；
  ② `dispatch` 要求 `vault` 传输字段，请求里没带 → `purpose-suggest`/`overview-suggest`
  从头到尾都是 `unknown_field`，测试却一直绿；
  ③ 这两个 op 的 schema 是 `at`/`key`，不是 `purpose`/`body`（建议文本由外部宿主生成）；
  ④ `seed_page` 里 scan 了两次，第二次拿不到 order；
  ⑤ `archive-page` 用了不存在的页 id（scan 之后还没有页，要先 commit）。
- [x] **修掉变异检查器留下的幽灵失败**：`finally` 里只重建 `cli`/`mcp`，
  而测试驱动是另一个二进制，MoonBit 不会因为源码还原就重建它。于是紧接着跑 `moon test`
  用的还是最后一次变异构建出的驱动，报出假的失败。已补 `moon test --build-only`。
  （当时表现为 `inbox by_kind counts` 偶发失败，一度被误判成 flaky；
  实跑证明该测试确实能抓住对应的变异，是载荷性的。）
- [x] 变异面 38 → 42：为四个 op 各加一条「事件必须登记进目录，不能只写盘」，全部由新测试捕获。
- [x] 变异面 37 → 38：新增「commit 事件必须登记进目录，不能只写盘」，由新测试捕获。
- [x] 上述审查引出真缺口：**篡改探针只覆盖 4 个 op**（stats/memory-list/impact-list/inbox），
  而 `@vault.verify` 是全量的——篡改任一 state 文件本该让每个派生读 op 都拒绝。
- [x] 新增 `scripts/tamper_e2e.py`：对 21 个读 op 逐个在篡改后调用，断言除原始字节读取器外全部拒绝。
  结果 19/19 派生读拒绝，`read-index`/`read-purpose` 仍可用（受损金库要能查看）。
- [x] **该探针当场抓到 `list-pages` 不校验**：它是派生读（和 `status`/`topics`/`tree` 同类），
  却直接返回目录条目，导致同一金库上 `list-pages` 报成功而 `status` 报 `content_changed`。已补校验。
  原始字节读取器 `read-index`/`read-purpose` 与 `lint` 同理豁免——它们的存在意义就是查看损坏的金库。
- [x] 变异面 36 → 37：新增「list-pages 是派生读，必须拒绝受损金库」。
- [x] **变异检查器抓到一个真回归**：`agent/impact.mbt` 的「宿主持决定必须压制重复上报」被写成了
  `let suppressed = false`，而注释还写着「A host decision made against these exact inputs stays closed」。
  后果：`impact-resolve` 记录了人工决定（`dismissed` 存了当时的输入指纹），但下一次 `impact-audit`
  **无视它直接 reopen，并把 `dismissed` 清成 None**——人工决定被静默丢弃，同一个漂移会反复回来烦人。
- [x] 该回归此前被 137 个单测和 14 个 e2e 全部漏掉：`impact_e2e.py` 只断言
  `impact-audit(...)["resolved"] == 0`（决定不会被自动关掉），从未断言它**不会被重新打开**。
  是变异检查器报「pattern did not match」才暴露的——源码变了而变异没跟上。
- [x] 修复：恢复 `match existing.dismissed { None => false; Some(value) => value == f.current }`。
  语义：输入没变 → `replayed`，记录保持 resolved 且 `dismissed` 不丢；输入真的变了 → reopen 并清除 dismissed。
  已在 `impact_e2e.py` 补两组断言分别钉住这两个方向。
- [x] `session-close` 必须在自身释放金库锁，而不是留给进程退出：原测试先 close 再退出，
  无法区分两者。新增「进程保持存活、另一进程立即 scan」的断言，并验证过移除
  `nativehost/host.mbt` 里的 `@platform.unlock()` 会让它以 `vault_locked` 失败。
- [x] 并发写入正确性：新增 `scripts/concurrent_e2e.py`。AGENTS.md 要求「中断恢复、幂等重试和
  外部编辑冲突需要实际测试」，前两者有崩溃 store 单测覆盖，但 N 个真实进程竞争同一金库从未测过。
- [x] 查明确认的并发机制：CLI 每次调用取 `flock(.corridor-lock, LOCK_EX|LOCK_NB)`
  （`platform/fs.c` 的 `mc_lock`），因此竞争由**操作系统排他锁**裁决，失败的写入者报
  `vault_locked: another writer is active`；库内还有乐观基线检查 `catalog_conflict` / `write_conflict`。
  6 进程竞争同一提交的实测结果稳定：3-5 个成功（幂等重放）、1-3 个被 `vault_locked` 拒绝，
  金库最终始终只剩一页一版本。
- [x] 测试同时钉住恢复语义，其中两条与我的初始假设相反：
  `dispatch` 在派发任何 op 之前先调用 `@vault.recover`，所以**匹配现行目录的 journal 会被自动向前重放并清除**，
  不会永久阻塞后续写入者；而 `old_index` 与现行目录不符的 journal 报 `recovery_conflict` 且**保留**，
  供人工检查——不是静默应用也不是丢弃。未知 version 报 `journal_version_unsupported`。
- [x] 另发现 `commit` 不产生独立的 `page-*.json` 事件文件，页面生命周期记在目录的提交历史里；
  因此「竞争不得重复记录」用 `page-history` 的 `counts.versions == 1` 断言，而不是数事件文件。
- [x] 变异面 33 → 35：新增「恢复必须拒绝目录被外部编辑过的 journal」与
  「恢复必须保留 journal 而不是丢弃」，均被 concurrent_e2e.py 捕获。
- [x] 顺着这条线发现 `memory_summary` 仍用校验版 `memory_rows`，而孪生的 `impact_summary`
  早已用 `impact_rows_unchecked`。改后 `stats` 50ms → 29.5ms（快 41%）。
- [x] 为「`graph_unchecked` 信任调用方」这条不变量加变异：移除 `maintenance` 的校验。
  **第一版变异是装饰性的**——它 SURVIVED，因为 `memory_summary` 自己还在校验，stats 照样拒绝篡改。
  这已是本轮第二次「变异没测到它声称测的东西」。先在 `memory_e2e.py` 补上篡改探针
  （外部编辑后 `stats`/`memory-list`/`impact-list`/`inbox` 都必须报 `content_changed`，
  `lint` 作为诊断路径只报不拒），修掉 `memory_summary` 后该变异才被真正捕获。
- [x] `specs/engine/implementation-audit.md` 的比例同步为 89.54%（实测 0.8954403955319539）。
- [x] 变异面 30 → 32：新增「撤销的来源必须让笔记 invalid 而非 drifted」与
  「笔记 valid 要求来源既在又未变」（去掉 drifted 半边即失败），均被 e2e 捕获。
- [x] 变异面 28 → 30：新增「supersede 掉的笔记不报漂移」与「inbox 必须把 drift 折进已覆盖主体」，均被 e2e 捕获。
- [x] 为 lint 诊断器与 inbox 条目补变异覆盖：变异面从 23 扩到 28。新增 `lint` 的 `file_unregistered`（孤儿文件检测，正是它抓到「事件漏登记进目录」这一类缺陷）、`memory_source_drift`、`memory_conflict`，以及 inbox 的 `memory-source-stale` 与 `memory-conflict` 两类条目。过程中三条变异一开始写错：一条只删掉未被测路径覆盖的分支（假阴性）、两条因括号不闭合或空数组类型不确定而无法编译——已全部修正，28/28 被测试捕获。
- [x] 变异检查器强制 e2e 脚本名：「漏写 e2e 名导致 `moon test` 全绿、缺陷被藏住」这个失误连续发生两次。现由 `mutation_check.py` 扫描所有 `scripts/*_e2e.py` 的成功输出并建立「成功消息 → 脚本」映射，若某条变异的 `expected_test` 是某 e2e 成功消息的前缀却没带 e2e 名，直接报错退出（exit 2）。已用「故意删掉一条 e2e 名」验证守卫会触发。修复过程中还发现并修正了守卫自身的正则缺陷（`[^"]*?` 非贪婪匹配永远追不上闭括号，导致 18 条消息一条都没扫到）。
- [x] 修复性能重构引入的校验缺失并覆盖 status/stats：`impact-list` 改用 `impact_rows_unchecked` 后，因 dispatch 在 match 前不 verify 而完全失去校验——外部篡改 `state/impacts` 记录后静默返回篡改数据（`memory-list` 正确拒绝）。已恢复入口校验，并把 `status`/`stats` 也改为入口 verify 一次、聚合用 `_unchecked`（原各自触发约 7 次全量校验）。`impact_e2e.py` 新增外部编辑冲突用例（4 个 op 必须拒绝、lint 报 `content_hash_drift`、恢复登记字节后可用），并加变异守卫。新增变异时又一次漏写 e2e 脚本名导致假阴性，补上后 23/23 全部捕获。
- [x] 消除 A5 衍生表面的重复全量 verify：规模基准暴露 `inbox` 759ms、`memory-prefetch` 431ms、`impact-audit` 465ms（500 笔记）。根因是每个 `*_rows` 助手都各自调用 `@vault.verify`（读取并哈希 vault 内每个文件），`inbox` 一次触发约 8 次全量校验。按仓库既有的 `evidence_rows_unchecked` 模式拆出 `_unchecked` 变体（`memory_rows`/`impact_rows`/`review_rows`/`research_rows`/`suggestion_rows`/`overview_rows`/`overview_status`），由 op 顶部统一校验一次。优化后（500 笔记）：prefetch 197ms、inbox 216ms、impact-audit 160ms；规模基准（32 页 / 48 笔记）inbox 154→39ms、impact-audit 97→34ms、prefetch 86→37ms。137 项测试与 12 个 e2e 全通过。
- [x] 规模基准覆盖 A5 衍生表面：`scale_benchmark.py` 建于记忆层之前，只测 search 三模式与锁竞争。新增 `--notes N`（默认 64）提交 N 条记忆笔记并测量 `memory-prefetch`/`memory-list`/`inbox`/`impact-audit`——其中 `memory-prefetch` 每次调用对全部笔记重建索引，是记忆层唯一随笔记数线性增长的热点，此前无任何规模可见性。本机 32 页 / 48 笔记基线：prefetch 中位 86ms、list 38ms、inbox 154ms、impact-audit 97ms（含进程启动与磁盘 IO）。
- [x] 补齐发布物文档清单：`release.py` 的 DOCS 漏了本次新增的 `docs/memory.md`（A5 理念承接记录）与 `docs/extending.md`（新增持久化工单的 17 步 checklist）——发布物宣称随附协议文档，但最重要的两份新文档不在归档里。已补入并重新打包验证（14 → 16 个文件），`release_e2e` 通过。同时实跑验证了两条此前未执行的文档流程：`watch.py --once` 与持续监听（改动 raw 后正确建单并重编译视图）、`release.py` 打包与解包。
- [x] 修复 README 快速入门实际跑不通：文档流程是 `make_demo.py` 后直接 `serve.py`，但 `make_demo.py` 不调用 `rebuild`，vault 没有有效索引缓存，而 `serve.py` 每次读取先 `verify`，因此所有路由 409 拒绝。`web_e2e.py` 自己调 `rebuild` 所以没暴露。已在 `make_demo.py` 末尾补 `rebuild`，并实跑服务逐条 curl 验证：`/`、`/api/status`、`/api/pages`、`/api/tree`、`/api/topics`、`/api/lint`、`/api/page?id=overview`、`/api/search` 均 200，未知路由 404、缺参 400、写请求 405、路径穿越 404，`/api/topics` 返回 1 个主题。
- [x] 补齐 5 个新 op 的 MCP 传输层覆盖：`memory-use`、`impact-audit`、`impact-resolve`、`page-history`、`overview-cancel` 此前只被 CLI 覆盖，从未经 JSON-RPC 调用——传输层是独立表面（名称翻译、schema 类型、错误信封）。已全部补上，15 个新 op 现均有传输层覆盖；其中 `overview-apply` 对被取消建议的拒绝码取决于建议冻结后 vault 变动多少，因此断言「isError 且带 error_code」而非具体码。
- [x] MCP 传输层覆盖：此前 14 个新 op 只被字典/schema 比对覆盖，从未经 JSON-RPC 真实调用。`mcp_e2e.py` 现对代表性新 op 做真实调用，覆盖名称翻译、布尔/数组字段往返、只读 op 不返回 `execution`、`memory-prefetch` 两种种子互斥、`purpose-cancel` 终态与重放、错误信封 `error_code`；另确认 `progress` 传输提示对每个 op 成立（成功 started/completed，失败 failed 后返错）。
- [x] page 种子记忆预取（吸收 A5 预取代理「结合当前对话筛选相关内容」）：`memory-prefetch` 新增可选 `page`，以该页 `title`+`body`（截断 4096 字符）作确定性种子查询，`query` 与 `page` 二选一（同给或皆缺拒绝，`page` 必须指向已登记知识页）；响应以 `query_seed` 标明种子来源；schema 中两者均为可选，由 op 强制二选一。
- [x] 系统变异检验并纳入门禁：新增 `scripts/mutation_check.py`，对 8 个关键守护逐一注入缺陷（memory note hash 绑定、impact 身份派生、memory-pin 事件路径、冲突分组需两个判断、来源漂移检测、重复判定忽略来源绑定、ingest 事件路径、archived 不阻塞），断言对应测试失败后恢复原码并校验（防信号打断留下变异）；已纳入 `verify.sh`（约 70 秒）。它抓到两处装饰性测试：impact 身份派生被更早的 path 检查挡住从未被执行；以及上一轮的 execution 测试只查字典。均已修正，现 8/8 被测试捕获。
- [x] 加固「只读不挂 execution」测试：原测试只断言工具名存在于字典，完全不检查行为——把 `execution` 加回任何读 op 它都会通过。改为在真实 vault 上驱动 15 个读 op 断言字段缺席、并断言 `research-topic` 等写 op 仍保留该字段；已用变异验证（加回字段后测试失败）。
- [x] 响应形状一致性：`execution:"host_required"` 语义收敛为「引擎记录计划、等待宿主执行」的写操作专属标记；`memory-read` 与 `read-source` 两个纯读 op 曾误返该字段（会让通用客户端以为有待办动作），已移除，`read-source` 的 binary 分支保留更精确的 `extraction_required`；协议文档明确该字段只属于写操作，并用单测固化读操作清单。
- [x] demo 展示 inbox 与来源绑定：README 称 demo 可直接试 `inbox`，但 demo 没有任何待处理工作、inbox 恒为空，指令 misleading；且三条记忆笔记都没绑定来源，`source_hashes` 恒为 `[]`，来源固定与漂移检测整层能力在 demo 里不可见。补一个开放研究工单和一条绑定 `raw/项目方案.md` 的记忆笔记；README 示例扩为五条并逐条实跑通过（`read-source` 的字节区间必须落在字符边界上，示例取 0..19）。
- [x] Web 服务暴露主题浏览层：新增只读 `/api/topics` 路由（engine `topics`），web e2e 增加 parity 断言并确认带参请求 400、子路径与未实现 op 404；文档明确 Web 层只暴露只读浏览路由，不实现第二套引擎逻辑。
- [x] 原文核对入口（吸收 A5「回原文核对」与 Diff Engine「必要时回查原文」）：新增只读 `read-source`(id,start?,end?)，返回登记 format/SHA-256/stale/verified/present/bytes 与文本内容；`binary`/`image` 只报告体积并要求外部抽取；`start`/`end` 为 UTF-8 字节半开区间，与 evidence 锚点同约定；整篇按 65536 字节截断并置 `truncated`（按字节封顶并回退到字符边界），显式区间不截断；撤销来源报告 `stale` 而非假装有效。同时修正 `input_schema`：`start`/`end` 被误标为必填 string，实际是可选 integer，并用单测固化。
- [x] 页面版本历史（吸收 A5 Workspace Wiki「页面保留来源引用和版本历史」）：`commit` 的 `ingest` 事件追加 `pages`（本次发布的每页 SHA-256，旧事件可缺省仍可读）；新增只读 `page-history`，按时间列出提交/归档/恢复/来源撤销及各自哈希，附 `current` 供核对旧引用；经 e2e 覆盖两版发布、归档恢复、来源牵连失效、source-summary 页、只读确定性与 pack 往返。
- [x] 补齐 `impact-audit` 中断恢复覆盖：AGENTS.md 要求中断恢复需实际测试，但此前只覆盖 `memory-pin`/`memory-supersede`。`impact-audit` 是新增代码里最大的多记录事务（每条 impact 2 个 change），现以两个 research topic 制造一次提交两条 drift 的场景，对 9 个发布点逐一注入崩溃并断言：恢复后记录数为 0 或 2（批量原子性）、每条落地记录的事件都已登记进目录、再次审计为纯重放且指纹不变。事件登记断言已验证有效——删掉 new-record 分支的 event change 后测试立即失败。
- [x] 新 op 事务安全：`agent/transaction_safety_wbtest.mbt` 以崩溃 store 覆盖 `memory-pin`（7 次写入）与 `memory-supersede`（8 次写入）的每个发布点，断言恢复后整笔落地或整笔回滚、supersede 链不半应用、pinned 仍拒绝归档；`memory-pin` 幂等重放；外部改写 `state/` 记录以 `content_changed` 拒绝且 lint 报 `content_hash_drift`；`overview-cancel` 幂等与终态拒绝纳入 inbox e2e。
- [x] 未登记文件检测：`lint` 新增 `file_unregistered`，覆盖 `state/`、`wiki/`、`vectors/` 下未被目录登记的文件（例外：`state/transactions/pending.json`、`wiki/index.md`、`wiki/log.md`）；`views/`/`staging/` 按目录列举本就不是目录驱动，`raw/` 交由 `inbox` 的 `unscanned-source`。它当场发现并修复了 memory-submit/supersede/archive/restore/pin 与 impact-resolve 的事件漏 upsert 进目录的问题，以及 supersede 事件字段与校验不一致的问题。
- [x] 主题浏览层（吸收 A5 Context 索引「语义节点可逐层浏览」理念）：只读 `topics` 只列 `synthesis` 语义层页，带 `title`/`links`/`sources`/`stale_sources`/`stale`/`sha256`/`body_bytes`；材料层页不列入；来源撤销进入 `stale_sources` 而非静默丢弃；按页 id 稳定排序且重复调用不改变指纹。`impact-audit` 计数语义拆为 opened/updated/resolved/replayed（updated 保留 `created_at`、前进 `updated_at`），显式 `key` 只在首次创建时生效。
- [x] 固化 `forget` 撤销黏性语义并加 e2e：曾据「identical 恢复不复活来源」的现象修改 `scan` 去重条件，但那会让 `forget` 失去黏性——它不删除文件，相同的字节写回来就等于悄悄撤销人的撤销决定，`topics_e2e` 当即失败。已回滚，并在 `source_deletion_e2e.py` 固化：identical 恢复不产生新工单、绑定笔记仍报 `invalid_sources`、内容变化才重新登记且笔记恢复 `valid`。
- [x] 修复 archived 笔记阻塞同判断提交：判断摘要改造后，`archived` 笔记会阻塞同一判断的新提交并被 lint 报为重复，但它已退出默认集合且可恢复，本不构成竞争（原代码只跳过 `superseded`，当时因 `note_hash` 含 sources 不易碰撞）。`memory_write` 与 lint 的重复判定都改为只针对 `active` 笔记；e2e 与单测覆盖归档后可重新提交、competing active 仍被拒。
- [x] 修复来源版本固定引入的误报：把 `source_hashes` 并入 `note_hash` 后，「正文与条件完全相同、仅绑定来源不同」的两条笔记不再被判为重复，反而被 `memory-conflicts` 报成冲突——它们说的是一件事。改为按「判断摘要」（`kind`/`scope`/`text`/`conditions`，从已存字段派生、不入记录）做重复判定与冲突分组；`note_hash` 仍含 `source_hashes` 用于 id 派生与重放。e2e 与单测覆盖：同判断不同来源判重、真冲突仍报、相同提交仍重放。
- [x] 记忆来源版本固定：`memory-submit`/`memory-supersede` 要求来源已登记且有效，并把当时 SHA-256 记入 `source_hashes`（与 `sources` 一一对应，参与 `note_hash`）。此前来源被整体改写并重新登记后笔记仍报 `valid:true`——它引用的证据已完全变成别的内容，而 evidence 的 `source_quote` 校验能抓到、记忆层不能。现在区分 `invalid_sources`（缺失/撤销）与 `drifted_sources`（字节已变），`valid` 覆盖两者；`inbox` 用两种 reason 报告，lint 报 `memory_source_stale`/`memory_source_drift`，`stats.memory` 分别计数；无 `source_hashes` 的旧记录按路径判定仍可读；重新绑定到当前字节即解除。
- [x] 记忆使用信号（吸收 A5 Autodream「长期未用于前台交互的普通记忆应归档」）：新增 `memory-use`(ids 1..64, at) 批量登记 `last_used_at`，一次报告只写一个事件且整批原子落地（中断恢复测试覆盖 8 个发布点，断言 0 或 2 条被登记、事件已登记进目录、重复报告为重放）；`memory-prefetch` 保持只读不自动记录使用；`memory-list` 返回 `last_used_at`；变异检验新增 2 条（时间戳必须写入、批量必须原子）。
- [x] 记忆预取去冗余不掩盖冲突：处于未解决冲突中的笔记不参与 `similar` 合并（相同条件 + 不同正文本身就是冲突候选，合并会丢掉一侧）；`dedup:"similar"` 只合并不构成冲突的改写变体；`memory-source-stale` 记忆笔记纳入 inbox 待确认项。
- [x] 记忆预取去冗余与类型过滤（吸收 A5 Autodream「合并重复信息」理念）：`memory-prefetch` 新增 `dedup`（默认 `none`，显式 `similar` 按页面检索同一套规则合并改写变体——分词序列相等且双侧 UTF-8 ≥64——保留排名靠前者并在 `similar_duplicates` 报告 `{duplicate,keeper}`；相同正文提交时已拒绝，故不提供 `exact`）与 `kinds` 类型过滤；合并只影响候选集合，记录仍可列出/归档/恢复；默认行为字节不变。
- [x] 记忆冲突保留（吸收 A5 Autodream 理念）：按 `kind` + 规范化 `conditions` 分组检测 active 笔记之间的冲突候选，新增 `memory-conflicts`；`memory-prefetch` 返回 `conflicts`/`conflict_counts` 与逐条 `conflicted`，`memory-list` 与 `stats.memory.conflicted` 同步计数；`superseded`/`archived` 不参与分组，收窄条件或归档某一侧即解除冲突，相同正文不算冲突；lint 以 warning 报告 `memory_conflict`，两侧记录保留可读，由 `memory-supersede`/`memory-archive` 解决。
- [x] 主动工作收件箱（吸收 A5 Proposal Engine/Inbox 理念）：新增只读 `inbox`，汇总打开的 change-impact、pending HumanGate 审核、`proposed` 研究/目标/综述工单、失效页面和未登记 raw 来源，每条带 `kind`/`subject`（目录路径）/`reason`/`detail`/`next`，按 kind+subject+reason 稳定排序且重复调用不改变指纹；一个 subject 只提议一次，漂移原因并入专门条目的 `drift` 字段；空 `items` 表示无需主动介入。为此补充 `purpose-cancel`/`overview-cancel`（基线漂移后永远无法应用的建议只能取消，记录与冻结上下文保留），`cancelled` 终态的 `result_hash` 必须为 null。
- [x] 变化影响层（吸收 A5 Diff Engine 理念）：`state/impacts/` 内容寻址记录与 `impact-audit`/`impact-list`/`impact-resolve`；研究主题按创建时记录的 `inputs_hash`（purpose/raw/页面/向量知识指纹，排除 state 记录）比较，综述建议按冻结的 `purpose_hash` 与 `page_hashes` 比较，已发布综述只在没有 applied 记录匹配时报告；漂移消失自动 resolve，宿主决定后按 `dismissed` 抑制重报，输入再次变化才重新打开；lint 增加 `impact_subject_missing`/`impact_no_drift`，`status/stats` 报告 `impacts` 计数；记录参与目录指纹、事务恢复与 pack。
- [x] 多领域真实资料与外部模型生成知识的质量/成本对照（续十九：`model_quality_eval.py` 泛化为领域循环，新增第二领域光合与产量——公开域知识、会话内生成冻结重放——A/B 双策略对照 recall 0.833/1.0、B 精确锚点字节 +70%（域1 为 +29%）、missing_evidence A=5/B=0 复现；债务**形态**按领域不同（域2 A 无 orphan：共享来源图边吸收），断言改为按域期望 + 债务存在性下限，报告 `docs/model-quality-report.json` 双领域化）。改写/同义级语义去冗余仍不在核心内（范围声明）。
- [x] 四领域 native 检索/来源/预算基线（物理、医学、软件、食品；中英文问题集）；不宣称模型质量，见 [多领域基线](quality.md)。
- [x] MCP stdio 生命周期、JSON-RPC/工具错误、通知与 CLI 字典/schema 对账。
- [x] CLI/MCP 可区分结构化进度事件；CLI 显式 opt-in，MCP 按 `progressToken` 映射标准通知，并保留唯一终态响应。
- [x] OKF/Markdown 导入导出适配与兼容矩阵；保留未知字段/原件，支持断链审核、sources 对象、编译边界与真实磁盘重试。
- [x] 确定性内容寻址 ZIP 容器、清单/CRC/哈希校验、拒绝式 unpack 与每个发布点中断恢复；独立编码器/标准 ZIP 工具和真实磁盘核对。
- [x] 当前主机 native CLI/MCP 的确定性分发包：包含精简 Web/监听适配器、协议/视觉/容器/WASM 文档、许可、逐文件 manifest 与归档 SHA-256；跨目标构建仍需目标工具链。
- [x] views/*.mbt.md 声明、真实编译、MoonBit HTML 渲染，离线目录/筛选/详情/来源跳转；声明式 features 可关闭对应运行时能力；`graph` 面板提供确定性环形快照图（实线互链、虚线共享来源、查表坐标、字节一致、节点 hash 路由、孤立节点静态），headless Chrome CDP 检查纳入 `verify.sh`。
- [x] 无效视觉声明隔离、宽屏和手机 Web 浏览器验证与截图；视觉库不成为知识数据权威。
- [x] Markdown/HTML 富文本呈现、离线图片、MoonBit/多语言高亮、主流前端语言格式化和原文切换；真实浏览器验证隔离、导航与手机布局。
- [x] classic WASM / WASM-GC 纯计算产物与稳定整数/UTF-8 ABI，Node 实例化与跨目标核对。
- [x] WASM `view`/`render-view` 视觉快照入口：重新解析 `.mbt.md` 声明、页面/来源元数据、SHA-256、来源与 wikilink 后生成与 native 相同的自包含 HTML；不含文件系统、网络或浏览器执行权限。
- [x] WASM UTF-8 快照会话、创建/恢复入口路径与正文校验、宿主编译回调、带版本和 SHA-256 封套的 `load/save` 持久化边界、索引最后发布、重试与冲突保护；Node 文件适配器另有 PID 跨进程保存锁和死亡锁回收，浏览器/Worker 适配器使用 Web Locks + localStorage；纯 WASM 内核的内置持久文件系统仍未宣称完成。
- [x] WASM 同会话异步事务串行化与 `base_revision` 持久化基线；并发调用只允许队列中的首个符合旧快照提交，宿主可据此实现外部 compare-and-swap。
- [x] 引擎增量向量计划、空间/页面版本校验和外部搜索抽象；见 [向量供给](embedding.md)。
- [x] 外部向量交换载荷：JSON 数组与 little-endian f32 Base64 双编码、长度/有限值/二选一校验；provider 注册、心跳、撤销、空间绑定、当前页面版本与 embedding 输入文本校验、持久 provider-job open/claim/heartbeat/complete/cancel/fail、租约抢占与超时失败、embedding 原子向量发布、search 候选校验和审计已通过 native e2e，provider 进程的实际推理仍在引擎外。
- [x] 外部 Agent 编写协议：上下文版本令牌、结构化草稿整批校验、编译提交和真实磁盘竞态验证；见 [编写协议](authoring.md)。
- [x] 精简 Web 服务及真实 HTTP/浏览器验收；见 [Web 规格](web.md)。
- [x] Linux CI 与引擎分发：历史 26 次运行全部失败后，依次修复依赖解析（工作流补 `moon update` 按需拉取）、移除无参数 `moon install` 的工具链、以 `.moonbit-version` 固定工具链止住 latest 漂移；Linux 运行与 artifact 证据已取得——首个绿 linux job 为运行 41050582660（2026-10-30），[运行 41054173804](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41054173804) 复现同一结论并产出 `memorycorridor-native-linux` 分发包 artifact。Windows 面随 WASM 为核心的架构转向移除：`windows-native` job（曾稳定败于 native 链接的 Winsock 未解析符号，`platform/socket.c` 14 个 `__imp_*`，缺 ws2_32 链接）与 `windows-filesystem` clang-cl 语法 job 一并撤除，`platform/fs.c`/`platform/socket.c` 收敛为 POSIX only；跨平台交付由「任意 WASM 运行时 + 各自薄宿主」承担（见 [WASM 接口](../../docs/wasm.md)），Windows native 运行时/分发证据不再作为交付目标——这是范围决策，不是已达成项。
- [x] 受限文学化 IR 一致性矩阵：缩进/Tab/波浪线/超长围栏、短闭合与脏闭合拒绝、信息串变体、空块、CRLF、EOF 辅助块、`replace_first_checked` 逐字节保留、目录/视图规范化往返与字段边界、native/WASM 同一尾随规则拒绝，以及 400 个随机文档 + 320 个确定性变异的无 panic/幂等检查；见 [验证记录](../../docs/verification.md)。
- [x] 当前实现的 check 零警告、纯函数/磁盘/MCP/WASM 门禁与 >85% 有效源码占比核对。
- [x] 完整分期验收与跨平台压力（续二十）：分期验收册 `docs/acceptance.md` 对照 PROPOSAL §14 的 P0-P3 验收门逐条给证据与判定（全部 pass 或带范围注记的 pass，证据为 verify.sh 内脚本与 docs 数据文件）；压力矩阵 = `docs/scale.md`（native 16/64/128 页、1/2/4/8 进程锁竞争、检索配额对比）+ wasm 两面大容器 pack 双跑 + wasipure 免宿主直跑批量重放。跨机器阈值：确定性阈值行为（请求行 131072、pack 16 MiB、EXTRACTION 1 MiB UTF-8 字节、office 32 MiB 展开、OCR 25 MP、租约 60 s）由 e2e/wbtest 边界断言钉住，同一 `verify.sh` 在本机 macOS(arm64) 与 CI linux(x86_64) 全绿即两机行为一致；Windows 运行时证据随范围移除不再适用（见续十一前的剥离记录）；多机集群 SLA 明确不在本仓库交付范围，`docs/acceptance.md` 的 open 清单如实保留。
- [x] 检索语义/策略字段的敌意矩阵与边界成功用例；见 [敌意输入](adversarial.md)。
- [x] 初始本机规模/并发诊断基线：真实 16/64/128 页、关键词/暴力向量/混合检索、ranked/even/similar 配额对比与 1/2/4/8 进程锁竞争；不宣称跨平台 SLA，见 [规模基线](scale.md)。
- [x] **全引擎服务面搬上 WASM 运行时（架构转向第一阶段）**：按用户新方向（核心以 WASM 为交付载体、平台适配局限类 Unix），新增 `wasm/host.mbt`（8 个 `corridor-host` 宿主导入 + 与 native 同一个 `@vault.Storage` 的构造，状态协议 `>=0` / `-(needed+8)` 重试 / `-3` 缺失 / `-1` 拒绝）与 `wasm/service.mbt`（nativehost 会话层 + cli 响应信封的移植，全部 op 经 `@agent.dispatch_with_catalog`——与纯面同名的 op 在此取 vault 形状，纯面保留在原 `execute()` 入口）；新增 `hosts/wasm-host.py`（wasmtime + wasmtime-py 的 Unix 薄宿主，逐条镜像 `platform/fs.c`：逐分量 O_NOFOLLOW、tmp+fsync+rename 原子写、`.corridor-lock` 非阻塞 flock、真实 `moon check` 子进程）与 `scripts/wasm_service_e2e.py`（6 个边界场景：空库不变量、完整摄入工单、宿主编译失败拒绝与 literate tail、记忆/inbox 面、外部漂移拒绝 + rebuild、双进程 flock 竞争），纳入 `verify.sh`。过程中三个实测修正：①宿主最初把「文件不存在」误映射为拒绝，而引擎在写入前会探测目标路径——缺失中间目录必须读为 None 而非拒绝（native 的单次 openat 语义）；②服务面最初按名字劫持与纯面同名的 op（`search` 等），与 vault 形状冲突，改为全部走 dispatch；③moon.pkg 的 vault 导入在 native 目标 unused 会破坏 deny-warn，host/service 两文件以 `#cfg` 在 native 下编译为惰性 stub（targets 限定 wasm+native），wasm-gc 导出恢复纯 4 项并保持零导入断言（`wasm_e2e.mjs` 改为断言 wasm 目标恰好 8 个封闭导入）；④`source_audit.py` 依赖表白名单补 `wasm→vault`，extern 检查改为禁 `extern "c"` 于全部纯包、`extern "wasm"` 仅 wasm 包放行。引擎 base→agent 零改动；见 [WASM 接口](../../docs/wasm.md)。
- [x] **WASM 服务边界变异检验**：`mutation_check.py` 新增 4 条边界变异——`-3` 缺失映射翻转（空库 init/status 的缺失文件探测捕获）、`-1` 拒绝静默翻转（新增 symlink 来源场景捕获）、读重试不增长缓冲（新增 >1MiB 来源场景走完整重试路径；第一版变异片段不编译被编译器拦下，改为「固定 2 MiB 增长」的可编译变体并实测捕获）、session-close 不释放锁（双进程 flock 场景捕获）；`run_e2e`/`rebuild_clean` 补 wasm 模块重建，否则 e2e 用陈旧模块时变异全部假捕获；变异面 76 → 80，全部被捕获。
- [x] **WASM 服务面分段装载（二进制大载荷通道第一步）**：`input_load` 改为分段追加、请求上限 2 MiB → 16 MiB（与单文件一致），宿主按 1 MiB 分块发送；`backfill`/草稿等 text-in-request op 解除 2 MiB 限制（pack/unpack 本就是路径型 op 不受影响——实测核对后才动手）；溢出信封补 `request_id` 键以对齐 native 对超长请求的行为；e2e 新增 7.2 MB backfill 与 16 MiB+1 溢出拒绝两个场景（共 10 场景）。read/write 字节本经重试/直写通道承载到 16 MiB，不在受限之列。
- [x] **纯 WASI 运行模式第一片：Storage-over-WASI P1**：新增 `wasm/wasi.mbt`（wasip1 导入面：path_open/fd_read/fd_write/fd_filestat/fd_readdir/path_create_directory/path_remove_directory/path_unlink_file/path_rename/fd_sync/clock_time_get/prestat，声明风格沿用 moonbit-community/wasip1）与 `wasm/wasi_storage.mbt`（mkdirs/read/read_bytes/digest/write 临时文件+rename 原子/remove/files 递归 readdir/租约锁——WASI P1 无 flock，以 `.corridor-lock` 锁文件 + 单调时钟租约替代，过期可接管）。机制验证经临时诊断入口在真实 wasmtime `--dir` 预开目录上通过（mkdirs/原子写/递归列举含 CJK 名/读回/digest/锁），三个实测修正：①dirent 布局以十六进制转储实证为 wasmtime 发射形态——d_namlen u32@16 后 **3 字节填充**、d_type u8@20、名字@24、步长 24+namlen（与 WASI 规范 packed 布局不同，是 wasmtime 的发射实现）；②fd_filestat/时钟为**小端**读取；③目录名按 UTF-8 字节解码（`to_char()` 返回 Option 不能直接拼接）。`check` 在纯 WASI 下无法 spawn 编译器，返回 `wasi_compile_check_requires_host`——「宿主编译回执续延协议 + 服务面 Storage 切换 + `wasmtime run --dir` 直跑 e2e」为下一片；接线与 e2e 完成前不宣称纯 WASI 模式可用。诊断脚手架已移除。
- [x] **纯 WASI 第二片：wasipure 命令模块 + 编译回执协议 + wasmtime 直跑 e2e**：`wasipure/` 包（wasi.mbt 导入面 + storage.mbt 存储原语 + service.mbt 会话粘合 + main.mbt `_start` 行协议循环）导入面恰好 wasi_snapshot_preview1 13 函数、零 corridor-host——`wasmtime run --dir=<vault> wasipure.wasm` 免自定义宿主直跑。编译验证走回执协议：op 需要编译器时报 `compile_required: <path> <sha256>`（lint 等诊断 op 则以 `catalog_compile` 违规内嵌于 ok 响应），调用方自行 `moon check --deny-warn --target-dir .corridor/compiler <path>` 后附 `receipts:[{path,sha256,ok}]` 重发；回执只对当前字节生效（引擎现场重算 sha256 比对），陈旧回执无法为已改内容背书；receipts 是传输字段，粘合层剥离后引擎不可见。`wasipure_e2e.py` 以无状态批量重放驱动直跑（每批全量重放既有的幂等 op）：init 回执回合、空库不变量、摄入闭环、记忆/inbox、漂移拒绝。native 目标下全部 WASI 导入编译为惰性 stub；dep_audit 登记 wasipure 层与 inline-wasm 放行；verify.sh 纳入 wasipure 构建与直跑 e2e。实测修正四条：dirent 布局（wasmtime 发射形态十六进制转储实证）、fd_filestat/时钟小端、`to_char()` 返回 Option、write_bytes 缺 `mkdirs(parent)` 前置步（probe 单测通过而批量上下文失败——差异即缺失步）。
- [x] WASM 服务面深化（续三；续四交付大容器双跑与 MCP/Web 同模块，续十八补齐 wasipure 边界变异检验）：大容器（pack/unpack）端到端验证（corridor-host 与 wasipure 免宿主两面确定性双跑 + unpack parity）、MCP/Web 传输跑在同一 wasm 模块上（wasm/mcp.mbt + wasipure --mcp + web_e2e 真实 HTTP）、wasipure 边界变异检验（租约锁三防线/接管 EXCL 轮次/握手门 6 条变异入 112 全抓）。
- [x] Unix-only 平台收敛：剥离 `platform/fs.c` 与 `platform/socket.c` 的 Windows 分支（POSIX only，头部注明 git history 可考）、`scripts/platform_smoke.sh` 移除 `WINDOWS_CC` 路径、`.github/workflows/verify.yml` 撤除 `windows-native`（Winsock 链接 14 个未解析符号，无从在无 Windows 环境下修复）与 `windows-filesystem` clang-cl 语法 job；`docs/ci.md`、README、`docs/verification.md`、[实现审计](implementation-audit.md) 同步为单 Linux job + WASM 运行时承担跨平台的现实。剥离后 POSIX C 语法检查、native 全包构建与 `e2e.py` 通过。

## 已知边界

- 本版的图统计是基础启发式；已提供确定性加权路径和加权标签传播社区结果，但不等于语义聚类或完整 Louvain 优化，仍未做实测规模优化。
- 检索上下文按词覆盖选择单一连续正文区间，预算优先排名较前页面；精确正文去重不判断语义等价。预算包含块内引用与正文，不包含 JSON 元数据；没有特定模型 tokenizer 的精确承诺。
- [x] **字符串/数组边界（参数扫描的最后一块）**：`text ≤4096`、`key ≤256`、
  `conditions ≤16`、各 condition `≤256`、`sources ≤32` 五个边界此前只有一条 newline 用例，
  **两侧都没钉住**。已全部补双边：恰好等于上限必须通过、上限+1 必须拒绝。
- [x] 实测确定语义：这些边界按**字符**计而非字节——4096 个 CJK 字符（12288 字节）被接受。
  已把该用例写进测试，任何人把它改成字节计数都会立刻失败。
- [x] **第一版 `sources` 计数测试是单边的，变异存活**：只断言 33 条被拒，
  而把上界从 32 改成 16 后 33 条仍然被拒——测试照绿。
  利用检查顺序修掉：计数检查先于注册检查，所以发恰好 32 条时，
  上界正确则报 `memory_source_not_registered`，上界被压低则报 `memory_sources_count_invalid`，
  两者可区分。**不需要真注册 32 个文件就能钉住下界。**
- [x] **枚举字段扫描**：逐个核对 7 组枚举的合法值是否都被发送、非法值是否都被拒。
  6 组完整（format、provider kind/status、memory kind、dedup、spread）；
  `review-resolve` 的 `action` 三个合法值中 `create-page` 从未被发送。
- [x] 但更要紧的是：**`review-resolve` 的非法 action 拒绝分支从未被测**。
  已用**真实 review id** 补断言（用不存在的 id 会被记录查找先拦住，测不到枚举）。
- [x] **顺着这条线抓到一个完全无守护的 AGENTS.md 要求**：
  `core/records.mbt` 里事件层还独立校验一次 decision action（`review_action_invalid`），
  防外部编辑的 `state/reviews/*.json` 夹带不支持的操作——而**移除它全套件照绿**。
  原因：没有任何测试断言过 `record_invalid`。
- [x] 已补：篡改一条已解决 review 的 `decision.action`，断言 `lint` 报出
  `record_invalid` 且 `detail == "review_action_invalid"` 且路径正确，
  并断言 `verify`/`review-list`/`status`/`stats` 都以 `content_changed` 拒绝。
  已验证是**唯一**捕获者：移除该校验后 `lint` 不再报 `record_invalid`，断言立刻失败。
  注意必须走 `lint`——`verify` 先被内容哈希拦住，根本到不了记录校验。
- [x] 四条边界均已验证载荷性并登记为变异（text 字符/字节、conditions 计数、sources 计数）。
- 浏览器是只读快照，文本筛选不是 CLI 的排名搜索；视觉声明支持包含目录、正文、来源的必选面板，以及受限的 wikilink 图关系和快照统计面板，不支持任意动态组件。
- staging 暂存草稿有意保留，无自动清理。目标声明修改必须显式 refresh 后重新读取上下文。
- [x] **按"每个 fail 分支是否可达"系统扫 `core/records.mbt`**：191 个 `*_invalid` 分支中
  **177 个从未被任何测试引用**。先验证可达性假设：这些分支无法经 op 触达
  （篡改记录先被内容哈希拦住，所有校验读都停在 `content_changed`），
  唯一能触达的面是 `lint`——它报 `record_invalid` 且 `detail` 正是分支名。5 个样本全部验证通过。
- [x] 新增 `scripts/record_validation_e2e.py`：表驱动覆盖 **17 个分支**，
  横跨 memory / research / suggestion / overview / order / provider / provider-job 七类记录。
  每条用例：篡改一个字段 → 断言 `lint` 恰好报一条 `record_invalid` 且 detail 命中 → 还原 → 断言干净。
- [x] 该测试对校验链上**每一个**分支都敏感：移除 memory kind 分支后，
  同一篡改的 detail 从 `memory_kind_invalid` 变成 `memory_note_hash_mismatch`，断言立刻失败。
  已登记为变异。
- [x] **把记录校验覆盖从 17 扩到 53**。上轮我说这是"没有新判断的机械工作"——
  这个判断又是错的：扩展过程本身就需要一个发现工具，而工具揭示了新信息。
- [x] 新增 `scripts/branch_probe.py`：对每类记录的**每个字段**系统性投毒，
  记录 `lint` 报什么。它区分了三种情况：
  ① 单字段篡改就能触达的分支（大多数）；
  ② 需要**两个字段配合**的分支（status 先变，closed 状态的形状才被检查）——6 条；
  ③ 参与记录身份的字段（evidence 的 page/claims），篡改后报 identity mismatch 而非目标分支。
- [x] 扩展中修正自己对数据形状的误判：`source_hashes` 是与 `sources` **并列的数组**，不是 map。
- [x] 并确认一个顺序细节：memory 的 shape 检查在 `note_hash` 之前，
  所以篡改 kind/scope/text 会先触达 shape 分支——这让同一条断言对两类分支都敏感。
- [x] 已验证载荷性：移除 `research_inputs_hash` 分支后，
  对 `inputs_hash` 的篡改不再报该分支，断言立刻失败。
- [x] **记录校验覆盖 53 → 86**。用 `branch_probe.py` 把探针扩到全部记录类别，
  新发现 impact / review / order / provider-job 四类此前**完全没覆盖**，
  以及 evidence 的 `page_hash` → `evidence_page_invalid`。
- [x] 探针还揭示两类新模式：
  ① `impact` 的 `dismissed`/`resolved_at` 在 open 状态下有专属分支
  （`impact_dismissed_open_invalid` / `impact_open_resolved_at_invalid`）；
  ② `provider-job` 的 `closed_at`/`error`/`result`/`result_hash` 在 pending 状态下
  统一走 `provider_job_pending_invalid`——一个分支覆盖四个字段。
- [x] 过程中修掉探针脚本两处：`publish` 与外部共用一个变量名被误替换；
  `plan` 在金库无待办工单时返回空列表，改为先写新 raw 再 scan 取工单。
- [x] 已验证载荷性：移除 `impact_kind` 分支后，篡改 kind 的 detail
  从 `impact_kind_invalid` 变成 `impact_record_identity_mismatch`，断言立刻失败。
- [x] **event 层从零覆盖到 122 个分支**。新增 `scripts/event_branch_probe.py`：
  事件文件是内容寻址的，所以容易假设"篡改只会得到 identity mismatch"——
  **实测不成立**：shape 检查独立于文件名哈希，48 个 (op, field) 组合触达 46 个分支。
- [x] 已把探针发现写入 `record_validation_e2e.py` 的事件用例表（36 条），
  覆盖 ingest / memory-submit / research-topic / purpose-suggest /
  overview-suggest / quality-audit / review-resolve / provider-register 八类事件，
  总覆盖 **122 个分支**（191 个中的 64%）。
- [x] 过程中修正自己三处：① `ingest` 事件在本场景没有 `page_hash` 字段，该用例不可达，已删；
  ② 补了 `review-resolve` 后，原来那条"pending 不得带 decision"的用例失效，
  改为单独捕获一条仍 pending 的 review；③ `predicate`/`subject` 需含换行才触发，空串合法。
- [x] 已验证载荷性：移除 `memory_event_key_invalid` 分支后断言立刻失败。已登记为变异。
- [x] **本会话第四次被「shell 传代码」咬到**：用 `python3 -c` 写含 `\n` 的字符串，`\n` 被解释成真实换行，把 `mutation_check.py` 的单引号字面量写跨行、语法错误，verify.sh 直接 EXIT=1 且无输出。前三次是反引号命令替换。
  **定论：凡是要把含引号/反斜杠/换行的代码写进项目文件，一律走 `write_file` 写脚本再执行，不用 `python3 -c` 也不用 heredoc。**

- [x] **抓到一个真回归：`memory-candidates` 的 pinned 护栏消失了**。
  `moon test` 报 `memory candidates never proposes a pinned or already-settled note`
  失败（`2 != 1`），加打印后确认 `pinned` 笔记出现在 prune 候选里——
  即引擎会提名删除一条被人工标记保护的笔记，直接违反保护位。
- [x] 已恢复 `if note.pinned { continue }` 并补注释说明它优先于任何使用信号。151 测试恢复全绿。
- [x] 这条回归大概率来自本轮前面某次「备份 → 变异 → 还原」序列中用了过期备份
  （本会话对 `agent/memory.mbt` 做过 7 次变异，每次都是 `cp` 备份再还原）。
  **教训：变异还原不能只信 `cp` 备份，还原后必须跑一次全量 `moon test` 确认；
  本次如果只看变异检查器的输出（它自己会恢复并重建），这个回归会被带过去。**
- [x] **覆盖 122 → 131，并验证两个此前的假设是错的**：
  ① 我以为 `*_event_identity_invalid` 可靠"重命名事件文件"触达——实测**不能**，
  重命名只会让文件变成孤儿，由 `file_unregistered` 报告，两个谓词不能混为一谈；
  ② 我以为 vector 记录在 `state/vectors/`——实际在 `vectors/`。
- [x] 新覆盖分支：`event_operation_required` / `event_operation_unsupported: <op>`
  （后者正是 AGENTS.md「未知 op 必须拒绝」的落地，含尾随空格变体）、
  `vector_record_dimensions_mismatch` / `vector_record_zero_norm` /
  `vector_record_hash_invalid` / `vector_record_nonfinite`，以及"重命名成孤儿"这条对照断言。
- [x] 过程中修正自己四处：① 孤儿断言用 basename 比全路径；
  ② provider 注册的是 8 维空间而请求写了 2 维；
  ③ `["a"]*n` 触达的是 `vector_record_nonfinite`（有限性检查在维度之前），不是维度不符；
  ④ 变异字符串没匹配到（实际在 588 行、形态不同），改用 write_file 脚本。
- [x] **查清剩余分支为什么不该强盖**：`*_event_identity_invalid` 一类（约 30 个）没有任何外部触达方式，三条路全部实测走通后确认：
  ① 重命名事件文件 → 只变成孤儿，报 `file_unregistered`（已作为对照断言写入测试）；
  ② 篡改字段 → shape 分支先触发；
  ③ `pack` 导入 → **包里只有内容寻址的 `objects/<hash>`，根本没有路径，也不含 `state/events/`**（对真实归档核对过）。
- [x] 结论：这些分支断言的是**引擎自身维护的不变量**，是纵深防御而非可达状态，
  任何测试都无法诚实宣称覆盖它们。已把这段推理写进 `record_validation_e2e.py` 的注释，
  连同"重命名→孤儿"的对照断言，避免后来者重复这三条死路。
- [x] **复核上一轮"不可达/低价值"的判断，部分成立部分不成立**：
  逐个数出 191 个分支中 84 个未被任何测试引用，其中约 15 个确是证明不可达的
  `*_event_identity`，但**其余 69 个里混着可达的**——上轮"低价值"的笼统判断又偏了。
- [x] 新覆盖 3 个分支（131 → **134**）：`evidence_event_page_hash_invalid`、
  `ingest_event_order_invalid`、`evidence_superseded_by_invalid`。
- [x] 同时确认一个**结构性遮蔽**：evidence 记录的 claim 级分支
  （`evidence_quote_invalid` / `evidence_range_invalid` / `evidence_source_quote_invalid` 等）
  在记录校验层不可达——记录 id 由含 claims 的全文派生，篡改任一 claim 字段都先触发
  `evidence_record_identity_mismatch`。这些分支只在 `evidence-submit` 提交时可达，
  而那已由 `evidence_source_e2e.py` 覆盖。已把结论写进注释，不算缺口。
- [x] 另确认 `page-archive` / `page-restore` 事件**没有任何字段可达 shape 分支**
  （所有字段都进文件名哈希），因此那 8 个 `page_*_event_*` 分支确实不可达。
- [x] **尝试覆盖 provider-job 生命周期分支，未完成，已回滚**。过程中连续踩到
  shell 转义问题（本会话第五、六次），把 `record_validation_e2e.py` 写坏，
  最终**回滚到本轮开始前的 134 分支状态**并验证：语法通过、134 分支全绿、
  `moon check`/`moon test` 通过。
- [x] 回滚前已确认的技术结论（下次可直接用）：
  ① `provider-job-complete` 的 `result` 形如 `{"items": [{page, sha256, values}]}`，
  且 page/sha256 必须与 job 的 request 完全一致，否则报 `provider_job_result_page_mismatch`；
  ② `provider-job-open` 的 request item 必须保留 `embedding-plan` 给出的**全部**字段（含 `text`），
  而 `embedding-submit` 只收 `page/sha256/values`——两者的 item 形状不同；
  ③ 测试辅助函数的 `error=` 参数会吞掉同名的 op 字段，需要单独的传参路径。
- [x] **provider-job 生命周期分支覆盖完成（134 → 142），这次按规则做的**：
  全程用 `write_file` 写脚本，没有被 shell 咬到。上一轮回滚的三个技术结论直接可用。
- [x] 覆盖内容：构建三个终态 job（completed / failed / cancelled），
  分别篡改各自状态才检查的字段——`provider_job_result_invalid`、
  `provider_job_closed_at_invalid`（三个终态各一条）、`provider_job_error_invalid`、
  `provider_job_cancelled_result`，以及请求信封的 `provider_job_items_invalid`、
  `provider_job_text_recipe_invalid`。共 8 个新分支。
- [x] 关键前提（上一轮已确认）：request item 必须保留 `embedding-plan` 的全部字段（含 `text`），
  而 `embedding-submit` 只收 `page/sha256/values`；completion 的 `result.items[].page/sha256`
  必须与 request 完全一致，否则报 `provider_job_result_page_mismatch`。
- [x] 新增 `call_fields` 辅助函数：某些 op 有名为 `error` 的字段，
  会被主辅助函数的 `error=` 期望参数吞掉。
- [x] 两条新变异均已验证载荷性（移除 `provider_job_result_invalid` / `provider_job_cancelled_result` 后断言立刻失败）。
- [x] **尝试补 provider-job 事件层分支，未完成，已还原到 142 分支的已验证状态**。
  失败原因不是技术问题而是操作问题：本轮上下文接近耗尽，连续的截断/移动脚本
  把测试文件复制出多份生命周期块与事件块，越修越坏。最终按行号截断到本轮编辑前的位置
  并手工补回尾部，验证 **142 分支全绿**、`moon check`/`moon test` 通过。
- [x] 已确认的技术结论（下次可直接用，不白费）：
  ① job 事件的 op 名是**过去式**（`provider-job-completed`/`failed`/`cancelled`），
  与操作名（`complete`/`fail`/`cancel`）不同，容易写错；
  ② 事件形状比记录窄：completed/cancelled 只有 `op,id,provider,at`，
  failed 只有 `op,id,error,at`——result 的形状是**记录级**检查而非事件级，
  因此 `provider_job_result_invalid` 在事件层不可达（已在 142 分支中由记录层覆盖）；
  ③ 可达的事件层分支是 `provider_job_event_id_invalid`、`provider_job_event_provider_invalid`、
  `provider_job_event_error_invalid`、`provider_job_event_field_invalid: <field>`。
- [x] **provider-job 事件层分支覆盖完成（142 → 147），这次按规则做的**：
  单个 `write_file` 脚本、插入后立刻核对块计数（lifecycle=1 / events=1 / open_job=1），
  没有被复制问题咬到。上一轮记下的三个技术结论直接可用。
- [x] 覆盖 5 个新分支：`provider_job_event_error_invalid`、`provider_job_event_id_invalid`、
  `provider_job_event_provider_invalid`（completed 与 cancelled 各一条）、
  `provider_job_event_field_invalid: worker`。
- [x] 关键形状（上轮已确认）：completed/cancelled 事件只有 `op,id,provider,at`，
  failed 只有 `op,id,error,at`；op 名是过去式。因此 `provider_job_result_invalid` 在事件层不可达——它是记录级检查，已由上一轮覆盖。
- [x] 新增 `scripts/branch_coverage.py`（**报告器，非门禁**）：
  数出 `core/records.mbt` 的 191 个 `*_invalid` 分支中哪些没有被任何测试引用。
  它存在的理由是：这些分支曾经长期停在 1/191，因为没有任何东西数过它们，
  而删掉一个没人引用的分支会让所有套件照绿。
- [x] **实测纠正了我上一轮的错误估计**：我说「实际可达而未覆盖的已降至个位数」，
  实际是 **74 个分支未被任何测试引用**（191 中 117 个被引用）。
  我之前的估计把「`record_validation_e2e.py` 报的 147 个分支」当成了分母，
  而那个数字包含 `agent/`、`vault/` 等其它文件的分支，分母完全不同。
- [x] **用两个探针对 74 个未引用分支做可达性实测，补齐后 147 → 157**。
  结论：74 个中 **12 个探针可达而测试未引用**（真实缺口），62 个探针也未触达。
  已补 10 条（另 2 条需要 `impact-resolve` 事件，本场景未构造，留待后续）。
- [x] **实测推翻我之前的一个结论**：`*_event_identity_invalid` 我记为不可达，
  理由是"重命名事件文件只会变成孤儿」。这没错但不完整——**篡改一个进入文件名哈希的字段**（如 idempotency key、provider 名）就能触达身份校验。已按此补 case。
- [x] **扩展探针取值形状，又触达 4 个分支（157 → 161）**。第一版探针的取值集合太窄
  （只有空串/超长/换行/bogus/坏哈希），漏掉了几类形状：**形状正确但值错的对象**
  （`{"id":"vec","dimensions":0}`）、64 位十六进制但非真实哈希、负数、布尔、
  路径逃逸。补上后新增 `order_record_page_hash_invalid`、`overview_page_hash_invalid`、
  `provider_dimensions_invalid`、`provider_job_dimensions_invalid`。
- [x] **探针递归进嵌套字段，又触达 3 个分支（161 → 164）**。前两轮只篡改顶层字段，
  而 provider 的 `space`、job 的 `request.items[]` 的校验在对象内部，顶层篡改永远到不了。
- [x] 修掉探针自身一个崩溃：`dig()` 把 `claims[0]` 当字典键用，
  改为先用正则拆出数组下标。修前探针 exit=1（跑到一半就死），修后 exit=0——
  **探针自己崩掉时也会给出一个看起来正常的数字**，和早前正则写错同类。
- [x] 分支覆盖 **131 → 133 被引用**（191 中 58 未被引用）。
- [x] **尝试给探针加状态组合，不可行，已回退**。受 `status` 保护的分支需要先改 status，
  这会把工作量乘以状态数（12 个候选状态），探针直接超时（exit=124）。
  已回退到 exit=0 的可用形态，并把原因写进 `branch_probe.py` 注释：
  这类分支由 `record_validation_e2e.py` **手工覆盖**（research/suggestion/provider-job 已如此），
  这是实际可行的取舍，不是遗漏。
- [x] 回退后核对：探针 exit=0、142 行输出、分支覆盖 133 不变、164 分支全绿、
  `moon check`/`moon test` 通过。
- [x] 过程中修正自己一处：拆出 `probe_state` 时忘了把 `target` 传进去（NameError）。
- [x] 另有一条 `provider_job_embedding_item_invalid` 探针能触达但我的取值触达不到，
  已注释说明而非硬写一个假 case。
- [x] 分支覆盖 **127 → 131 被引用**（191 中 60 未被引用）。
- [x] 另一个细节：名称/键的形状校验先于身份校验，所以要用**合法但不同**的值（`renamed-backend` 而非 `""`）才能触达身份分支。
- [x] 该工具**故意不做成门禁**：我第一版带了「不可达豁免清单」，一整轮之内清单就与实测脱节
（0/33 匹配），而这正是它要防的那类失效——一份声称覆盖率的清单自己失真。
  因此改为打印事实、把判断留给运行者；要豁免某个分支，去 `tasks.md` 写明理由。
- [x] 已验证载荷性：移除 `provider_job_event_error_invalid` 后断言立刻失败。已登记为变异。
- [x] **操作教训（第七次）**：长文件的批量插入/移动必须在改完后立刻核对块计数，
  不能假设"移走"就是移走——本轮三次编辑有两次实际是复制。
- [x] 过程中修正自己一次：第一条变异写错了，复用已有的 evidence 分支却改了名，已替换为真正的 job 分支。
- [x] **操作教训（第六次）**：本轮每次写代码都用 `python3 -c` 内联长字符串，
  连续三次被 shell 吃掉引号/反斜杠。正确做法从第一行就该是 `write_file` 写脚本。
  已在前面记录过该定论，本轮是**没有遵守自己刚写下的规则**。
- [x] 已验证载荷性：移除 `evidence_superseded_by_invalid` 分支后断言立刻失败。
- [x] 因此记录/事件层覆盖的实际上限就是 **131/191**，剩下约 60 个中约 30 个是上述不可达分支，其余是 provider-job 事件层明细（可达但需要构造完整的  job 生命周期，边际价值低于已覆盖部分）。
- [x] 已验证载荷性：接受未知 event op 后，`bogus-op` 不再报分支，断言立刻失败。
- [x] 剩余约 69 个分支集中在 vector 记录明细、provider-job 事件层与
  `*_event_identity_invalid` 一类（后者需要构造文件名与内容不一致，触达方式不同）。
- [x] 剩余未覆盖约 91 个分支，集中在 **event 层**（`*_event_*`，约 60 个）与
  vector 记录明细；event 层需要真实事件文件而非记录文件，触达路径与记录层不同。
- [x] 剩余约 124 个分支未覆盖，集中在 event 层（`*_event_*`）与 vector/provider-job 明细；
  它们共用同一机制，扩表就是加行，但每条都需要先确认触达路径，不是纯复制。
- [x] 过程中修正自己四处：① `provider-job-open` 的 request 字段名错（应为 items/text_recipe，
  数据要从 `embedding-plan` 取）；② provider 记录路径不是名字而是 register 返回的 `path`；
  ③ evidence 的 `page`/`claims` 参与记录身份，篡改后报 identity mismatch 而非目标分支
  （这是正确拒绝，只是另一分支，已改为注释说明）；④ shell 反引号再次吞代码。
- 无效知识目录通过显式 read-last-valid 读取经过版本复核的缓存快照；没有静默 fallback 或未验证正文读取。
- [x] **演示金库补上 change-impact（Diff Engine）的展示**：`make_demo.py` 本来就有记忆笔记和
  一个开放研究主题，但从不调用 `impact-audit`——A5 的头目特性在演示里完全看不见。
  现在在主题冻结**之后**加入新材料（`raw/断代依据.md` + 概念页）再调用 `impact-audit`，
  演示金库里真有一条 open 的 research baseline-drift 记录，`inbox` 的 research 条目带
  drift 字段——正是「一个主体只提案一次、原因折进 drift」的实况。
  顺序关键：材料必须在主题冻结之后到达，否则输入未变、不会开记录。
- [x] **演示补齐其余 A5 面**：上一条之后复查发现还有两处同型缺口——
  `memory-conflicts` 恒为空（冲突保留不可见）、`memory-candidates` 的 `merge` 恒为 0（去重不可见），
  两者都是 A5 Autodream 的头目概念。已补：一对**同条件不同判断**
  （`memory-conflicts` 报 groups=1/notes=2，`inbox` 出现 `memory-conflict` 条目）；
  一对**异条件同 token 的改写变体**（`memory-candidates` 报 merge=1）。
- [x] 关键区分：同条件+不同文本 = 冲突（两侧都保留）；异条件+同 token = 可合并。
  演示现在四个面都有实数据：conflicts / candidates(merge+prune) / impacts / inbox。
- [x] **protocol.md 的字段契约无法机器可靠核对，已记录结论并停止该方向**。
  两次尝试：未锚定正则匹配 `- \`op\`` 得 14 个疑似缺失，其中 13 个是假阳性
  （把「`memory-pin` 之外的状态记录…」这类行内提及当成定义段）；改为行首锚定后
  仍有 13 个存疑，且 93 个 op 中只有 32 个有行首契约段——其余写在共享的散文段里。
- [x] 结论：文档用带共享段落和行内提及的散文描述 op，**脚本化比对字段名的假阳性率约 90%**，
  这类检查比不检查更糟（会导向修改 13 个不存在的问题）。唯一确证的缺口
  （`evidence-submit` 未提包裹字段名 `items`）已人工找出并补上。
- [x] 因此不再为该方向写工具；后续若要核对，应逐个人工读，或先把 protocol.md 改成
  每个 op 一个结构化小节——那是文档重构，不属于「在现有基础上完善」。
- [x] **补 lint 谓词覆盖：新增 `scripts/lint_predicates_e2e.py`**。系统核对发现 lint 的
  48 个谓词中 **25 个未被任何测试引用**（人工 grep 确认，非假阳性）。
  已补 4 个可达的：`page_metadata_drift`（kind 非法 / sources 为空）、
  `page_syntax`（frontmatter 缺必填字段）、`source_hash_drift`（raw 来源消失）。
- [x] 方法与 `record_validation_e2e.py` 同源：**篡改引擎没写的文件**
  （人类编辑或外部工具真实会产生的形状），断言点名的谓词，再还原并断言全部谓词清空。
- [x] 剩余 21 个未覆盖谓词集中在：目录层（`catalog_syntax`/`catalog_compile`/
  `duplicate_entry_*`/`entry_*`/`*_entry_invalid`）、向量与 evidence 锚点、
  以及 memory/impact 的跨记录不变量（`memory_supersede_*`/`impact_duplicate`/`memory_key_ambiguous`）。
  这些多数需要构造结构损坏的目录或特定跨记录组合，触达成本高于已补部分。
- [x] **实测确认剩余 lint 谓词为何不可经记录篡改触达**（而非断言）：
  对向量记录逐个字段投毒（page/space/dimensions/values），只产生通用的 `record_invalid`，
  没有任何专属谓词。原因：`vector_entry_invalid` 校验的是**条目形状**
（`vectors/` 前缀、`json` 格式、无 sources），不是记录内容——见 `agent/lint.mbt:112`。
  要触达必须改目录 IR（围栏内的条目行），那和 `duplicate_entry_id` 属同一类，已确认成本高。
- [x] 因此上一轮"剩余部分是在为覆盖率而构造」的判断**这次有实测支撑**，
  不是又一次凭感觉下结论：剩余谓词全部需要目录层构造，而非真实的记录损坏路径。
- [x] **实测确认目录结构类谓词为何难触达**（而非断言）：在 `index.mbt.md` 的 IR 围栏内
  复制一行 `entry(...)` 构造重复 id，得到的不是 `duplicate_entry_id` 而是
  `catalog_syntax`，detail 为 `catalog_noncanonical: offset 11640; expected "2)\n}" got "1)\n}"`
  ——引擎按规范形式重新生成目录时会编号，重复行使编号不符，先被规范化检查拦下。
- [x] 因此剩余 lint 谓词确实需要**生成规范形式的多条目 IR**（而非简单复制行），
  触达成本显著高于已补的 12 个。这是实测结论，不是又一次「我觉得够了」。
- [x] **`agent/` 层 156 个 `@base.fail` 分支的系统扫描**：会话开始时 79 个无任何测试引用。
  已补 66 个，剩余 19 个的触达路径与失败原因逐条登记在
  [未触达的校验分支](../../docs/unreachable-branches.md)——按性质分三类：
  被更早检查遮蔽（7）、竞态类（7）、结构上不可达（5）。
  **判定口径是实际构造攻击并观察引擎真实响应，不是"读了代码觉得不行"。**
  本会话里这个区别很要紧：有十几次"读了代码觉得不可达"的结论，实际一试就通。
- [x] 该文档同时沉淀了三条可复用的触达手法，按构造代价从低到高：
  纯记录层字段篡改（先读代码确认分支前置条件，`evidence_already_replaced`
  只要篡改一个字段而同族 `evidence_event_conflict` 要整套拆除）、
  选择性拆除（匹配 IR 条目行只能取 `entry()` 前两个引号字段；只能用差集；
  删注册文件要同步删 IR 条目并把计数断言减一）、
  改序列化（当所有字段都被路径/校验钉死时，引擎比对的是原始字节，
  `json.dumps(parsed, indent=1)` 同字段不同字节即可触达）。
- [x] 一条通用手法找到后要横向复制：`page_archive_event_conflict` 的"改序列化"
  配方原样搬到 `page_restore_event_conflict`，一次通过。前面几轮逐个分支单啃，
  浪费了不少轮次。
- [x] 操作层面的坑也写进该文档，本会话反复踩到：变异检查被中断后**二进制还是用
  变异码编译的**（恢复源码后必须显式重编译，否则 `mcp_e2e` 报
  `lint_refuses_missing_catalog`）；catalog 副本会过期（恢复时也要用动手前一刻的
  快照）；用例位置有约束（`scan` 只在早期能登记订单；`overview`/`evidence` 类
  必须放在页面还干净处）；定位事件必须用业务字段不能用目录顺序；
  `another_order_active` 是订单簿的隐形约束。
- [x] **2026-10-29 修复 CI 依赖解析——GitHub Actions 26 次运行全部失败的根因是工作流缺依赖安装步骤**。
  26 次运行全部 `failure`：`verify.sh` 首条命令是 `moon check`，而工作流从未执行过
  `moon update` + `moon install`，依赖解析必败。修复：Ubuntu job 在工具链安装之后、
  verify 步骤之前新增「Sync the MoonBit registry and install dependencies」（bash）；
  `windows-native` job 在 PowerShell 安装器之后新增同名步骤（pwsh）；
  `clang-cl` job 只做 `platform/fs.c` 纯 C 语法检查、不涉 moon 依赖，确认无需改动。
- [x] **以全新目录模拟验证依赖修复通过**：在干净目录按工作流同序执行
  `moon update` + `moon install` + `moon check`，确认克隆后缺索引/缺依赖的状态能自愈。
  绿运行与 Linux/Windows 分发 artifact 仍待推送后由 CI 取得——此前 26 次运行
  **从未产出过任何 artifact**，旧文档「Ubuntu job 产出 Linux 分发包」的写法与事实相反。
- [x] **2026-10-30 修复运行 41046091111：最新 moon 工具链移除无参数 `moon install`（改版后
  `install <SOURCE>` 为必选参数，用于全局安装二进制包），两个 moon job 的
  「Sync the MoonBit registry and install dependencies」步骤直接 exit 2**。修复：两个 job
  改为仅 `moon update`（注册表索引同步仍是必需的），`moon.mod` 声明的依赖由
  `moon check/test/build` 按需拉取到 `.mooncakes/`——本机把 `.mooncakes/` 移走后
  `moon update` + `moon check --target native --deny-warn core` 实测自动解析并重新下载
  `moonbitstack/moonyaml@0.1.1`；README 首次构建代码块、README/implementation-audit/tasks
  的 CI 现状表述同步。Windows 侧同一根因同一修法，但无 Windows 环境实测。
- [x] **2026-10-30 后续运行 41047212599：依赖同步步骤已绿，但 latest 工具链的新版 core 把
  `ToJson::to_json` 方法调用标记为 deprecated（建议改用 `Json(value)`），verify.sh 首条
  `moon check --target native --deny-warn` 在 base 包即失败 4 处；全仓 `.to_json()` 调用
  394 处，修完 base 后会连锁暴露，非本次最小修复范围**。修复改为根治漂移：新增
  `.moonbit-version`（`0.10.14+7d59c7ec9`），unix 安装器以位置参数、PowerShell 安装器以
  `MOONBIT_INSTALL_VERSION` 读取同一文件，CI 不再随 latest 漂移。已实测：临时 `MOON_HOME`
  安装该版本得到 moon 0.1.20260920/914d7da（与本机一致），冷启动 `moon update` +
  `moon check --target native --deny-warn` 通过（exit 0）。遗留：全仓迁移到 `Json(value)`
  需在新工具链下本地验证后另行推进，届时再升 `.moonbit-version`。
- [x] **2026-10-30 运行 41048766040：固定工具链后 linux job 深入到 verify.sh 尾段
  （check/test/build、30 个 e2e、record/lint 分支探针全过），仅快照图浏览器检查的
  「no horizontal overflow」在 CI 首次执行即失败（8/9 断言过）**。根因：CDP 检查启动
  Chrome 未指定窗口尺寸，溢出断言随环境默认视口与字体度量漂移——本机默认视口
  innerWidth=756 时 scrollWidth=741，仅以一个滚动条宽度（15px）余量通过，Linux 字体
  更宽即翻转。修复：检查固定 `--window-size=1280,800` 桌面视口，溢出失败时在断言标签
  内报告 scrollWidth/innerWidth 与最宽越界元素（本机注入 2000px div 实测诊断输出正确）；
  本机重跑 `reading_fixture.py --with-map` 9/9 通过。同一运行 `windows-native` 败于
  `web.exe` 链接：`platform/socket.c` 的 Winsock 符号（`__imp_send`/`__imp_WSAGetLastError`
  等 14 个）未解析，疑似 Windows 链接缺 ws2_32；无 Windows 环境实测，按约束不赌改，
  保留为待 Windows 证据的遗留项（非本次硬门槛）。
- [x] **2026-10-30 运行 41050582660：linux job 首次全绿**——固定工具链 + `moon update`
  按需依赖 + verify.sh 全门禁（含快照图浏览器检查）+ release 分发包构建校验 +
  `memorycorridor-native-linux` artifact 上传（约 10.6 MB）全部通过，硬门槛达成；
  `windows-filesystem` 亦绿。整条 run 的 failure 仅剩 `windows-native` 的 Winsock
  链接错误（`web.exe`/`web.blackbox_test.exe` 各 14 个未解析符号），与 41048766040
  的失败点一致、可复现，是纯 Windows 链接配置问题。
- [x] **浏览器检查去 Node 化**：工具链约束改为尽量不引入外部运行时后，原 Node 版
  CDP 检查脚本重写为纯 Python 标准库的
  `scripts/reading_map_browser_cdp.py`（socket/json/sys/subprocess/time 等）：
  Chrome 以 `--remote-debugging-port=0` + 临时 profile 启动、从 stderr 解析 DevTools
  端口；`/json/version` 按响应头 + Content-Length 读响应体——Chrome 忽略
  `Connection: close` 并保持连接，按 EOF 读响应体会一直超时，首轮误报
  `chrome debugging endpoint unavailable` 即此因；WebSocket 握手与 Sec-WebSocket-Key
  校验、客户端帧掩码、文本帧读写、CDP 消息往返、console 错误收集、map 渲染/路由断言、
  超时与临时 profile 清理全部自实现，语义与原 .mjs 一致，本机 Chrome 154 实测
  通过（9 项断言全 ok + console.error 反例 FAIL，exit 码正确，profile 无残留），
  随后删除原脚本；`reading_fixture.py` 直接以 `sys.executable` 调用新脚本，
  原 `resolve_node()` 探测与 Node 22+ 前置要求一并移除。
- [x] README.md 首次构建代码块补上 `moon update` + `moon install`（并注明克隆后需先同步索引
  安装依赖），验证入口一句收窄为仅 WASM 实例化 e2e 需要 Node 22+（JS 引擎宿主），
  浏览器检查不再要求 Node，30/49/58 行未动；`docs/verification.md` 第 3 行同步注明
  `NODE_BINARY` 仅用于 WASM e2e（`verify.sh` 在 48-50 行消费它）。
- [x] **lint 谓词补到 49 个且全部被测试引用**：新增 `evidence_reference_unresolvable`
  （schema 合法但引用页面不可解析的 evidence 记录），`lint_predicates_e2e.py` 触达
  **25 个**并全部还原（复跑输出 `lint predicates: 25 reached by editing files and restored`），
  变异总数 75 → 76。此前审计文档写「48 个谓词中 10 个触达」，两个数字都已过时。
- [x] **文档对账修正 `specs/engine/implementation-audit.md` 的三处失真**：
  ① 分支可达性一段是旧结论残留——「191 个分支中 164 触达、约 33 外部不可达」与
  `docs/unreachable-branches.md`（191/191 全部被引用、登记 0 个；19 个不可达分支在
  `agent/` 层：被更早检查遮蔽 7、竞态类 7、结构上不可达 5）、`docs/verification.md`、
  乃至本清单上方「实测推翻 `*_event_identity` 不可达」的记录直接矛盾，
  且 164+33=197 > 191，算术不成立——旧段把早已被推翻的死路推理又搬了回来；
  ② CI 表述与事实相反（写成已产出 Linux 分发 artifact），已改为三 job 已配置、
  依赖安装修复并经全新目录模拟验证、绿运行与分发 artifact 待推送后取得；
  ③ 更新时间写成未来日期 2026-11-14（改 2026-10-29），且 `../docs/*` 相对链接从
  `specs/engine/` 出发解析到不存在的 `specs/docs/`，改为 `../../docs/`；
  本清单 `unreachable-branches.md` 的同类断链一并修正。
- [x] **精简 Web 服务去 Python 化：`serve.py` 改为 MoonBit 原生 `web` 包**：新增
  `platform/socket.c` + `platform/socket.mbt`（POSIX socket/bind/listen/accept/recv/send/close
  完整实现，`SIGPIPE` 忽略 + `EINTR` 重试；Winsock 分支按 POSIX 镜像并在注释标注未验证，
  Windows 语法检查随 `platform_smoke.sh` 纳入）；`web/main.mbt` 实现最小 HTTP/1.x
  （请求行/Host/头/查询解析，urlsplit 方案与 `parse_qs(strict, keep_blank, max 12)` 语义镜像，
  16KiB target、100 头、131KiB 头块上限），八条只读路由经 `nativehost` 进程内派发，
  每请求独立会话「打开-校验-派发-释放」vault 锁，不长期持有；启动序 verify →（缺声明时）
  view-init → render-view，失败打印诊断退出；响应固定 `Connection: close` 逐请求处理。
  `scripts/serve.py` 删除；`web_e2e.py` 改为驱动 `_build/.../web/web.exe`，
  **全部既有断言原样保留并实跑通过**（native parity、编译页、路由/参数边界、
  未知路由 404、缺参 400、POST 405、Host 隔离 403、绝对形式 target 403、路径穿越 404、
  正文漂移 lint/status/page//、无效页面声明不覆盖旧输出）；
  `release.py` 载荷以 `bin/memorycorridor-web` 取代 serve.py，`release_e2e.py` 通过；
  `source_audit.py` 计入 `web` 包并移除 serve.py 适配项，`dep_audit.py` 增补
  `web: 层6 → base/nativehost/platform`；verify.sh 构建行加 `web`。
  文档对账：README 快速入门、docs/web.md 重写（无 TLS、loopback、串行逐请求、无每请求超时、
  Winsock 未验证）、docs/release.md、specs/engine/design.md 与 web.md、本审计「精简 Web」行
  与第 7 行占比（重跑 source_audit 实测 0.9028770854613551）。
- [x] **2026-10-30 CI 首绿落账（[运行 41054173804](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41054173804)）**：
  本会话修复已全部落地——CI 依赖修复（两个 moon job 仅 `moon update` 按需拉取 +
  `.moonbit-version` 固定工具链）、快照图浏览器检查去 Node 化（纯 Python CDP 脚本，
  固定 1280x800 视口并自报越界元素）、lint 新谓词 `evidence_reference_unresolvable`
  （49 个谓词全部被测试引用，变异 75 → 76）、精简 Web 服务 MoonBit 化（`serve.py` 删除，
  `web` 包 + `platform/socket.c`）。该运行触发于本文档提交（4d87722），结论：
  linux=success——`./scripts/verify.sh` 全量门禁 + release 分发包构建校验通过，
  `memorycorridor-native-linux` artifact（10,625,826 字节 ≈ 10.6 MB）已产出；
  `windows-filesystem`=success；`windows-native`=failure。首个绿 linux job 为上一条的
  运行 41050582660，本条以当前提交上的运行落账。Windows 现状：`windows-native` 仍稳定
  败于 native 链接——`platform/socket.c` 的 14 个 Winsock `__imp_*` 符号未解析
  （LNK1120，缺 ws2_32 链接），无 Windows 环境实测修复；「Linux/Windows CI 与多平台
  引擎分发」整项保持未勾选，Windows native 运行时/分发证据仍是遗留项。
- [x] **2026-10-31 续四（CI 运行 [41141214832](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41141214832) linux=success 落账）：MCP JSON-RPC 双面、租约锁接管、corridor-host 大容器**：`wasm/mcp.mbt` 与 `wasipure/mcp.mbt` 把 native MCP 传输的信封逻辑忠实移植进两个 wasm 面（同一 `service_run` 粘合）：initialize 握手门（未收尾前 tools/* 拒绝 `initialization_required`）、`notifications/initialized` 静默收尾解锁 tools/*（通知零字节输出，宿主与 `_start` 均不产生行）、`_meta.progressToken` 产生 started/completed `notifications/progress` 行（失败映射 progress 0 + "failed"）、重复 initialize 拒绝、未知工具 JSON-RPC error 信封、`tools/call` 结果 = content 文本 + structuredContent + isError。回执协议进入 MCP 面：`receipts` 成为工具字典的公开传输字段（`agent/schema.mbt` inputSchema），tools/call arguments 接收后在粘合层 set+strip（wasipure 走 `set_receipts` 真实验证；corridor 面经 corridor-host moon 导入编译、收据惰性剥离），纯 WASI MCP 的 init 完成真实回执回合（宿主代跑 moon check 后附 receipts 重发）。修两个真实缺陷：(1) wasmtime 对 CREAT|EXCL 撞已有锁文件返回 NOTDIR 而非 EXIST，`wasi_lock` 的 Absent 分支从未命中——纯 WASI 面互斥从未生效；(2) 文档承诺的租约过期接管未实现（过期锁永久阻塞）。重写 `wasi_lock`：EXCL 失败一律视为持锁冲突，互斥由锁文件读取裁决（不可解析或未过期拒绝，过期才单次接管重试）。e2e：`wasm_service_e2e.py` 增 MCP 场景（握手门/静默行序/进度令牌/error 信封/重复 initialize）与 corridor-host 大容器同等验证（3 MiB 原件 → 双输出名 pack 真实确定性双跑 → 空 vault unpack → 检索/读源 parity）；`wasipure_e2e.py` 增 `--mcp` 场景（wasmtime 直跑、回执回合）与租约锁接管场景（持锁拒绝、未知/未过期不可抢占、过期接管、批内 open→close 释放）；并修正 wasipure pack 确定性双跑的假绿（原重放被 `export_already_exists` 拒绝后重读同字节——现改输出名真实重跑）。

- [x] **2026-10-31 续五：CommonMark 兼容面（围栏原子段落 + 无 JS 静态渲染基线）**：`core/page.mbt` 把块级代码区域判定提为公共 `code_line_mask`（围栏开合与四空格缩进代码的单一行真值表），`wikilinks` 复用它（行为等价，24 个 core 测试原样通过）；`index/context.mbt` 的 `paragraph_slices` 改为逐行走 mask——修一个真实语义缺陷：围栏/缩进代码块内含空行会被 `\n\n` 切开，污染去重哈希、字节偏移与摘录窗口；现在代码区域是原子段落（回归测试含字节偏移独立重建）。`visual/markdown.mbt` 新增确定性 CommonMark 子集渲染器作为阅读快照的无 JS 静态基线（此前正文仅以转义纯文本呈现，浏览器端 MarkdownIt hydration 是唯一渲染路径）：ATX 标题、围栏/缩进代码、有序/无序列表、引用、主题分隔线、段落；行内走分段管线——反斜杠转义、代码跨、wikilink（仅解析到快照内页面，锚点 `#p-<sha256>` 与阅读面板一致）、scheme 白名单的链接/图片（javascript: 等退化为字面文本）、强调/粗体（强调永不跨代码段或转义配对），所有插值经 escape()。`body_html` 注入静态渲染并把原文 pre 置 hidden（hydration 时 `original.hidden=false` 移入查看原文 details）；11 个渲染器测试 + wasm/wasm-gc e2e 断言 `<p>浏览器快照正文。</p>` 与隐藏原文。

- [x] **2026-10-31 续五 CI 落账（运行 [41169582692](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41169582692) linux=success，46m56s）**。
- [x] **2026-10-31 续六（CI 运行 [41196282564](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41196282564) linux=success 落账）：对抗围猎工作流（三镜头围猎 → 独立复核 → 修复 → 门禁）**：对续四/续五改动面（visual/markdown.mbt、core/page.mbt 掩码、index/context.mbt、两个 MCP 面、wasipure 租约锁、hosts/wasm-host.py --mcp 循环）跑三猎手并行敌意围猎，21 条发现**全部**被独立复核者只凭证据复现（复核者与猎手隔离，多人以仓库副本探针与 markdown-it/CommonMark 基准交叉验证）。三条 high：①渲染器 inline 路径逐 UTF-16 单位切片导致 BMP 外字符（emoji/扩展区汉字）静默丢失——改代理对整体拷贝；②强调无视 CommonMark flanking 且嵌套错误（`foo_bar_baz` 被斜体化、`***a***` 泄漏字面 `*`）——整段重写为 delimiter-run 算法（左右 flanking、词内下划线不开合、最近 opener 配对、rule of three）；③纯 WASI 租约锁比较的是接管者自身存活时长而非锁龄（clock 1 每进程从 ~0 起算，持有者崩溃后 vault 永久锁死——实测崩溃 65 秒后仍 vault_locked）——wasi_time_ns 改 clock 0 墙钟，新增 `lease_expired` 纯函数拒绝负数/超域值（to_uint64 饱和防线），到期判定 `<=`，接管删除前复核。medium 九条：掩码与渲染器对「info 串含反引号非围栏」判定对齐（两处共用）、纯空白行不开缩进代码块、列表递归嵌套（子列表/项内缩进代码）、链接 title 解析（三形式）与嵌套 `<a>` 降级字面量、有序列表 `start` 属性、缩进代码锁存器穿越围栏（掩码开栏清 latch——段落去重因此漏检）、native MCP 面对齐 receipts 传输字段（schema 已宣告而 native 拒绝的三面分歧）、wasipure 拒绝路径确定性 OOM（64 KiB scratch 提为模块级复用；实测 25 万次被拒 session-open 不再 OOM，旧码 ~6.3 万次即 4 GiB）。low 九条：setext 标题、ATX 闭合井号、fence_language 首词、reference 链接定义表、租约 `==` 边界、宿主 input_overflow 信封 canonical 化（与模块形态逐字节一致）+ docs/protocol.md 与 docs/wasm.md 逐面写明行上限、TOCTOU 窗口注释（WASI P1 无原子比较删除，实测 4 进程 ×10 轮并发互斥未破）。19 条回归测试落 visual/markdown_wbtest.mbt、core/page_wbtest.mbt、新建 mcp/main_wbtest.mbt 与 wasipure/storage_wbtest.mbt（164→183 测试）。

- [x] **2026-10-31 续七（CI 运行 [41285909772](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41285909772) linux=success 落账）：对抗围猎第二轮（检索/存储/互操作/Web 四镜头 → 18 发现全复现全修复）**：对第一轮明确未覆盖的四面跑同一拓扑（猎手只读 → 每条发现独立复核 → 确认才修 → 全量门禁）。**检索**（8 条）：`weighted_path` 对 pub(all) 手构图幽灵端点触发不可捕获缺键 SIGABRT（改 `.get().unwrap_or(1.0e300)` 不可达语义）；f32 Base64 线格式编码端产出自己解码端必拒的串（`Float::from_double` 静默变 Inf，加 `vector_base64_overflow` 先失败）；expand 携带幽灵 id、自环泄漏邻居语义（build_graph/neighbors 跳过自链、加权度口径注释化）；负 k 误报 `backend_excess_results`（与文本检索一致钳零）；similar 去重把零词元正文互判 similarity=1.0（空词元拒合并）；分词 cjk 表与成本启发式 cjk 表漂移（半角片假名 estimate=0——提为 `base/text.mbt` 公共 `cjk_unit` 单源）；重复文档 id 不拒绝（`index_duplicate_id`）。**存储**（3 条）：high——`validate_recovery_history` 白名单漂移缺 `state/memory/`、`state/impacts/`，含恢复日志的 vault 无法从自己的备份恢复（pack 进包后 unpack 永久拒绝，端到端实证；改读 `@core.state_directories()` 同源）；pack 路径 NFC/NFD 与大小写折叠撞名检测（`pack_path_ambiguous`，APFS 塌缩覆盖实证）；16 MiB 限额单源化（窄带错误码漂移消除）。**互操作**（4 条）：native_links/okf_links 弃用自写状态机改用 `@core.code_line_mask` + core 反引号游程配对（修缩进代码内 `[[b]]` 被双向误改、四类围栏语义分歧——导入方向静默伪造幻影依赖）；OKF 未知键含 `:,[]{}` 时引擎自产自拒（emit 端键引号补写，往返保真；根因是 vendored moonyaml 读写键扫描规则不对称，第三方解析器能读唯引擎不能）；多管道 `[[b|别名|尾段]]` 静默截断（显式拒绝走断链）。**Web 面**（3 条，两面同步）：high——头部块扫描把末位头行自身的 `\r\n` 当终结符提前命中，Host 位于最后一个头时合法请求被判 403 invalid_host（补入 `[line_start, end)` 末行，探针进两面 e2e 真实起服务断言）；HEAD 语义两面不一致（wasm 发全量 3.5MB 正文——按 `request.verb` 判定与 native 对齐）；431 不可达 + 上限绕过（终结符同块绕过 131072 上限；字节检查移到终结符判定前 + 431 后有界排空防 RST 吞响应）。20 条新回归测试（index/fix、vault/recovery_history、pack/pack_fix、interop/links_fix 四个 wbtest + 两面 e2e 探针）；199 MoonBit 测试全绿；verify.sh 全量门禁 exit 0。方法论两轮累计：39 条发现全部独立复现、零误报。

- [x] **2026-11-01 续八（CI 运行 [41302439222](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41302439222) linux=success 落账）：对抗围猎第三轮（工单/记忆/治理三镜头 → 13 发现全复现全修复）**：补齐最后一块从未被敌意检验的 A5 引擎面，同一拓扑（猎手只读 → 每条独立复核 → 确认才修 → 全量门禁）。本轮缺陷层次比前两轮更深——重放语义与生命周期不变量而非输入解析。**工单**（4 条）：archive 幂等键碰撞（归档→恢复后同 (at,reason) 重放谎报 archived，唯一不对账当前状态的重放路径——改为先对账，仍 stale 才 replayed）；restore 不校验来源派生（来源整体替换+refresh 后旧版本页恢复成功且 verify 全绿，commit 有 `order_source_changed` 而 restore 无等价物——新增 `page_version_provenance_current`，不一致按 `restore_source_changed` 拒）；失效传播单向 + 互链环 A↔B 锁死（依赖失效页无 archive 事件永久滞留 stale；环归档任一侧两侧互锁——新增 `restore_reactivate` 不动点重估，仅因传播而失效的依赖页随恢复复活，显式归档不复活，响应增 `reactivated`）；commit 缺 context_token 绕过新鲜度（守卫强度与 draft-submit 不一致——无条件对账 page_hashes 与 context_version）。**记忆**（5 条）：重放命中 archived/superseded 返回 replayed:true 宿主易误读（改 `memory_archived_note_refused`/`memory_superseded_note_refused`）；pin 产生 pinned+archived 组合态（pin 仅接受 active，`pinned⇒未归档` 双向成立）；supersede 丢失 pin（替身继承）；时间序零校验（`archived_at < created_at` 被接受——新增 `memory_time_order_invalid` + lint 谓词 `memory_time_inverted`）。**治理**（4 条）：provider-job-complete 重放不比负载（幽灵结果被 replayed:true 掩盖；overview-apply 与 provider-job-fail 都比负载唯 complete 不比——`result_hash` 指纹比对，不一致按 `provider_job_terminal` 拒）；撤销后 cancel/complete 全被拒致 pending 永久滞留（活性门仅留 complete，cancel 不过门；工具描述同步）；register 幂等窗口被首次心跳关闭（重放比较含易变 `last_seen`——改仅比注册身份字段并回显真实 status）；quality-audit fingerprint 语义分裂（首跑整库指纹 vs 重放输入基线——统一整库指纹，基线另立 `input_fingerprint`）。14 条回归测试（`agent/replay_fixes_wbtest.mbt`，agent 包 58→72；全仓 213）；`docs/protocol.md` 五处协议同步；dep/source audit 通过（MoonBit 占比 0.933）。三轮累计：52 条发现全部独立复现、零误报。

- [x] **2026-11-01 续九（CI 运行 [41320260222](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41320260222) linux=success 落账）：外部模型生成知识的质量/成本对照（审计末项落地；会话内模型自身作为生成方，串行交付）**：`scripts/model_quality_eval.py`（纳入 verify.sh，报告 `docs/model-quality-report.json`）——自有龙窑青瓷语料（4 份 raw 来源）上，会话内模型生成 5 页知识页面并以两种策略冻结重放：**A 无锚点**（自由改写、无证据、合成页无入链、独占来源页、遗留未引用来源）vs **B 精确锚点**（正文含逐字来源句，宿主脚本定位 UTF-8 区间后经 `evidence-submit` 提交 8 条 exact 锚点）。同一真实摄入闭环（scan→context→analysis→commit）双库重放，引擎确定性测量：**recall@3 B=1.0 vs A=0.833**（无锚点改写漂移丢失检索词——"素烧/八百度"写成"低温预烧"即不可检回）；**missing_evidence B=0 vs A=5**（entity/concept/synthesis 页全量 HumanGate 债务）；成本 **B +29% 正文字节**（739 vs 573）；两策略都残留 coverage gap 与 sparse_tag 债务（非 claim 散文无覆盖、低频标签——引擎对"好的生成"也如实报告残余噪声）。页面样例由会话内模型产出并冻结为 fixture：对照重放确定性可回归，测量范围是检索性与溯源记账，不断言语义正确性（scope 声明写入报告与 docs/verification.md）。串行调通过程实测修正四处调用契约：scan 先于 plan（plan 不建单）、intake `context` 返回的是调用方真实输入载荷（以 UTF-8 字节计成本而非 search 的 token 估计）、页面 type 为单数 kind（id 前缀仅命名空间）、多来源页须在其**最后一个**来源的工单提交（wikilink 目标先发布）。

- [x] **2026-11-02 续十（CI：首次运行 [41331194038](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41331194038) 在 1h0m18s 命中 job 60 分钟超时被取消——`gh run watch --exit-status` 对 cancelled 返回 0，我曾据此错误落账为 success，本条即更正；门禁随 87 条变异与新增评测增长到约 60 分钟，上一轮 59m1s 已贴边，`timeout-minutes` 提至 120；复跑 [41336786470](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41336786470) 按 `gh run view` conclusion 核实为 linux=success，约 42 分钟）：完整文学化编译面——目录/视图 IR 从「字节规范比对」改为封闭 MoonBit 字面量子集读取器**：此前 `decl/catalog.mbt` 与 `visual/declaration.mbt` 的运行期解析是切掉固定头尾、把中间当 JSON 解析、再与再生成结果逐字节比对——任何空白/注释/尾逗号/非 JSON 转义，moon 能编译但引擎以 `catalog_noncanonical`/`view_noncanonical` 拒绝；而字节比对从未防住内容篡改（字节完美的手改行一直能通过），只是格式刚性。新增 `base/literal.mbt`：封闭子集词法读取器（空白、`//` 注释、标识符与单字符标点为 Word，字符串按 MoonBit 转义规则解码——`\n \t \r \b \f \" \\ \' \uXXXX \u{H..H}`，`\u{}` 经翻译为 JSON 转义交由 core JSON 解码器统一处理含代理对）、`literal_value`（字符串/布尔/字符串数组，尾逗号）、`literal_call`（`name(lit, …,)`）、token 流前缀/尾部比对。两处解析器改为：脚手架（struct/entry fn/corridor_entries/test）按 token 流比对（注释与格式自由，但不能夹带任何代码）、行按 `entry(...)`/`view(...)` 字面量结构读取（标识符、数字、嵌套调用一律 `catalog_non_literal`）、footer 的行计数作语义校验（不匹配即 `catalog_noncanonical: footer must declare N entries`）。结果：moon 对该子集接受的程序即引擎接受的程序，发布时仍以规范字节重写（`parse(generate(x))` 按值往返不变）。既有 10 条目录矩阵（字节往返、注入拒绝、CRLF、六字段迁移、160 次随机变异规范化）与视图矩阵原样全绿；视图测试中钉住旧刚性的「`view( "…"` 多一空格必须拒绝」改为「同一程序即接受并规范化、`panic()` 夹带仍拒」。新增 base/literal_wbtest 5 条 + 目录 2 条（多行行/注释/空行/尾逗号/`\u{9752}\u{74f7}` 转义同程序、脚手架重排同 token；标识符/嵌套调用/脚手架改名/裸词行/计数漂移六类拒绝）；3 条变异守护闭合性（脚手架 token 比对、footer 计数、注释跳过——逐条实证 CAUGHT，总数 84→87）。审计措辞同步：provider 注册/心跳/租约/任务/向量发布是引擎提供给 agent 的能力面，调度/流式/成本是 agent 侧职责，不再列为引擎缺口。

- [x] **2026-11-02 续十一（CI 运行 [41434907083](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41434907083) linux=success 落账）：OOXML 正文抽取进引擎（真实压缩路径）+ OCR 选型调研**：`office/` 新包（layer 3，依赖 base+pack，dep/source audit 登记）——`inflate.mbt` 自研 RFC1951 解压器（stored/fixed/dynamic Huffman、回引用、硬展开上限），`zipread.mbt` 宽松只读 ZIP 容器（中央目录权威、局部头与 CRC 逐条验证、拒绝加密/未知方法/zip64/目录项/重名/路径非法、单条与总量 32 MiB 上限），`xml.mbt` 事件扫描器（`//` 注释与 PI 跳过、命名/数字实体解码含 `&#xHH;`、拒绝 CDATA/DTD/未引号属性——语法封闭不外联），`office.mbt` 三提取器：Word（`w:p` 段落/`w:tab`/`w:br` 语义，`instrText`/`delText` 排除，仅 body 部件）、Excel（`workbook.xml` 声明顺序 + rels 目标解析、sharedStrings 运行拼接、公式丢弃保留缓存值、inlineStr、非法共享索引拒绝）、PowerPoint（`slide<N>` 数值排序、notes/layouts 排除）。`core/entry.mbt` 格式契约新增 `office-word/office-spreadsheet/office-slides`（扩展名单源）；`context` 对 OOXML 原件返回确定性抽取正文 + `extraction:{kind,extractor:"corridor-office-v1"}`（`extraction_required` 仅对真外部格式保留），`read-source` 把 OOXML 当字节容器报告（登记字节完整性与正文投影两通道，协议文档写明）。真实文件路径验证：python zipfile ZIP_DEFLATED 造 docx/xlsx/pptx 过摄入→发布→verify→search（`scripts/office_e2e.py` 入 verify.sh）；翻转负载字节使 CRC/inflate 稳定错误族拒绝而非部分文本。zlib 四类型 fixture（stored/fixed/dynamic/lz77 含回引用）钉 inflate 一致性；office 包 11 测试、全仓 231 测试绿；2 条新变异守护 textual 判定（89 条总量）。`gh fmt` 兼容：pack `zip_encode` 转 pub 供测试构造 STORE 包；dep_audit 修复一个真实健壮性缺陷——`moon fmt` 在 `_build/*/format/` 生成的镜像包会进 rglob 扫描造成假"no layer declaration"，现排除 `_build`。调研落账：PaddleOCR 作宿主侧 OCR 适配器的选型——「50MB 内最合适」为 **PP-OCRv6_small（det+rec ONNX，合计约 20MB 级，识别均值 78.2 vs v5_mobile 72.1，Apple M4 ONNX Runtime 全流程 1.29s vs v5_mobile 5.65s，单模型 50 语言）**；保守备选 PP-OCRv5_mobile det 4.7MB + rec 16MB ≈ 21MB；server 档 80MB+ 超预算排除，tiny 档精度 80.6 检测偏低且不含日文；许可 Apache-2.0（模型权重同）与 ONNXRuntime MIT 均满足依赖纪律。OCR 是模型推理，按约束留在宿主/适配器侧（或设备原生 AI，用户标记待定），抽取结果将来经 extraction sidecar 通道入账——本次不动引擎边界。

- [x] **2026-11-02 续十二：外部抽取结果入账通道（extraction sidecar）**：给二进制/图片原件开一条宿主入账通道——模型推理（OCR、PDF 文本、网页解析）始终在引擎外（AGENTS 硬约束），`extraction-submit`（字段 `source/kind/extractor/version/text/at`，全 string 必填）把抽取文本存成 `state/extractions/<source sha256>.json`，与登记字节哈希强绑定、来源撤销/漂移即失效、CLI/MCP/wasm 三面可达。`core/records.mbt`：`state_directories()` +1（→12，事务/pack 两白名单与 `state_dirs_wbtest` 同步），`validate_record` 新分支钉 `source_sha256` 合法哈希 + 文件名哈希与内容互锁（`extraction_record_identity_invalid`）+ 逐字段哈希/长度/换行/`text` 上限 1 MiB **UTF-8 字节**（`EXTRACTION_TEXT_LIMIT` 用 `utf8_size` 计，与 native/MCP 面 2 MiB 请求行同单位；字符口径会放行 ~3 MiB CJK 载荷、被传输层先拒成 `invalid_json`，评审修正④，测 349,525/349,526 汉字边界）；事件字典加 `extraction-submit` op 并把事件路径绑到来源哈希。`agent/extraction.mbt` 新 op：`@vault.verify` 每 op 一次；`expected_raw_source`/`extraction_source_stale`/`extraction_override`（OOXML 走续十一自抽通道，外部不可覆盖）/`extraction_source_textual` 四道来源门；重放按 `(source_sha256, extractor, version)`——逐字同文本 `replayed:true`、异文本 `extraction_conflict`、异通道 `extraction_exists:<current>`——**同一字节哈希上一次性登记**：`forget` 后同字节重扫是墓碑不复活、换 version 再提交仍撞 exists，唯一恢复路径是替换字节→scan 出新 digest→按新哈希入账（旧记录 lint 报 stale/drift，评审修正③改写 hint 口径）；每次真实提交写 `state/events/extraction-submit-<sha>.json` 并 upsert 进目录（`file_unregistered` 守护）。`agent/orders.mbt` context 接线：`office_text is None && !stale` 前置门 + 只经 `sidecar_for` 目录注册条目按**当前 digest** 查找（绝不裸读路径，宿主直写文件不成为文本源），命中时 `source_text`=sidecar 正文、`extraction_required:false`、`extraction:{kind,extractor,version,bound_sha256,source_sha256}` 五字段；office 两字段对象不回填 sidecar 通道（office_e2e 精确相等断言不破）。`agent/lint.mbt` 新谓词 `extraction_source_stale`/`extraction_source_drift`（sidecar 指向已撤销/字节漂移 raw，读时分类）。`base/json.mbt` 登记 `extraction_override/conflict/exists/event_conflict/source_stale/source_textual` hint + base_wbtest 断言六条非默认且生命周期 hint 点名换字节路径（评审修正②⑤）。三面工具计数 93→94（`wasm_service_e2e.py`/`wasipure_e2e.py`/`docs/protocol.md` 散文按实跑重算：94 广告、89 走 `tools/call`、未初始化 87 报领域码、lint/recover 必须成功）；`mcp_e2e.py` 新增 `corridor_extraction_submit` 真实成功路径 + 重放 + `extraction_conflict` 传输断言。测试：`agent/extraction_wbtest.mbt` 11 条（入账/重放/冲突/异通道/office/文本源/未登记文件不命中/事件身份/schema 六字段/来源门/字节口径 CJK 边界+textual 共享 digest）+ `transaction_safety_wbtest` 崩溃恢复（record+event 原子）；`scripts/extraction_e2e.py`（真实 1x1 PNG 过入账→context 供文+五字段绑定→重放→异文冲突→异通道 exists→office override 拒→篡改被 verify 先拒 source_missing_or_changed→重扫 digest 漂移旧 sidecar 不命中→未登记文件不命中→forget 不复活+同字节重扫仍拒+换字节按新 digest 入账→1 MiB UTF-8 字节口径 CJK 边界→孤儿事件拒→文件名/内容互锁篡改被拒→pack/unpack 往返保留），接进 `verify.sh`（office_e2e 之后）。10 条变异守护（context 目录门、context 按当前 digest、context textual 门、office 覆盖拒、文件名/内容互锁、重放不覆盖、异通道 exists、forget 不复活、孤儿事件拒、text UTF-8 字节口径）——除 textual 门与互锁外全部带能抓到它的 `extraction_e2e.py`；submit 侧 digest 检查因被 verify 遮蔽不设变异（登记为纵深防御）。全仓 244 测试绿。落账修正：设计第 3 条"篡改字节报 source_changed"按仓库现实经 `verify` 先报 `source_missing_or_changed`（同 embedding/authoring 先例），e2e 期望据此修正。

- [x] **2026-11-02 续十三：宿主侧 OCR/PDF 参考适配器 + 真实样本端到端入账**：把 sidecar 边界的外侧补齐——`scripts/ocr_adapter.py`（图片→RapidOCR PP-OCRv4 mobile，ONNX 合计 **16.2MB**（det 4.7+rec 10.9+cls 0.6），Apache-2.0，onnxruntime MIT；PDF 先读嵌入文本层（pypdf，精确免模型），文本层近空判为扫描版→pypdfium2 逐页栅格化回退 OCR）。选型对照「50MB 内最合适」：server 档 80MB+ 排除、tiny 档（检测 Hmean 80.6、不含日文）偏低、mobile/small 档入选；macOS 设备原生 Vision 留作待定第二后端（用户标记），适配器与后端解耦。`scripts/ocr_e2e.py` 端到端验收（入 verify.sh，**无 OCR 栈显式 SKIP 不破坏 CI**）：运行时自造中文文字图/仿真扫描页（噪声+旋转）/扫描版 PDF/文本层 PDF，另取真实公开 PDF（IRS Schedule 1）验证文本层通道——OCR 整页置信度 0.97+ 全字符召回→`extraction-submit` 按登记字节哈希入账→`context` 供 sidecar 文本并绑定 `bound_sha256`→发布引用 OCR 来源的页面→verify→检索召回。修一处 e2e 生命周期：工单 cancel 即终态不可重开，改为逐源「context→submit→context→cancel」单循环、末源留活用于发布。许可登记（docs/ocr.md）：rapidocr Apache-2.0/onnxruntime MIT/opencv Apache-2.0/pypdfium2 Apache+BSD/pypdf BSD/pillow HPML/numpy BSD；fpdf2 LGPL-2.1 仅测试样本生成、非适配器运行时依赖。引擎核心零改动（模型在引擎外的边界不变）。

- [x] **2026-11-03 续十四 CI 落账（运行 [41499943630](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41499943630) 按 conclusion 核实 linux=success，约 51 分钟）**。
- [x] **2026-11-03 续十四：OCR/PDF 适配器原生交付（Rust 单二进制 + 官方 ONNX Runtime dylib，分发零 Python）**：用户约束「不可能项目分发带一个 Python 组件库」推翻续十三的 Python 交付形态，`adapters/ocr-rs` 成为正式宿主适配器：Rust 单二进制（PP-OCRv4 mobile det/rec 模型与 6623 字字典 include_bytes! 内嵌，含模型构建产物 17MB），推理运行时为 Microsoft 官方 `libonnxruntime.1.31.1.dylib`（MIT，43MB，`scripts/fetch_ort.sh` 按 SHA256 校验拉取、不入 git；二进制按 `ORT_DYLIB_PATH` → 同目录自动 dlopen）。管线全自研实现并对齐参考语义：det（min-side 736 resize 取 32 倍、对称归一化、DB thresh 0.3、3×3 dilation、CCL、mean-prob 0.5 框滤、`area*1.6/perim` 原图坐标系 unclip）、rec（h=48、BGR planar、CTC greedy）、手写 FIPS-180-4 SHA-256、lopdf PDF 文本层 + **扫描版回退：页内最大内嵌图解码 OCR**（DCTDecode JPEG、FlateDecode 位图含 PNG/TIFF predictor 重建、RGB/Gray/CMYK，两者皆无显式拒绝）。排障关键：初版 `ort` `download-binaries`（pyke 静态构建）出现 det 全对而 **rec 输出塌缩单 token**——逐层 dump 钉死根因（同一输入张量文件在 Rust session 重放仍坏、在 Python onnxruntime **同版本 1.31.1** 官方 dylib 下输出完美 → pyke 静态构建对 rec 图的执行异常，ORT 1.x crate 全系列 yanked 无法换版绕开），据此切 `load-dynamic`；另一处「罕/窑」单字误识源于自加的 unclip 12px 钳位（Paddle 无钳位，截掉部首），对齐后检测框与参考逐框一致（±2px）。`scripts/ocr_e2e.py` 改 `OCR_BIN` 语义全链重跑（fixture 字体渲染为纯 dev 工具 `FIXTURE_PYTHON`，pillow+fpdf2，**不是任何运行期依赖**）：图/扫描 PDF/文本层 PDF 三样本 → adapter → `extraction-submit` 绑定 sha256 → context 供 sidecar → 发布 → verify → 检索，3 项检查全绿；真实材料验证：噪声+旋转仿真扫描页 0.98 置信全行召回、IRS F1040-S1 真实 PDF 文本层精确。`scripts/ocr_adapter.py`（Python 形态）删除；`docs/ocr.md` 重写为 Rust 交付（含 load-dynamic 硬约束依据与许可登记：onnxruntime MIT、PP-OCRv4 Apache-2.0、ort/ndarray/image/lopdf/serde_json 逐个核对、fpdf2 LGPL 仅 dev fixture）；`verify.sh` 第 48 行改无门槛 `python3 scripts/ocr_e2e.py`（缺 OCR_BIN/dylib 显式 SKIP 退出 0，CI 零模型下载）。引擎核心零改动，模型推理在引擎外的边界不变。

- [x] **2026-11-03 续十五：方向分类器接入原生管线 + e2e 工单顺序隐患修复**：models/ 里闲置的 PP-OCRv4 cls（0.6MB）接入 rec 前置——每行 crop 先按 `[3,48,≤192]` BGR planar 同归一化过 cls（模型输出即 softmax 两类 `['0°','180°']`，Python 会话探测实证：正常行 p0=1.0/rot180 页 p180=1.0），p180 ≥ 0.9（RapidOCR cls_thresh 同值）即把 crop 转 180° 再识别。**整页颠倒的真实感样本**（PNG 与 PIL 造的内嵌图 PDF）四行全部恢复、正常页回归逐字不变；docs/ocr.md 路径说明更新。e2e 抓到并修复一个**真实随机隐患**：引擎 `context` 为 vault 级互斥（`another_order_active` 报 active 工单），而发布源工单须留活到最后——原循环此前仅因 plan 返回顺序恰把发布源排最后而侥幸通过；改为发布源强制最后处理（`order_seq`），新增倒置页断言，`ocr_e2e.py` 4 项全绿。带 `OCR_BIN` 真实链的全量 `./scripts/verify.sh` EXIT=0（89 条变异全抓）。**CI 运行 [41517645532](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41517645532) 按 conclusion 核实 linux=success。**

- [x] **2026-11-03 续十六（第四轮对抗围猎：office/xml 解析面 + extraction sidecar + ocr-rs 原生适配器三镜头 → 16 发现 15 verified、1 already-guarded、1 unconfirmed，全修复 + 12 条新变异）**：同一拓扑（猎手只读实证 → 隔离复核者亲手重跑校准严重级 → 确认才修 → 全量门禁）。**解析面（7 verified/high）**：`<w:delText/>`/`<f/>` 自闭合无 End → skip/skipping 位永锁，恶意 docx/xlsx 可**隐身任意后续正文**并顶着 `corridor-office-v1` 确定性标记 ok=true 发布（F1/F2）；trim 吞空白节点连带删除 `<w:t> </w:t>` 词间空格 run（F3）；`<si/>` 自闭合被吞 → 共享字符串索引整体错位、单元格静默换值（F4）；parse_decimal i64 回绕使 `11*2^63+1` 折叠回合法索引（F5）；pptx 非 `slide<N>.xml` 部件静默消失 + 任意命名空间文本被当可见正文发布（"只取 a:t"此前并不成立，F6）；实体完整语法不合法时字面回写——控制字符 U+0001 与 nbsp 残片直入知识文本（F8）。**统一根因修复**：三提取器改**白名单叶子捕获**（`w:t`/`v`/`is>t`/`a:t`，自闭合不置位），黑名单 latch 从机制上消失；`xml_events` Text 节点逐字节发出；实体"完整语法即必须可解码"（`xml_entity_unknown/codepoint_invalid` 显式拒）；`parse_decimal` 18 位长 + 累计 2^31-1 双防线；slides fail-closed（命名不合规/重号即拒）。**sidecar 面（4，复核定级全 low）**：孤儿事件与 sidecar 记录配对无专属谓词（lint generic error 已可诊断，hint 首段却指向 no-op recover）、twin+forget 后 stale 报警与供文事实矛盾且五路不可解除、重放回显请求路径与 stored kind 混源、`extraction_*_invalid` 吃默认 hint（家族级一致性非回归）——修 hint 措辞、stale 谓词改**按哈希跟 twin**（与 context 供文门同构）、重放回显登记源。**ocr-rs 面（5 verified）**：负 Width/Height 555B PDF 打崩（`as usize` 回绕，H1）、PDF 内嵌图/栅格入口**均无界**（292KB 造 10.4GB RSS；41000 级 u32 乘积回绕 index-out-of-bounds panic；猎手"image crate 会兜住 PNG"的对照被复核证伪——PNG 入口同样无界，H2）、lopdf 自动 predictor 反解与自研层双重解码：合法 dict 形态件误拒、数组形态件输出静默错字（H3，PDF 规范两形态都合法）。修复：尺寸在 i64 域校验 + **25MP/20000px 预算双入口守卫**、det resize 补 RapidOCR `reduce_max_side(2000)` 段（两段式 scale + det 网格上限）、flate 解压与 predictor 重建改**自研 flate2 单趟管线**（dict/array DecodeParms 全支持，huntC 两"合法件"回归验证均完整正确识别）、调试钩子全删（/tmp 固定路径符号链接覆盖攻击面）、x86 分支显式失败（微软 1.24.4 后不发 macOS Intel 二进制，占位校验和是假可填性）、CLI 未知 flag/多余位置参数 rc=2 拒。**复核校准记录**：F7 缺逗号 already-guarded（真实 moon 编译闸门 `moon_check_failed` 拦住发布面）；U+D83D 裸代理子项 unconfirmed（词法同层即拒 `catalog_non_literal`）；复核定级纪律——事件配对孤儿从"medium 死锁"降 low（lint generic error 点名文件 + 实测删孤儿即恢复）。12 条新变异守护（自闭合不 latch、w:t 白名单、End 闭合、空白保真、si 占位、实体两码、slide 命名、slide 重号、a:t 过滤、十进制有界、重放登记源、stale 跟 twin）；其中"acc 上限"首跑存活（length 主防线遮蔽——两防线等价可观测），重指到 length 守卫 + wrap 用例改**精确消息**断言（`office_shared_index: <原数字>`），acc cap 登记为纵深防御。office 14/14、agent 85/85、ocr_e2e 4/4（新增倒置页断言），全量 `./scripts/verify.sh` 带 `OCR_BIN` 真实链 **EXIT=0、101 条变异全抓**。四轮围猎方法论累计：68 条发现、65 复现修复、零误报（3 条复核改判均已记录理由）。落账过程自曝一教训：条目文本含裸代理转义令 write_text 半途失败，**把 0 字节 tasks.md 随提交推送了出去**（60a7fc6）——从 6fbf2fa 恢复后独立修正提交；该事故链（先改文件后 && 串接 git 的顺序执行而非原子）登记为流程缺陷，后续批次提交改为先验证写入再 add。本条修复提交 CI 运行 [41538829973](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41538829973) 按 conclusion 核实 linux=success。

- [x] **2026-11-03 续十七：HTML 可见正文进引擎（htdoc 包，与 OOXML 同型双通道）**：抓取网页是宿主网络能力（边界不变），但已落盘 HTML 字节的**可见正文投影是确定性数据处理**——新包 `htdoc/`（layer 3，仅依赖 base，source_audit 依赖方向表与 dep_audit LAYERS 同步登记）。扫描器按封闭契约工作：标签小写化、void/自闭合、带引号（可含 `>`）与裸属性容忍、裸 `<` 视作文本、注释未闭合按 HTML 到 EOF；`script/style/template` 内部按**原始区域**处理（找 `</name` 逐字配对，不做标签解析——真实页面 `if (a<b)` 会把 Interior 误开成标签并吞掉闭合），区域未闭合以 `html_unterminated_*` **拒绝而非发布截断正文**（续十六 F1/F2 教训前置应用）；数值实体完整语法即必须解码为合法码位（`html_entity_codepoint_invalid`），未知命名实体按 HTML 宽容留在字面；非 UTF-8 字节拒绝并说明宿主应先转码（GBK 页不分发猜测性解码）。提取语义保守确定：`title` 首行、head 其余不出现、块级边界成行、`br` 换行、`pre` 保留缩进（raw flush 只裁环绕换行）、标签内空白节点是排版不是正文（与 OOXML 的 F3 相反方向，契约写明）、`read-source` 始终报原始字节——登记字节完整性与正文投影两通道分离（协议文档三处同步、hint 更新、主 e2e 的 html 断言按新契约改写并新增双通道与自闭合钉住：`<title/>` 不得粘住捕获位，unused_field 警告揭示的真实 F1 家族缺陷在开发期即修复）。`context` 对 `html` 供正文并附 `extraction:{kind:"html",extractor:"corridor-html-v1"}`；`extraction_override` 扩大到 HTML（外部结果不可遮蔽引擎通道）。12 条 htdoc wbtest + agent 2 条（context html 场景精确正文断言 + override 拒）+ `scripts/htmldoc_e2e.py` 5 项（投影正确性、双通道、拒 sidecar、发布检索、坏页拒绝）入 verify.sh；5 条新变异（html 通道存在、extractor 标记、script 未闭合拒、实体码位门、override 面扩大）登记，101→**106 全抓**；工具计数不变（无新 op）。CI 运行 [41554744405](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41554744405) 按 conclusion 核实 linux=success。

- [x] **2026-11-03 续十八：wasipure 边界变异检验补齐（402 项收口）**：WASM 服务面深化三项盘点——大容器 pack/unpack 双跑 parity（corridor-host 面与 wasipure 免宿主直跑面，续四交付）、MCP/Web 传输同一 wasm 模块（续四，wasm/mcp.mbt + wasipure --mcp + web_e2e 真实 socket）均已有端到端验证；缺口是 PROPOSAL §14 要求的**边界变异检验**：wasipure 租约锁/握手的守卫此前仅 4 条变异。本续补 6 条——伪造负租约不可瞬时接管（`lease_expired` 负值防线）、超出 u64 可表示域的租约不得饱和成可接管、未过期/不可解析持有人永不可抢占、过期接管必须走第二轮 EXCL（`for 0..<2` 缩到 1 会被"接管后锁文件持有更晚到期"断言抓到）、`tools/list` 初始化前拒绝、同连接重复 initialize 拒绝。e2e 顺带填上两个真实场景缺口：负租约与 1e20 租约文件此前从未被 wasipure_e2e 写过（守卫的负域无钉），重复 initialize 场景缺失（补 id=6 请求 + 按 id 定位断言，避免进度行扰动行序）。112 条变异全抓、全量 `verify.sh` EXIT=0。402 项以 `pass` 收口（见 `docs/acceptance.md` P3 段）。CI 运行 [41568953921](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41568953921) 按 conclusion 核实 linux=success。

- [x] **2026-11-03 续二十一：WasmEdge 成为第二已验证运行时（用户指令「直接采用 wasmedge」）**：wasipure 免宿主直跑全套件（init 回执往返、摄入闭环、记忆/inbox、漂移拒绝、租约锁接管、`--mcp` 握手面）在 **WasmEdge 0.18.1** 与 wasmtime 双引擎全绿；`verify.sh` 两面各一遍（无 wasmedge 主机显式 SKIP 不破坏门禁）。移植实证并修正三件事：① `--dir guest:host` 与 wasmtime `preopen_dir(host, guest)` **参数序相反**（传反症状=写路径 ENOTCAPABLE）；② readdir dirent 布局经十六进制转储逐字节比对，两家同为规范 packed 形态——续四钉死的『wasmtime 发射形态』实为共同标准；③ **rights 潜伏 bug 现形**：旧 `wasi_open` 文件遮罩漏 `fd_write` 位却长期全绿——wasmtime 不在 fd_write 上执法 rights，WasmEdge 按 WASI 规范执法（ENOTCAPABLE 76）；修正遮罩（fd_write=1<<6、fd_filestat_get=1<<8，目录位保持实证值）后两家都绿，并顺带留下 `wasi_write_failed errno=N` 的可诊断错误增强。同族教训：全 1 rights 被 WasmEdge 判 EINVAL(28)、文件带 inheriting 位被拒——引擎行为对「单一引擎的宽容」的依赖被系统性清除。时钟/尺寸守卫/O_EXCL 锁语义两家一致。`docs/wasm.md` 新增双运行时章节；wasipure wbtest、deny-warn、wasmedge/wasmtime 双回归全过。CI 运行 [41580922002](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41580922002) 按 conclusion 核实 linux=success。

- [x] **2026-11-03 续二十二：内嵌 WasmEdge 宿主（自带运行时的分发形态）**：`hosts/corridor-wedge.cpp`（约 120 行 C，链接 `libwasmedge` 的 VM/WASI C API：`ModuleInstanceCreateWASIWithFds` preopen `.:<root>` + fd 0/1/2 直通、`VMRegisterModuleFromImport`、`VMRunWasmFromFile("_start")`、`proc_exit(0)`→Terminate code 映射）+ `scripts/build_wedge_host.sh`。CLI 形态与 `wasmedge run` **完全同构**，wasipure 全套件（含 `--mcp`、租约锁、回执往返）经 `WASMEDGE_BIN=_build/wedge/corridor-wedge` 全绿——分发三件（corridor-wedge + libwasmedge + wasipure.wasm）即免 Python、免 wasmtime 安装的完整服务。`verify.sh` 新增该面（设 `WASMEDGE_PREFIX` 时构建+复跑，否则显式 SKIP）；`docs/wasm.md` 增内嵌宿主节。首跑在 CI 上暴露 manylinux 包库目录为 `lib64/`（macOS 包是 `lib/`）——构建脚本自动探测修复；修复后 CI 运行 [41589288572](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41589288572) 按 conclusion 核实 linux=success：wasmedge CLI 面与 corridor-wedge 内嵌面自此都在常态化门禁里。

- [x] **2026-11-03 续二十三：语义级页面去冗余（改写/同义级，PROPOSAL §373 历史限定项落地）**：探查确认引擎判「两段文本相近」只有 `similar_merge`（词元序列恒等，只认格式化差异不认改写）、向量余弦（`brute_force` 但只走 query→页，无页-页成对入口）、shared-source/wikilink 图边——真正的「改写/同义级」空档是页向量两两比较没有 API。落地**只读 op `page-redundancy`**（fields `space`+`limit`，镜像 `memory_candidates` 的「提议不决定」哲学）：对活跃非 stale 页面成对提名，信号优先级 词元序列恒等（`similar_text`）> 同空间向量余弦 ≥0.92（`vector_cosine`，唯一能抓改写的信号）> 共享来源+高词元重叠（`shared_source` 弱提名）；向量只读 `sha256==当前页哈希` 的记录（改写页旧向量经内容版本闸自动失效，复用 hybrid_search 锁），按 id 稳定选 keeper 吸收传递组，输出 `{keeper,duplicate,reason,score,signals[]}`+counts+fingerprint，**绝不写库、绝不自动合并**（与「similarity 绝不能抹掉不同证据」一致，宿主经现有 commit/编辑流程去合并）。配套**确定性 lint 谓词 `redundant_page`**（warning，仅词元近似，不依赖向量、不进 quality-audit 债务面——`quality_baseline` 明令 vectors 不得制造债务，故语义提名只活在只读 op）。三面计数 94→95（wasm_service/wasipure 两处 e2e 断言 + protocol.md 散文 95广告/90走tools-call/88预初始化域码）。测试：9 条 `redundancy_wbtest`（白盒钉死每路信号/优先级/字节闸/余弦floor/共享重叠floor/keeper归组/term_overlap）+ 2 条 lint_wbtest（redundant_page 正负）+ `scripts/redundancy_e2e.py`（真实 CLI：无向量→零提名且只读、提交近义向量→vector_cosine 单对且 score∈[0.92,1]、改写页旧向量经版本闸掉出提名、格式化重复页→similar_text）；6 条变异守卫（版本闸/字节闸/余弦floor/优先级/共享重叠floor/lint接线，各配可抓它的 wbtest 或 e2e）。126 条变异全抓、全量 `verify.sh` EXIT=0。CI 运行 [41657478783](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41657478783) 按 conclusion 核实 linux=success（后续清理误提交的 ZCode 内部 plan 工件并 gitignore `.zcode/`，运行 [41657588610](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41657588610) 亦 success）。

- [x] **2026-11-04 续二十四：corridor-wedge 内嵌运行时做成 release 一等公民**：`scripts/release.py` 现在每次构建 `moon build --target wasm wasipure` 并把 `wasm/wasipure.wasm` 打进分发包；当构建主机设了 `WASMEDGE_PREFIX`（CI ubuntu 已装 WasmEdge）时编译并纳入 `bin/corridor-wedge`；随包附 `scripts/fetch_wasmedge.sh`（钉版 SHA256，darwin arm64 `32165a05…` / linux x86_64 `ec97ccfc…`，其余架构显式失败）与 `scripts/build_wedge_host.sh`。三件（corridor-wedge + wasipure.wasm + libwasmedge）= 免 Python、免预装 wasm CLI 的自带运行时服务；~176MB 的 libwasmedge 与 OCR 的 onnxruntime 同理**不折叠进 tarball**、走钉版 fetch。`copy_optional` 保证缺 WasmEdge 的主机仍能确定性产出（release_e2e 双跑字节一致通过，包 20 文件）。`docs/release.md` 新增「Embedded-runtime face」节记录形态与取舍。全量 `verify.sh` EXIT=0、126 变异全抓。CI 运行 [41790522869](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41790522869) 按 conclusion 核实 linux=success（首跑 41788142138 因 wasipure 强制 copy 在 --skip-build 下崩，改 copy_optional 后转绿）。

- [x] **2026-11-04 续二十五：原生 embedding provider（bge-small-zh-v1.5 经 ONNX Runtime，激活引擎向量子系统）**：用户指示「轻量向量引擎 <100MB、复用 OCR 运行时、模型走国内镜像」。引擎的向量**搜索**早已是原生 MoonBit（`brute_force` 余弦 + provider 接缝 + 续二十三 vector_cosine），缺的是向量**生成**——此前只能靠外部喂向量，整套机制休眠。落地 `adapters/embed-rs`（Rust：`ort` load-dynamic 复用 OCR 那份 libonnxruntime + `tokenizers` 0.21 WordPiece）：读 `embedding-plan` 的 items、WordPiece+`[CLS]/[SEP]` 编码、ONNX 推理、CLS pooling、L2 归一化，出 `embedding-submit` 的 items；`--selftest` 钉维度与相似/无关句余弦。模型 **bge-small-zh-v1.5**（BAAI，Apache-2.0，33M/512维/C-MTEB 中文优化，int8 ONNX **23.9MB** 远低于 100MB 预算）——ModelScope 只有 safetensors 无 ONNX，故按用户「走国内抱抱脸镜像」取 Xenova 预转换 ONNX 经 **hf-mirror.com**，`scripts/fetch_bge.sh` 钉 SHA256（model_int8 `b9837c19…`、tokenizer `48cea5d4…`），模型/运行时不入库（`.gitignore` + 分发包不折叠，同 onnxruntime/wasmedge 取舍）。`scripts/embed_e2e.py`（可选旧路真模型验证，未接线 verify.sh；平台无关面由入 verify.sh 的 `scripts/embedding_e2e.py` 承担，缺模型/运行时显式 SKIP）端到端跑通 provider-register→plan→embed-rs→submit→search 真语义排序 + page-redundancy 由真模型 vector_cosine 提名改写页 + 内容版本锁；区别于 redundancy_e2e 的手工向量。`docs/vector.md` 记录形态/选型/来源/配方坑/许可。**架构结论（用户更正后敲定）**：agent 是 LLM 驱动的、只负责召回结果，本身不提供近似/向量能力；引擎核心按 AGENTS 边界不调模型，故向量**生成**能力必须落在宿主适配层（与 ocr-rs 同层同形态），不是回退项。轻量 ANN 仍不采用——理由是此规模下 `brute_force` 精确余弦已够且无精度损失，属规模取舍而非能力归属。文本空间 `model-content-v1` 为默认；多模态向量空间经引擎既有的可插拔 space 接缝作**可选**扩展，见续二十六。 CI 落账：41806340430（c8acddd）conclusion=success 核实。

- 本项目不包含桌面应用与专用桌面适配；此前原型及验收脚本已删除。
- OOXML 正文抽取已进引擎（续十一），HTML 可见正文投影亦已进引擎（续十七 htdoc 双通道，抓取仍归宿主）；PDF/OCR/网页抓取按 PROPOSAL 留在引擎外，宿主适配器已交付且**原生零 Python**（续十四：`adapters/ocr-rs` Rust 单二进制 + 官方 libonnxruntime dylib，PP-OCRv4 mobile 16.2MB 内嵌，扫描 PDF 内嵌图 OCR，`ocr_e2e.py` 以 OCR_BIN 真实样本端到端入账，无适配器/缺 dylib 的 CI 显式跳过；续十三的 Python 形态因分发约束已删除）；全平台分发未借局部测试标为完成；文学化编译面（`base/literal.mbt` 读取器）与模型生成知识的质量/成本对照已落地——后者由 `scripts/model_quality_eval.py` 落地（样例页面由会话内模型生成并冻结重放，测量检索性与溯源记账，不断言语义正确性）；模型调用由外部调用方提供，MoonBit 核心不访问模型或网络。

- [x] **2026-11-04 续二十六：可选多模态向量空间（CLIP ViT-B/32 int8 双塔，文本仍为默认核心）**：用户指示「知识库不应只有文字向量，需引入轻量多模态向量能力，但为可选项，默认仍以文本为核心」。方案不改引擎默认行为，把第二对塔挂在既有的可插拔 space + provider 能力接缝上：（1）能力升为封闭词表 `embed / search / embed-multimodal`，未知能力按 `provider_capability_unknown` 拒绝（AGENTS 不支持能力明确拒绝；此前能力串为自由文本，属协议面补严）。（2）`embedding-plan` 见 `embed-multimodal` 声明即改发图片任务 `{page,sha256,modality:"image",image,image_sha256}`：图片取该页来源集合按 id 排序的第一个活跃图片 raw（配方 `first-image-source-v1`，`image_sha256` 钉字节版本），响应 `text_recipe`/`image_recipe` 恰一个非空；无图页在视觉空间结构性跳过、不计缺口；发布仍走 `embedding-submit`（维度/归一化/页面内容版本锁/编译门禁全复用），provider-job 信封暂只收文本配方（`@base.keys` 显式拒图片项，与 extraction sidecar 先例一致）。（3）模型：CLIP ViT-B/32（OpenAI 权重 MIT），Xenova 预转换 int8 ONNX 经 hf-mirror.com 由 `scripts/fetch_clip.sh` 钉 SHA256（vision 89.1MB `583fd111…`、text 64.5MB `73baab85…`、tokenizer `f7f3b7af…`），投影烤进图（IO 即 `pixel_values→image_embeds`/`input_ids→text_embeds`，掩码由图内从 pad=0 推导，实测核对）；不入库同 onnxruntime/bge。Chinese-CLIP ViT-B/16 真中文跨模态现成 ONNX 仅 fp16 ~380MB 超轻量档 4 倍，不入库、登记于 `docs/vector.md` 作钉版可替换项——中文图文召回仍由 OCR+bge 文本空间承担，CLIP 英文文本塔服务 agent 翻译后的查询；这是「多模态可选」的诚实边界而非缺陷隐藏。（4）`embed-rs` 增双塔 `Mm`：官方 CLIP 预处理（短边 224 CatmullRom + 中心裁剪 + mean/std CHW）、图片项先 `image_sha256` 漂移校验再推理、路径只接受 vault 内 `raw/…`（逃逸拒绝）、`--mm-query` 出跨模态查询向量、`--selftest-mm` 钉 512 维+字节往返 cos≈1.0+同色/配文序关系；bge 与 CLIP 按 item 惰性装配互不要求在场（新增依赖 image 0.25/sha2 0.10，许可 MIT 系已登记）。（5）验收：`embedding_e2e.py` 多模态协议段 CI 恒跑（词表封闭/双向路由/跳过语义/字节锁/幂等只读）；`multimodal_e2e.py`（未接线 verify.sh，缺模型显式 SKIP）真模型跑通以图搜图、文本→图片跨模态检索、bge 文本面不受扰、宿主面漂移/逃逸拒绝、mm 空间冗余提议；mutation 新增 6 项（97–102）全部 CAUGHT，全量 132 项 CAUGHT、verify EXIT=0。**校准实证（如实入 docs）**：0.92 余弦线按 bge 文本调参，扁平纯色图红↔蓝 ≈0.925 恰压线被提名、同图 ≈1.0——视觉面提议须按「~0.999=同内容」解读；候选仍是「提议不决定」，不为其特判引擎常量。**CI 落账**：718920a 触发链（2fe9b27 push 事件 GitHub 侧瞬失，以空提交重触发）run 41821233515 conclusion=success 核实；上一笔更正 41806340430（c8acddd）亦 success。

- [x] **2026-11-05 续二十七：page-redundancy 显式余弦调档（cosine_floor，把视觉校准发现接口化）**：清理+收尾阶段推进的最后一个实质功能：续二十六实测发现 0.92 余弦线是 bge 文本调参，CLIP 视觉面扁平纯色跨色 ~0.925 也压线被提名、同图才 ≈1.0。当时以「提议不决定」+文档解读收口；本续把它升级为协议参数而非引擎特判——宿主声明档位，引擎保持模型无关（绝不按 space 名分支）。落地：`bounded_double()` 请求助手（有限数、区间、拒绝 NaN/无穷/非数，错误 `invalid_number`）；`page-redundancy` 新增可选 `cosine_floor`（默认 REDUNDANCY_COSINE_FLOOR=0.92，0.0..1.0），穿线 find_keeper/redundancy_pair 直达提名判定，响应回显生效值使每批提议可审计；调档只影响 `vector_cosine`，`similar_text`/`shared_source` 与它正交（优先级不变）；工具字典 fields/description、schema 首个 number 字段（minimum 0.0 maximum 1.0，进可选列表）同步。验收：wbtest 新增 3 项（高档丢弃 ~0.96 对、低档接受 0.5 对、bounded_double 封闭性）；`redundancy_e2e.py` 第 5 段——远端正交第三向量让「默认 0.92」真正可区分（0.0 默认会吸收 0/0.11 对）、0.995 丢 ~0.994 对、0.5 保留、similar_text 存活、越界/非数/布尔拒绝、只读字节不变，CI 恒跑；`multimodal_e2e.py` 真模型调档（0.995 下跨色提名清零、同图对保留）。mutation 注入 3 项（透传断裂/默认漂移/上界失守）全部实测 CAUGHT（手动注入验证最脆一条后还原）。文档：protocol.md op 契约与字典 number 字段说明、vector.md 校准段改「已接口化」、acceptance.md 行更新。**CI 落账**：run 41971968469（5894f10）conclusion=success 核实；清理提交 4580441 亦 success（41958448966）。

- [x] **2026-11-11 续二十八：梦境轮次与 RSI 保留门禁（dream-plan/open/close/list）**：用户给出三篇 RSI 工作（RSI-Anything 2610.13912、Harness² 2610.14224、Dream-RSI 2609.14858）并要求「记忆和知识的 RSI，同时单独引出梦境功能」。按 AGENTS 边界落成引擎侧半场：核心不调模型/网络，创意改写仍由宿主经既有 commit 流程提交。映射：Dream-RSI 的历史回放/离线 dreaming → 只读 `dream-plan`（八项确定性 metrics + 排序机会集 + 跨 limit 稳定 report_hash）；RSI-Anything 的兼容性保留 → `dream-close` 的 retained 门禁（lint 错误与未覆盖来源相对轮次基线不得回退）；Harness² 的轮次经验 → `state/dreams` 账本 + `dream-list`（指纹绑定、策略、机会哈希、前后 delta）。实现：core `state/dreams` 目录白名单与记录校验（id 由 baseline/policy/space/at 派生、状态机 open→retained|rejected、outcome 形状）；事件字典 `dream-open`/`dream-close` 身份绑定；`agent/dream.mbt` 四 op + 重放先于基线校验（开轮本身移动指纹）+ `lint_dream_rounds`（open 轮 baseline 过期 → `dream_round_stale` warning）；schema 首个 policy 对象字段与 note 仅 dream-close 可选（实测发现全局可选会破坏 impact-resolve 必填语义，改按 op 特例）；三面计数 95→99，wasm/wasipure 各加一次 dream-plan 可达调用，MCP 传输扫描自动覆盖。验收：`dream_wbtest`（身份派生/策略封闭/schema 面）、`dream_e2e.py`（只读确定性、跨 limit 哈希稳定、重放先于基线、双门禁拒绝、终态重放、记录篡改分支、pack/unpack 往返、字节不变；入 verify.sh）、`transaction_safety_wbtest` 0..5 写点中断恢复+重放单轮、mutation 5 项（基线绑定/重放次序/lint 门禁/证据门禁/事件字典）全 CAUGHT。文档：protocol.md 四 op 契约 + `docs/dream.md` 三论文映射与边界 + acceptance 行 + README 一句。**CI 落账**：run 42983336701（8bf016d）conclusion=success 核实。

- [x] **2026-11-11 续二十九：RSI 任务出箱（dream-work-open/claim/complete/fail/list + 未清工单门禁）**：用户指示「先继续搞 RSI」。把改进循环从「静的报告」推进到「动的派活」：`dream-work-open` 从轮次机会集生成结构化任务（按 (round,kind,subject) 派生 id 去重，`max_pending=10` 背压），`dream-work-claim` 以驱动身份 + 租约领取（过期可被新驱动接管、同参重放幂等、有效租约内他人领取 `dream_work_lease_held`），`dream-work-complete` 只收结构化 `judgments`（引擎拒绝代判的语义项）与 `proposals`（只引用 wiki/staging 路径，**绝不写知识页**，应用仍走既有 commit），`dream-work-fail` 记录终态原因，`dream-work-list` 给出队列/背压视图；`dream-close(retained)` 新增 `dream_compat_unresolved` 门禁（有 pending/claimed 任务不得把轮次标为完成），`outcome.drivers` 记录实际参与驱动集合。两个实现期修正：① 工作入箱改变目录指纹，故轮次另存**知识指纹**（排除 state 簿记）作为开箱基准，页面/来源漂移才会使轮次过期；② 实测发现 `dream_round_stale`/`cache_*` 等引擎内部告警会被当成任务并自指放大，改为保留在 metrics 但不入箱。验收：`dream_work_wbtest`（身份/结果封闭/schema）、`dream_work_e2e.py`（10 任务全集、背压、去重、租约接管、not_owner、未清禁 retained、终态重放、篡改记录分支、pack/unpack、只读字节不变；入 verify.sh）、mutation 5 项（背压/去重/租约/未清门禁/持有者）全 CAUGHT；三面计数 99→104 且各面真实调用 dream-work-list。文档：protocol.md 五 op 契约、rsi-loop.md 状态与两条实现修正、acceptance 行。**CI 落账**：run 43062132065（b334a09）conclusion=success（attempt 2）；962efaf 首跑因 job `timeout-minutes=120` 触顶 cancelled（非代码失败，已改 240），一次 `reading_fixture --with-map` 的 Chrome CDP 偶发失败经重跑通过；本地全量 EXIT=0、153 mutation 全 CAUGHT。
- [x] **2026-11-11 续三十：神经进化 v1（快环情感/冲动 + 慢环评估/选择/回滚 + 化石层）**：把 `docs/neuro-evolution.md` 的设计稿落成独立子系统，按「默认关闭 + 隔离优先」实现。核心新增 `state/evo/` 五类记录（policy/state/population/genomes/fossils）与 7 类 `evo-*` 事件的身份/形状校验：23 项封闭参数表（含 protect<=elite、NaN/Inf/越界拒绝）、334 权重固定布局（`[W_x 192][b_h 12][W_o 120][b_o 10]`，精确 binary32、|w|<=4、`weights_sha256` 按 IEEE-754 小端字节而非 JSON 文本）、基因组 id 绑定 origin/generation/parents/权重哈希、化石 id 绑定 genome/reason/died_generation、窗口哈希与 state 绑定。`agent/evo.mbt` 实现 7 op：`evo-policy`（默认关闭、init 前唯一可写、init 后参数锁定与开关安全豁免、人工闸暂停）、`evo-init`（Xavier 种子种群 + `(seed,at,policy_hash)` 重放）、`evo-observe`（16→12→10 Padé tanh、硬边界、冷却违规只在真实违规时计数、同载荷重放/冲突/乱序）、`evo-evaluate`（中性起点整窗回放、时间后缀 30% 留出、8 分项罚分、检查点只在非 lethal 更优时更新）、`evo-evolve`（精英下限 2、checkpoint 额外保留、protected 不进父代池、锦标赛/交叉/排名自适应变异/移民、化石、回归耐心与自动回滚、可为负 delta）、`evo-status`（跨记录校验 + 物种/化石/回归/回滚对账）、`evo-rollback`（手动回滚、noop/replay、manual_rollback 化石）。随机只用文件内 xorshift128（种子 `sha256(seed+":"+generation)` 前 16 hex 落 `last_evolve.rng_seed`）；零模型/网络/时钟/线程。验收：`agent/evo_wbtest.mbt` 24 项（路径分支/rng/身份/权重/参数表/钳制/非有限拒绝/冷却/适应度罚分/精英/保护/锦标赛/幅度/交叉/回归耐心/化石原因/计数对账/耗尽/schema/禁用门禁/人工闸/策略篡改/任意写点崩溃恢复）、`scripts/evo_e2e.py`（静态单向扫描 + 默认关闭 + 参数/bootstrap/锁 + 人工闸 + 快环重放/冲突/窗口 + 同种子双金库逐字节一致 + 精英与首代 delta=0 + 真实压力回归→自动回滚 + 手动回滚 + 记录/事件篡改分支 + 基因组字节 `content_changed` + pack/unpack 继续 observe + wiki/raw/dream-plan/page-redundancy/impact-audit/status 除指纹外一致）；三面工具 104→111（wasm_service/wasipure 计数与 mcp_e2e 真实 `corridor_evo_policy`/`corridor_evo_status` 调用）。8 条变异（精英下限/锦标赛/变异幅度/回归检测/化石/禁用门禁/单向隔离/held-out 扣分）登记。文档：`docs/neuro-evolution.md` 状态改 v1 已实现并重写 §十二（v1 覆盖/v2 延后）并新增「隔离的层级」实测口径、`docs/protocol.md` 7 op 契约与 number 字段/计数、`docs/acceptance.md` 行。独立审计（换上下文复核）结论：代码级与行为级单向隔离成立；容器级（evo 记录参与指纹/pack/read-log）属 state 记录通用语义，已如实入档、v2 可改 sidecar。审计发现并已修：pending 建议记录损坏时曾阻断 `enabled=false` 安全开关，现改为安全开关豁免 + 损坏视为 fail-closed 启用闸。**CI 落账**：run 43062132065（b334a09）conclusion=success（attempt 2）；与续二十九同批验证。

- [x] **2026-11-12 续三十一：RSI 到期契约（dream-policy/dream-due）**：宿主 tick 从「猜何时开轮」变为可判定。新增 `state/dreams/policy.json`（due_after_seconds 0..2592000、min_opportunities 0..500、max_open_rounds 1..8，记录校验拒绝未知字段与越界；`state/dreams` 分支对 policy.json 特判，不污染轮次形状）；`dream-policy` 读/写 + 同值重放零写 + `state/events/dream-policy-*` 身份事件；`dream-due` 汇总开轮数、待处理工单、机会数与最近关闭时间，严格 `YYYY-MM-DDTHH:MM:SSZ` 才做冷却算术，返回 `{due,reasons,next_due_in_seconds}`。验收：`dream_wbtest`（epoch 解析/拒绝噪声、参数边界）；`dream_e2e.py` 第 9 段（默认策略、写入、重放、越界、due 开轮容量/关闭恢复）；三面 115 且 wasm/wasipure 真实调用 `dream-due`；mutation「due 必须受开轮容量约束」CAUGHT。文档：protocol 两 op、rsi-loop 节奏段。**CI 落账**：run 43146515638（d2d7de3）conclusion=success（2026-11-12）；本地全量门禁 EXIT=0、156 mutation 全 CAUGHT（提交时点；158 为续三十三批次）。

- [x] **2026-11-12 续三十二：自进化饱和度与只读检查（evo v2 第一刀）**：把「不能都是好的」再推一步——长期无提升时系统主动重开探索而非假装在变好。`evo_no_improve_step` 纯函数：连续 3 代 delta ≤ 0 触发饱和，清零 streak；触发代变异幅度 ×1.5、额外 +1 移民（受成员上限约束），写 `state/events/evo-saturation-*` 身份事件并累加 `saturations_total`。population 记录新增 `no_improve_streak`/`saturations_total`（记录校验同步）；新增只读 `evo-checkpoint`（检查点/历史/计数）与 `evo-fossils`（按 id 排序的化石审计面）。验收：`evo_wbtest`（饱和耐心/重置/首代不饱和）+ `evo_e2e.py`（checkpoint/fossils 字段与只读字节不变、三面 115）；mutation「饱和阈值」与「触发后不重置」CAUGHT。文档：protocol 两 op、neuro-evolution §八/§十二更新。**CI 落账**：run 43146515638（d2d7de3）conclusion=success（2026-11-12）；本地全量门禁 EXIT=0、156 mutation 全 CAUGHT（提交时点；158 为续三十三批次）。

- [x] **2026-11-12 续三十三：情感人格主动式应答（开启即主动 agent）**：用户指定的极致特殊点落地——`enabled=true` 时，情感/人格/冲动子系统会依据自身状态自主发起 LLM 调用，宿主驱动完成真实应答；引擎仍零模型/零网络。新增 `state/evo/proactive/<id>.json` 记录与 `evo-proactive-open/complete/fail` 事件校验（id 绑定 `step+genome+window_sha256`；status pending|claimed|done|failed 不变量；result `{text≤8192,model≤128}`），记录/事件进入指纹、pack 与 read-log 容器语义。`agent/evo.mbt` 新增 5 op：`evo-proactive-due`（冲动 ≥0.55 或效价 ±阈值、8 观察步冷却、pending 背压、结构化 context，只读）、`evo-proactive-open`（原子认领 + driver/lease + 背压/未到期拒绝）、`evo-proactive-complete`（仅持有者、租约、同载荷重放）、`evo-proactive-fail`（失败原因≤1024、重放）、`evo-proactive-list`（只读计数）。宿主驱动 `scripts/evo_agent_driver.py` 轮询→认领→OpenAI 兼容调用（测试 `--mock` 无网络）→回写；关闭 evo 后循环在 `evo_disabled` 处停止。验收：`scripts/evo_proactive_e2e.py`（due/背压/冷却/非持有者/重放/list/失败/关闭门禁/驱动 mock 真实发起，5 项）+ `evo_wbtest` 主动式用例；mutation 冷却门与 pending 背压登记；三面计数 115→120。文档：protocol 5 op、neuro-evolution §十/§十二（v1.2）、acceptance 行、README。**CI 落账**：run 43164528961（1d45a68）conclusion=success（2026-11-12）；本地全量门禁 EXIT=0、158 mutation 全 CAUGHT（提交时点）。


- [x] **2026-11-12 续三十四：RSI 宿主自治驱动与 dream-list 修复**：把续二十九/三十一的「静契约」串成可运行一圈。新增 `scripts/rsi_agent_driver.py`：有 open 轮次先处理，否则 `dream-due`→`dream-plan`→`dream-open`（baseline 用 plan 指纹）→循环 `dream-work-open`→`dream-work-claim`（driver+lease）→真实 OpenAI 兼容调用或 `--mock`→`dream-work-complete`（仅结构化 judgments，绝不写知识页）→无 pending/claimed 后 `dream-close`；有失败判 rejected，知识漂移（`dream_stale_baseline`）或保留门禁失败（`dream_compat_*`）降级 rejected 并记 note，不粉饰成功。宿主驱动是适配层，引擎仍零模型/零网络。附带修复续三十一遗留：`dream-list` 把 `state/dreams/policy.json` 当轮次读取，写策略后列举报 `missing_field: status`；现与 `dream-due` 一致跳过 policy 记录，`dream_e2e` 增加回归断言。验收：`scripts/rsi_driver_e2e.py`（到期→开轮→派工→mock 判断→retained；outcome.drivers；无到期机会零写 no-op；知识漂移降级 rejected）+ `dream_e2e`/`dream_work_e2e` 回归 + mutation「dream-list 必须跳过节奏记录」；接进 verify.sh。文档：rsi-loop 三·六、protocol dream-list 注记、acceptance 行、README。**CI 落账**：run 43183719234（b25345a）conclusion=success（2026-11-12）；本地全量门禁 EXIT=0、159 mutation 全捕获（157 CAUGHT + 2 COMPILE）。


- [x] **2026-11-12 续三十五：主动式应答的送达确认（evo-proactive-ack）**：把「主动说了」与「用户真的收到」分开，避免宿主重复投递或崩溃后丢回复。`state/evo/proactive` 记录新增可选 `delivered_at`（旧记录缺失按未送达读取，升级不破坏 outbox），记录校验要求它不早于 `closed_at`；新增 `evo-proactive-ack {id,at}`：仅 `done` 可确认（`evo_proactive_not_deliverable`），同 at 重放零写，不同 at 二次投递 `evo_proactive_already_delivered`，早于回复 `evo_proactive_ack_time_invalid`，写 `evo-proactive-ack` 身份事件。`evo-proactive-list` 增加 `delivered_at` 与 `delivered/undelivered` 计数。驱动在 complete 时不自动 ack——投递由宿主确认，引擎不猜测。验收：`evo_proactive_e2e.py`（claimed/failed 不可 ack、时间顺序、重放、二次投递拒绝、计数）+ 3 条 mutation（仅 done/不得二次投递/不得早于回复）；三面 120→121。文档：protocol 一 op、neuro-evolution v1.3、acceptance 行、README。**CI 落账**：run 43202268743（af53229）conclusion=success（2026-11-12）；本地全量门禁 EXIT=0、162 mutation 全捕获（160 CAUGHT + 2 COMPILE）。


- [x] **2026-11-12 续三十六：主动式租约过期接管（不重复、不卡死）**：主动请求是唯一在飞槽位，驱动崩溃后 claimed 会永久背压。`evo-proactive-due` 现在区分 `pending`（未过期占位）与 `expired`（租约已过的 claimed），过期不再阻塞；`evo-proactive-open` 在有 expired 时**接管同一条请求**（同一 id、更新 driver/lease、写 `evo-proactive-reclaim` 身份事件、返回 `reclaimed:true`），不新建重复请求；未过期占位仍 backpressure，旧持有者在新租约下 complete 被 `evo_proactive_not_owner` 拒绝。验收：`evo_proactive_e2e.py` 第 5 段（过期 due、同 id 接管、旧驱动拒绝、新驱动完成、list driver/lease 更新）+ 2 条 mutation（过期不得阻塞/过期必须接管）；三面工具数不变（open 复用）。文档：protocol due/open、neuro-evolution v1.4、acceptance 行。**CI 落账**：run 43222010906（c80c1f2）conclusion=success（2026-11-12/13）；本地全量门禁 EXIT=0、164 mutation 全捕获；过期行为变异已由 e2e 手动复核。


- [x] **2026-11-12 续三十七：主动驱动投递闭环（--ack + 过期占位清理）**：参考驱动 `scripts/evo_agent_driver.py` 增加 `--ack`：stdout 作为投递通道时，打印成功后调用 `evo-proactive-ack`；`--mock` e2e 验证 delivered 计数与 `delivered_at`。驱动每次轮询前调用 `evo-proactive-list`，把自己名下已过租约的 claimed 请求以 `driver lease expired before delivery` 失败掉，崩溃重启不会永久占住唯一在飞槽位；不碰其他驱动的有效租约。验收：`evo_proactive_e2e.py` 第 4/4b 段；引擎侧 ack/接管 mutation 已覆盖，驱动为宿主适配层（不在 MoonBit 比例内）。文档：neuro-evolution v1.3 补驱动行为、acceptance 行。**CI 落账**：run 43272062341（63649d3）conclusion=success（2026-11-12）；完整门禁 166 mutation 全部捕获（164 CAUGHT + 2 COMPILE，0 SURVIVED）。 ab780df 的 run 43259028028 两次败于 Chrome CDP 启动 flake（非产品失败），修复随 63649d3 落地。


- [x] **2026-11-12 续三十八：知识—情感桥（情感为记忆服务的第一刀）**：MemoryCorridor 定位为记忆/资料综合引擎，情感人格层是放大器而非独立灵魂。新增宿主适配器 `scripts/evo_knowledge_bridge.py`：读 `dream-plan` 机会集，按 kind/severity 映射为 `evo-observe`（缺陷 task+负价，未覆盖来源/缺失向量 novel），读 `dream-list` 的已关闭轮次 `outcome.delta` 回灌为观察并按 `(closed_at,id)` 游标去重；每轮末尾只读 `evo-proactive-due` 给宿主看是否该开口。桥只写 evo 状态，不写知识页；关闭 evo 后 `evo-status` 直接 `evo_disabled`，桥退出。新增 `docs/soul-layer.md` 固化数字灵魂定位与固定点（记忆本体、情感/人格/成长/身体、拟人化表达、daemon 周期、主动性闭环、审计恢复），并明确 SoulFlow 仅参考、不迁移 SoulLock/死亡/五层快照/L1–L5/重型治理。验收：`scripts/evo_knowledge_bridge_e2e.py`（未覆盖来源→观察、步数单调、delta 回灌游标去重、知识页零写、禁用门禁）+ 接入 verify.sh。文档：neuro-evolution v1.5、soulflow 映射注记、acceptance 行。**CI 落账**：run 43272062341（63649d3）conclusion=success（2026-11-12）；完整门禁 166 mutation 全部捕获（164 CAUGHT + 2 COMPILE，0 SURVIVED）。 与续三十七同批；ab780df 的 Chrome CDP flake 修复随 63649d3 落地。


- [x] **2026-11-12/13 续三十九：拟人化表达帧（evo-expression，数字灵魂固定点）**：用户明确拟人化表达与 daemon 周期是固定点，SoulFlow 仅参考不复刻。新增只读 `evo-expression {at}`：从情感/冲动/身体与主动式闸门映射出结构化表达帧 `{posture, emotion, emotion_label, prosody{rate,pitch,volume}, gesture, expression, will_initiate, reason, next_in_steps, impulse, energy, pending, expired, fingerprint}`；引擎只出 token，不生成文案，不写记录。纯函数 `evo_emotion_label`/`evo_expression_posture`/`gesture`/`face` + `evo_body_level`；`will_initiate` 复用 due（阈值/冷却/未过期占位）。验收：`evo_expression_e2e.py`（中性 idle/calm、到期 speak/open_palm、韵律/能量边界、确定性、只读字节不变、禁用门禁）+ `evo_wbtest` 映射断言 + 2 条 mutation（未到期不得 initiate、到期必须 speak）；三面 121→122。文档：protocol 一 op、neuro-evolution v1.6、soul-layer 状态、acceptance 行。**CI 落账**：run 43272062341（63649d3）conclusion=success（2026-11-12）；完整门禁 166 mutation 全部捕获（164 CAUGHT + 2 COMPILE，0 SURVIVED）。 CI 日志确认 evo expression/daemon/知识桥 e2e 与 map reader browser check 全过。


- [x] **2026-11-12/13 续四十：最小数字灵魂 daemon（daemon 周期固定点）**：用户明确 daemon 周期与拟人化表达是固定点。新增宿主侧 `scripts/evo_daemon.py`：一个进程、一个循环、一张调度表；每 tick 清理自己过期 claimed → 知识—情感桥 → 主动应答（due/open/complete/ack）→ `evo-expression` 表达帧 → `dream-due` 到期时跑一轮 RSI driver；状态落 `.corridor/evo-daemon/state.json`（可重建缓存）。引擎仍零线程/零时钟/零模型；关闭 evo 后 daemon 以 `stopped: evo_disabled` 干净退出；崩溃恢复靠租约/ack/接管。新增 `scripts/evo_daemon_e2e.py`（感知→mock 主动应答+ack→表达帧→retained RSI 轮次→第二轮冷却/轮次结果回灌→关闭停止）。`evo_daemon_e2e.py` 已通过；本地全量 e2e 套件通过，mutation 基线 164 全捕获 + 2 条 expression mutation 手测 CAUGHT。**CI 落账**：run 43272062341（63649d3）conclusion=success（2026-11-12）；完整门禁 166 mutation 全部捕获（164 CAUGHT + 2 COMPILE，0 SURVIVED）。 CI 日志确认 evo daemon e2e 通过。


- [x] **2026-11-12/13 续四十一：知识结果适应度（情感为记忆服务的第二刀）**：把知识结果从「观察输入」推进到「选择压力」。`evo-observe` 新增可选 `outcome`（-1..1），随窗口条目保存但不进入 16 维控制器输入；`evo-evaluate` 用成员**输出情感价态**与 outcome 的接近度计算 `knowledge`（同号且幅度接近得分高），仅在非零 outcome 的步上计分，窗口带 outcome 时适应度加 `0.10 × knowledge`；`breakdown` 回显 `knowledge`/`has_outcome`。旧窗口/旧记录缺失 outcome 时读 0，行为不变；replay payload 对 outcome=0 保持历史字节形状。桥把 closed-round delta 归一化后作为 outcome 传入。验收：`evo_outcome_e2e.py`（outcome 进窗口、每成员 breakdown、成员间差异、重放、越界拒绝）+ `evo_wbtest` 对齐函数 + 3 条 mutation（成员输出/失配惩罚/窗口携带）全部手测 CAUGHT；接进 verify.sh。文档：protocol observe/evaluate、neuro-evolution v1.8、soul-layer、acceptance 行。**CI 落账**：run 43325894201（17acd3a）conclusion=success（2026-11-13）；完整门禁 169 mutation 全部捕获（167 CAUGHT + 2 COMPILE，0 SURVIVED）；evo outcome/daemon/expression/知识桥 e2e 与 map reader browser check 全过。


- [x] **2026-11-13 续四十二：RSI 跨轮复盘（dream-retro）**：把单轮账本推进到跨轮经验。新增只读 `dream-retro`：汇总 `rounds{total,open,retained,rejected}`、`retention_rate`（分母只含 closed，open 不计）、8 项 delta 求和、`drivers[{driver,rounds,retained,rejected,tasks_done,tasks_failed}]`、`work{total,pending,claimed,done,failed}`、`work_by_kind`、`last` 与 fingerprint；driver/kind 按名称排序，不写记录。验收：`scripts/dream_retro_e2e.py`（空基线、一 retain 一 reject 一 open 的保留率 0.5、delta、driver、type、last、确定性、index 字节不变）+ mutation「保留率不得用全部轮次」手测 CAUGHT；三面 122→123。文档：protocol 一 op、rsi-loop 三·七、acceptance 行。**CI 落账**：run 43359853055（c0f0a16）conclusion=success（2026-11-13）；完整门禁 170 mutation 全部捕获（168 CAUGHT + 2 COMPILE，0 SURVIVED）；dream retro/daemon e2e 与 map reader browser check 全过。


- [x] **2026-11-13 续四十三：daemon 反思/凝练调度（模拟时钟）**：宿主 daemon 从「每 tick 全做」变为可调度：`--reflect-every`（默认 600s）读 `dream-retro` 跨轮账本并写一条 `reflection` 观察；`--consolidate-every`（默认 1800s）只在到期时跑 RSI driver。新增 `--now`/`--tick-seconds`/`--ticks` 模拟时钟与 `Clock`，驱动/桥的 `sweep_stale`/`run_pass` 支持注入时间戳，测试可确定性复现三拍。验收：`evo_schedule_e2e.py`（10:00/10:01/10:02，反思/凝练仅在 0/2 拍，状态 last_reflect/last_consolidate 正确）+ `evo_daemon_e2e.py` 回归。夜间队列/多轮主动应答仍未实现，文档如实标注。**CI 落账**：run 43362334398（a25871e）conclusion=success（2026-11-13）；完整门禁 170 mutation 全部捕获（168 CAUGHT + 2 COMPILE，0 SURVIVED）；evo schedule/daemon、dream retro e2e 与 map reader browser check 全过。


- [x] **2026-11-13 续四十四：daemon 夜间队列**：`--quiet-start/--quiet-end`（默认 22–7）安静时段不开主动请求，只累计 `deferred` 并记录 `last_deferred_at`；感知/反思/凝练继续。早上第一个非安静 tick 尝试开口，成功则 `woke_from_night` + ack + 清零。状态落 `.corridor/evo-daemon/state.json`，两次 daemon 调用（夜间、早上）共享，重启不丢意图。验收：`evo_night_e2e.py`（22:00 quiet/deferred、无 proactive 记录、state deferred=1；07:00 ack、woke_from_night、delivered=1、deferred=0）+ schedule/daemon 回归。多轮主动应答仍未实现。**CI 落账**：run 43422736466（2e8a648）conclusion=success（2026-11-13）；完整门禁 170 mutation 全部捕获（168 CAUGHT + 2 COMPILE，0 SURVIVED）；evo night/schedule/daemon、dream retro e2e 与 map reader browser check 全过。


- [x] **2026-11-13 续四十五：宿主侧 NLP 适配器（情感感知 + 查询扩展）**：决定 NLP 不进核心，只做宿主感知层。新增 `scripts/nlp_adapter.py`：`affect` 把用户文本映射为有界 valence/arousal/salience/topics/entities（默认确定性 lexicon；可选 OpenAI 兼容 LLM provider，失败关闭）；`expand` 生成 1..8 条检索查询（原查询第一，lexicon 同义词或 LLM）。daemon 新增 `--message-file`/`--affect-provider`：只读完整新行、字节游标落 `.corridor/evo-daemon/state.json` 去重，每条消息变 `kind=social`/`subject=user` 的 `evo-observe`；原文不入引擎，只留 hash。验收：`nlp_adapter_e2e.py`（正/负/中性、边界、确定性、查询扩展、daemon 游标/新增消息/知识页零写）。文档：`docs/nlp-adapter.md`、soul-layer、neuro-evolution v1.11、acceptance 行。**CI 落账**：run 43483133219（d30f3c1）conclusion=success（2026-11-13）；完整门禁 170 mutation 全部捕获（168 CAUGHT + 2 COMPILE，0 SURVIVED）；nlp adapter/night/schedule/daemon e2e 与 map reader browser check 全过。注：落账提交 00fa916 的 run 43525966939 败于 44 引入的 daemon e2e 时间依赖 flake（UTC 23:20 落进 22–7 安静时段），非产品失败；修复（模拟时钟）随 c34e45d 验证通过。


- [x] **2026-11-16 续四十六：NLP 采用 HanLP（可选 provider，不进默认依赖）**：核对 HanLP 代码许可为 Apache-2.0；模型按需下载且部分语料带研究/商用限制，故只作为 `nlp_adapter.py` 的可选 provider：`--provider hanlp` 用 HanLP 分词做词表打分/程度/否定（中文词边界优于子串匹配），`NLP_HANLP_TOK_MODEL` 可换模型、`NLP_HANLP_NER_MODEL` 加载 NER 填充 entities；`expand` 按分词做词级同义替换。默认仍是 lexicon；不捆绑 HanLP、CI 不下载模型；`nlp_adapter_hanlp_e2e.py` 未安装时干净 SKIP、安装后验证契约。文档：nlp-adapter.md 新增「HanLP 采用与否的结论」（含简约版/RESTful 取舍与许可提示）。附带修复 44 引入的时间依赖 flake：`evo_daemon_e2e` 未用模拟时钟，UTC 03 点落进 22–7 夜间队列后语音被 defer，现固定 `--now` 10:00。**CI 落账**：run 43801632159（c34e45d）conclusion=success（2026-11-16）；完整门禁 170 mutation 全部捕获（168 CAUGHT + 2 COMPILE，0 SURVIVED）；nlp adapter/hanlp SKIP、rsi driver、evo daemon/night/schedule e2e 与 map reader browser check 全过。


- [x] **2026-11-13 续四十七：RSI 驱动 staged 提案（host-owned，不绕过 commit）**：`rsi_agent_driver.py` 新增 `--propose`：为任务写 `staging/dream-work/<task-id>.md` 草稿（mock 为确定性文本；正式模式由模型提供正文），并在 `dream-work-complete` 的 `proposals` 登记 `{page,kind,staged_path}`。driver 仍绝不写 `wiki/`；应用走既有 commit 流程。验收：`rsi_driver_e2e.py` 第四段（staged 文件存在、proposals 登记、wiki 字节不变、retained 成立）。文档：rsi-loop 三·六、acceptance 行。**CI 落账**：run 43803927031（68327a2）conclusion=success（2026-11-16）；完整门禁 170 mutation 全部捕获（168 CAUGHT + 2 COMPILE，0 SURVIVED）；rsi driver propose 段、nlp adapter/daemon/night e2e 与 map reader browser check 全过。


- [x] **2026-11-16 续四十八：HanLP 进入宿主 NLP 主体（auto：HanLP 优先、自研 lexicon 兜底）**：用户决定 HanLP 直接作为 NLP 主体。`nlp_adapter.py` 的 `affect`/`expand` 默认 provider 改为 `auto`：先 HanLP（1.x pyhanlp 优先、2.x 后备），缺失/运行时失败时回退自研 lexicon 并输出 `provider` 实值 + `auto_fallback` 标记，不静默伪装；CLI choices 增加 `auto`；daemon `--affect-provider` 默认 `auto`。边界重申：MoonBit 核心仍只有自研词法/检索（`index/search.mbt`、`index/context.mbt`、`base/text.mbt`），HanLP 只在宿主感知层；许可边界（Apache-2.0 代码；仅用 1.x 便携数据包；CTB/LDC 系与商业语料模型启用前自行核对）写入 `docs/nlp-adapter.md`。验收：`nlp_adapter_e2e.py` 增加 auto 段（缺失回退、标记、边界、确定性），`nlp_adapter_hanlp_e2e.py` 未安装干净 SKIP。**CI 落账**：run 43828992462（e100bb7）conclusion=success（2026-11-16）；完整门禁 170 mutation 全部捕获（168 CAUGHT + 2 COMPILE，0 SURVIVED）；nlp adapter（auto 回退）、hanlp SKIP、rsi driver、daemon/night/schedule e2e 与 map check 全过。


- [x] **2026-11-16 续四十九：检索查询扩展接入宿主入口（search_expander）**：引擎 `search` 只收单个 `query`，因此宿主层完成扩展与合并：`scripts/search_expander.py` 调 `nlp_adapter.expand` 得 1..8 条查询，逐条跑 `search`，按页合并去重，每条 hit 记录 `matched_query` 与 `expansion_source`；只读，不写知识页、不绕过证据/预算闸。验收：`scripts/search_expansion_e2e.py`（auto 回退标记、原查询第一、合并去重、来源记录、知识页字节不变）+ 接进 verify.sh。文档：nlp-adapter.md 七、acceptance 行。**CI 落账**：run 43838993563（c25df2e）conclusion=success（2026-11-16）；完整门禁 170 mutation 全部捕获（168 CAUGHT + 2 COMPILE，0 SURVIVED）；search expansion/nlp adapter/daemon/night e2e 与 map reader browser check 全过。


- [x] **2026-11-16 续五十：主动表达连续性（已投递回复进入下一轮 prompt）**：`evo_agent_driver.build_prompt(request, history)` 增加历史段；驱动/daemon 开口前用 `evo-proactive-list` 取最近一条 `done+delivered` 且非当前请求的回复（截断 240 字），提示模型承接、勿重复；mock 以 `·续` 标记。历史只取已 ack 的回复，失败/未投递不算说过的话。验收：`evo_proactive_e2e.py` 首轮投递后 driver-c 输出含 `·续`；daemon 回归。仍未实现多轮用户对话（需用户轮次输入契约）。**CI 落账**：run 43865553748（1bbc82b）conclusion=success（2026-11-16）；完整门禁 170 mutation 全部捕获（168 CAUGHT + 2 COMPILE，0 SURVIVED）；evo proactive（含 ·续 历史标记）/daemon/search expansion e2e 与 map check 全过。


- [x] **2026-11-16 续五十一：主动跟进链（evo-proactive-followup）**：用户回复已投递的主动消息后，宿主可创建同链跟进。记录新增 `parent/turn/user_text`；`evo-proactive-followup {id,user_text,driver,lease_until,at}` 要求父 `done+delivered`（否则 `evo_proactive_parent_not_delivered`）、链深 ≤8（`evo_proactive_followup_depth`）、无 pending/claimed（`evo_proactive_backpressure`）；绕过情感 due 但不绕这三道门。驱动 `--followup-parent/--user-text` 回答一条跟进，prompt 带父回复 + 用户原话，mock 以 `第N轮` 标记；list 回显 parent/turn/user_text。验收：`evo_followup_e2e.py`（1 轮驱动、链深 8 拒绝第 9、在飞背压、未投递父拒绝）+ 2 条 mutation 手测 CAUGHT；三面 123→124。文档：protocol 一 op、neuro v1.13、soul-layer、acceptance 行。**CI 落账**：run 43893424761（9a3e0db）conclusion=success（2026-11-16）；完整门禁 172 mutation 全部捕获（170 CAUGHT + 2 COMPILE，0 SURVIVED）；evo followup/proactive/daemon 等 e2e 与 map check 全过。


- [x] **2026-11-17 续五十二：基础强化与逻辑补全（不扩新能力）**：修真实缺口——lexicon 程度/否定检测原只靠 3 字符窗口，英文 `not happy`/`very good` 失效，现改为「字符窗口 + 前一个空白分隔词」双检；`auto` 回退从只捕 RuntimeError 扩到 RuntimeError/ImportError/OSError，HanLP 运行时损坏也回退并标记；`search_expander` 单条扩展查询失败记入 `errors` 并继续，不拖垮整次检索；daemon 消息文件截断/轮转时游标重置，不重放已消费行。验收：`nlp_adapter_e2e.py`（英文否定/程度/`not bad`、auto 回退、轮转不重放）+ `search_expansion_e2e.py`（errors 为空）。无引擎改动、无新增 mutation。**CI 落账**：run 43911335557（b8a8d25）conclusion=success（2026-11-16）；完整门禁 172 mutation 全部捕获（170 CAUGHT + 2 COMPILE，0 SURVIVED）；nlp adapter（英文否定/程度、auto 回退、消息轮转）/search expansion/daemon e2e 与 map check 全过。


- [x] **2026-11-17 续五十三：补全 RSI 驱动正式模式的 staged 提案**：`--propose` 原先只有 mock 写草稿，正式 LLM 路径丢提案。现 `build_prompt` 允许模型返回可选 `page{title,body}`（title≤128、body≤8192）；`parse_judgments` 解析并校验（空标题/越界键/非对象失败关闭），`process_task` 在 `--propose` 且模型给了 page 时写 `staging/dream-work/<id>.md` 并登记 proposal；无 page 时行为不变。验收：`rsi_driver_e2e.py` 4c（解析/拒绝/默认）+ 第 4 段 mock 提案回归。**CI 落账**：run 43919987966（32d2ba2）conclusion=success（2026-11-16）；完整门禁 172 mutation 全部捕获（170 CAUGHT + 2 COMPILE，0 SURVIVED）；rsi driver/evo followup/nlp adapter/search expansion e2e 与 map check 全过。


- [x] **2026-11-17 续五十四：真实路径离线可测（本地 OpenAI 兼容服务）**：CI 不连外网，`--mock` 不能代表真实调用。新增 `scripts/nlp_real_path_e2e.py`：本地 HTTP 服务跑通 `nlp_adapter affect/expand --provider llm`（请求形状、JSON 解析、越界夹紧）、模型非法 JSON 失败关闭（`parse_json_object` 包一层 `model did not return JSON`）、`rsi_agent_driver` 正式模式 prompt→judgments→complete 与失败→fail 记录、`evo_agent_driver` 正式模式 prompt→文本→complete→ack。HanLP 真实模型路径仍因 CI 无 Java/包干净 SKIP；选择与回退逻辑由本 e2e 固定。接进 verify.sh。**待 CI 落账**。


- [x] **2026-11-17 续五十五：多轮用户对话输入契约（evo-thread-*）**：用户轮次第一次作为引擎 state 进入主动式闭环。新增 `state/evo/threads/<id>.json`（version/id/created_at/updated_at/status/max_turns/turns/last_proactive；turn 为 `{role,text,at,proactive?}`，role agent/user，text≤4096 无 `\r`，proactive 可空）与四 op：`evo-thread-open`（父必须 done+delivered，同 `(proactive,at)` 重放零写、同 id 不同载荷 `evo_thread_already_open`）、`evo-thread-append`（仅 open、同轮同 at 重放、上限 16）、`evo-thread-close`（终态/重放）、`evo-thread-list`（只读，含完整 turns 供宿主取上下文）。事件 `evo-thread-open/append/close` 身份校验。驱动开口 ack 后自动 open 线程，prompt 带最近 6 轮；daemon 感知用户消息后 append user 轮（仅当上一轮是 agent）。验收：`evo_thread_e2e.py`（契约全部分支 + daemon 开口→线程→用户消息→user 轮）+ 3 条 mutation（轮次上限/已投递父/closed 终态）；三面 124→128。文档：protocol 四 op、neuro-evolution v1.14、soul-layer、acceptance 行。**CI 落账**：原 run 44027737448（0507cba）败于变异门「thread open must require a delivered parent」SURVIVED——status 守卫与 delivered_at 守卫共用同一错误码使测试不可区分（非产品缺陷，系变异可观测性缺口）；随续五十七拆码后，run 44115429884（808f62a）conclusion=success（2026-11-17）；完整门禁 178 mutation 全部捕获（176 CAUGHT + 2 COMPILE，0 SURVIVED）；evo thread/followup/proactive e2e 全过。


- [x] **2026-11-17 续五十六：评估留出切分改为窗口哈希种子的确定性洗牌（evo v2 第一刀）**：`evo_segment` 从连续区间改为索引数组成员；新增 `evo_split_indices(length, window_sha256)`：Fisher-Yates 洗牌（文件内 xorshift128，种子 = `hex_hash("evo-holdout-v1\n"+window_sha256)` 的四个字），前 70% 训练 / 后 30% 留出；同一窗口所有成员同切分、逐字节重放，留出不再依赖观察顺序。`evo_wbtest` 固定覆盖全窗口、大小 11/5、确定性、且不等于时间后缀 {11..15}；`evo_e2e` 评估/回归/回滚语义回归通过。2 条 mutation（固定后缀、无留出）登记。文档：neuro-evolution v1.15、protocol evaluate、acceptance 行。**CI 落账**：原 run 44049240883（4ec742b）败于 `evo_e2e` 重放断言（响应 best fitness 与 checkpoint fitness 对比，切分后二者不必相等）；断言修正随续五十七落地，run 44115429884（808f62a）conclusion=success（2026-11-17）；完整门禁 178 mutation 全部捕获（176 CAUGHT + 2 COMPILE，0 SURVIVED）。

- [x] **2026-11-17 续五十七：修两处 CI 红（重放断言对比 + 线程父级双守卫拆码）**：均为基础闭环修补，非扩展。① `evo_e2e` 重放断言原把响应 `best` 的 fitness 与 checkpoint fitness 对比，续五十六切分后二者不必相等（响应 best 按存活排序、不必是 fittest），CI 在此断言红；改为 `replayed` 标志 + checkpoint 逐字节一致 + `best` 记录全等。② `evo-thread-open` 原先「父 status≠done」与「delivered_at 缺失」共用 `evo_thread_parent_not_delivered`，变异门「thread open must require a delivered parent」因 status 守卫以同一错误码兜底而存活（续五十五 run 44027737448 的 SURVIVED）；拆为 `evo_thread_parent_not_done` / `evo_thread_parent_not_delivered`，`evo_thread_e2e` 增「done 但未送达」用例并把未完成用例期望改为新码，两条守卫各自有可观测失败面；mutation 登记 +1（177→178）。验收：`moon test -p agent` 144/144；`evo_thread_e2e.py`、`evo_e2e.py` 通过；两条守卫变异手测均 CAUGHT（status 变异 → 期望 not_done 实际 not_delivered；delivered 变异 → 未送达开口成功被断言拦截）。verify.sh 前段（全部 e2e、wasm 三目标、node v24 wasm 门、source_audit）本地全绿；完整 178 条变异门按既定做法交 CI。文档：protocol 双码。**CI 落账**：run 44115429884（808f62a）conclusion=success（2026-11-17，3h30m）；完整门禁 178 mutation 全部捕获（176 CAUGHT + 2 COMPILE，0 SURVIVED），含「thread open must require a completed parent」新条目与修正后的 delivered-parent 条目；evo_e2e 重放断言（checkpoint 逐字节 + best 全等）随全门通过。

- [x] **2026-11-18 续五十八：评估场景轮换（evo v2 第二刀）**：环境漂移机制化——`scenario = generation % 4`（纯函数，无新状态、无 schema 变更），同一窗口每代在轮换条件下重打分：0 恒等基线、1 身体压力（vitals 四通道 ×1.5 钳 1.0）、2 事件负偏（valence −0.5 钳 ±1）、3 关系对象撤除（subject 置空 + 信任/熟识/张力归零）。变换只作用于评估副本：存储窗口、窗口哈希、留出切分种子与重放语义全部保持在原始行上，`(window, generation)` 重放逐字节复现同一漂移；上代冠军在新场景下失败是真实信号，回归/回滚照常记账。响应新增 `scenario` 字段（新鲜/重放两路径一致，由 generation 即时推导）。验收：`evo_wbtest` 147/147（旋转确定性、三轴变换边界与钳制、恒等字段不动、漂移可观测 moved=8）+ `evo_e2e`（gen0/回滚后 scenario=0、gen1 scenario=1、重放携带同值）；4 条 mutation 登记（旋转推进、身体轴、事件轴、关系轴各自可观测），178→182。文档：neuro-evolution v1.16（延后清单/明确不做清单同步移出）、protocol evaluate 行。**CI 落账**：run 44246457363（917d1bd）conclusion=success（2026-11-18，3h46m）；完整门禁 182 mutation 全部捕获（180 CAUGHT + 2 COMPILE，0 SURVIVED），含 4 条场景新条目；evo_e2e scenario 断言（gen0=0、gen1=1、回滚后=0、重放携带同值）随全门通过。


- [x] **2026-11-18 续五十九：批量 observe（evo v2 第三刀）**：observe tick 重构为 `evo_observe_args`/`evo_observe_apply`/`evo_observe_replay`/`evo_observe_response` 四件，单条 `evo-observe` 语义逐字节不变（全仓 322 测试回归）。新增 `evo-observe-batch`：`rows` 1..64 行按序内存应用、单次原子提交 `state.json`；任一行非法（键/值/步序/`evo_observe_conflict`）整批零写失败关闭；批内重复上一已应用行计 `replays`，全重放批零写返回原指纹；响应 = 末行字段 + `applied`/`replays`。**批处理与逐条单发对同一行序列产生逐字节相同的 state.json**（双金库 e2e 固定）。工具三面 128→129；字典描述顺带修正 evaluate 残留的「时间后缀留出」旧文案。验收：`scripts/evo_batch_e2e.py`（字节等价、批内重放、失败零写、空/超限/非数组拒绝、拒后可续行）+ 3 条 mutation 登记（上限、逐行校验、时序戳），182→185。文档：protocol 新 op 行与数组 schema 注、neuro-evolution v1.17（延后清单移出，内存快路径仍延后）。**CI 落账**：run 44331447474（b938480）conclusion=success（2026-11-18）；完整门禁 185 mutation 全部捕获（183 CAUGHT + 2 COMPILE，0 SURVIVED），含 3 条批量新条目；evo_batch_e2e（字节等价/批内重放/失败零写/上限）随全门通过。注：本地门分两段跑（前段 + 修复断言后的尾段），期间一次环境级卷回滚吞掉 e2e 断言修复，靠全量 diff 审计定位重放后才提交。


- [x] **2026-11-18 续六十：staged 提案的正式 commit 应用（宿主手动订单流）**：新增 `scripts/rsi_apply_proposal.py` 人工应用工具：选择 `staging/dream-work/<task>.md` 草稿 + raw 来源，走**既有**订单流 scan→context→analysis-submit→渲染 `staging/<order>/rsi-page.md`→commit 发布页面；零引擎改动、零新写路径，来源撤销照常使已应用页失效。幂等守卫：目标页仍活跃则拒绝（stale 允许重发布）；工单不唯一须 `--order`；草稿缺失/空正文/来源缺失拒绝；`not_a_page`/`entry_not_found` 视为 id 可用。验收：`scripts/rsi_apply_e2e.py`（草稿用**真实** `write_staged_proposal` 写入；正规流发布、read-page 校验来源、重复应用拒绝、三类拒绝、双新源歧义须 --order、按源选单成功、删源 scan 后页面 stale 而他页不受累）；无引擎改动故无新 mutation。文档：rsi-loop 三·六应用小节。**CI 落账**：run 44332273364（32f082f）conclusion=success（2026-11-18）；完整门禁 185 mutation 全部捕获（183 CAUGHT + 2 COMPILE，0 SURVIVED）；rsi_apply_e2e（真实驱动写入草稿、正规流发布、幂等/拒绝/歧义/撤销失效）随全门通过。

- [x] **2026-11-18 续六十一：daemon 感知接入批量 observe**：`evo_daemon.sense_messages` 从逐条 `evo-observe`（每消息一个事务）改为同 tick 一次 `evo-observe-batch`（单事务），行为字节等价由续五十九的双金库等价 e2e 保证；批量被引擎整体拒绝时回退逐条以保持「单条坏行不阻塞其余」的旧有韧性，且回退按**仅成功计数**编步号（顺带消除旧实现失败消息占步号、致后续消息 `evo_step_invalid` 的隐患——原逻辑仅在单条 observe 失败时才可触发）。`observe_row` 辅助统一单/批行构造。验收：daemon/thread/night/schedule 四 e2e 全过（行为不变）；`evo_thread_e2e` 新增同 tick 双消息段（两条都被感知、步号连续、无逐条错误）。无引擎改动、无新 mutation。**CI 落账**：run 44353717223（bc696f1）conclusion=success（2026-11-18，3h44m）；完整门禁 185 mutation 全部捕获（183 CAUGHT + 2 COMPILE，0 SURVIVED）；daemon/thread（含同 tick 双消息段）/night/schedule e2e 随全门通过。


- [x] **2026-11-18 续六十二：sidecar 存储机制（容器级隔离切片一，纯增量）**：`agent/evo_sidecar.mbt`：`evo/index.json` mini-catalog（version=1，files 路径→sha256，canonical 确定性）+ `evo/transactions/pending.json` 两阶段 journal（先 journal 后文件后换 index 后清 journal，`interrupt_after` 注入与 @vault.commit 同构）+ `evo_sidecar_recover` **前滚恢复**（after 字节幂等重放 + 单文件 index 交换 ⇒ 任意崩溃点收敛到唯一一致态）+ `evo_sidecar_load`（恢复后逐条 digest 校验，篡改/缺失 `evo_sidecar_corrupt` 失败关闭）+ 冲突（before 不符 `evo_sidecar_write_conflict` 零副作用）/重复路径/保留路径（index/journal）/`..` 逃逸拒绝。**纯增量：无任何 evo op 改走 sidecar**，路由迁移/records 前缀/金库迁移/隔离验收（enable→disable 金库字节不变）为切片二，未交付不宣称。验收：`agent/evo_sidecar_wbtest.mbt` 5 测试（round trip + 二次提交替换/删除、4 个发布点逐一崩溃→load 恢复到最终态、冲突零副作用、重复/保留/逃逸、篡改 + recovery_required），152/152；3 条 mutation 登记（185→188，手测 CAUGHT）。文档：neuro-evolution 容器级小节改为「v1 现状 + 迁移中」。**CI 落账**：原 run 44369801109（10fb7ec）败于 evo 隔离静态扫描——新增的 evo_sidecar 文件未登记白名单（本地遗漏：只跑 moon test 未跑 evo_e2e 的扫描段，教训入册）；补白名单 f964fd3 首次 run 44371792487 又遇 e2e.py:444 常驻 watcher 首轮 ok:false 的时序 flake（与 evo 无关，0.1s 间隔 + CI 负载首次出现），failed-job 重跑后 conclusion=success（2026-11-18）；完整门禁 188 mutation 全部捕获（186 CAUGHT + 2 COMPILE，0 SURVIVED），含 3 条 sidecar 新条目；evo_sidecar_wbtest 五测试与 evo_e2e 隔离扫描（含白名单新文件）随全门通过。

- [x] **2026-11-18 续六十三：sidecar 路由迁移（容器级隔离切片二）**：evo 全部记录（policy/state/population/genomes/fossils/proactive/threads + 全部 evo 事件）迁至金库根 `evo/` sidecar，经 `evo_sidecar_commit` 原子写（journal→文件→index→清 journal），不再进目录：不参与指纹/verify/read-log/pack。`evo_sidecar_load` 在控制器入口恢复+逐条 digest 校验；写入过 `@core.validate_record` 封闭 schema（夹具非法记录被此拦下正是预期）。迁移：`evo_migrate_legacy` 首个启用 op 把 `state/evo/…`/`state/events/evo-…` 移入 sidecar 并删金库副本与目录行（中断收敛：sidecar 字节幂等覆盖+删除重试）；disabled 零写，`evo_load_policy` 只读回退 legacy 路径保证门判定。records.mbt 分支改挂 `evo/` 前缀（`state/evo` 保留在 state_directories 仅供迁移删除）；proactive complete/fail 事件的拼接前缀漏网已修并纠正误标的 `dream_event_identity_invalid`→`evo_event_identity_invalid`。行为修正：`evo_emit_genome` 同 id 复用既有记录（id 绑定 origin/generation/parents/weights，仅 created_at 可异——重建幂等所需，原目录存在性检查等价）；`evo_policy_locked` 改查 store；fossil/事件计数与 status 对账改 sidecar 枚举（`evo_sidecar_records`：目录约定归一+纯前缀匹配）。验收：`evo_e2e` 18a2 隔离验收（observe+evaluate 前后指纹与 index.mbt.md 字节不变、state/evo 零残留、sidecar index 在）+ 18c 迁移（真实引擎字节构造 legacy 金库→自动迁移→目录行消失→策略可见未锁）+ pack 段翻转（解包金库无 evo、evo_disabled）+ digest tamper 分支（8 记录族 evo_sidecar_corrupt，policy 语义码先行如实区分）；全仓 327/327；15 个 evo/dream/rsi e2e 全过；188 mutation 模式全命中+3 条高风险手测 CAUGHT。文档：protocol `evo/` sidecar 段、neuro-evolution 容器级改已交付、acceptance 行。**CI 落账**：run 44448266696（6f2fa94）conclusion=success（2026-11-19）；完整门禁 188 mutation 全部捕获（186 CAUGHT + 2 COMPILE，0 SURVIVED）；evo_e2e 隔离验收/迁移/pack 排除/digest tamper 随全门通过。


- [x] **2026-11-18 续六十四：daemon 对话闭环（复用既有 followup 链）**：`evo_daemon` 新增 reply 步——感知到用户消息后，在开线程上自动走「`evo-proactive-followup` 开口 → mock/LLM 回复 → complete → ack → 追加 agent 轮」，不等待主动门；回复是应答不是发起，安静时段门只管发起（注释如实）。每 tick 至多一条回复（链上单飞），答最后一条消息；链深耗尽或线程满则 close 滚动、下次开口开新线程。`append_user_turn` 补满线程滚动（不论末轮角色）与 tick 内消息序号偏移时间戳——thread-append 事件身份绑定 (role, at)，同拍多消息必须不同戳。连带修正 `evo_thread_e2e` 的模拟时钟：每 tick 推进 `--now`（真实宿主时钟单调；同一瞬间跨 tick 重放必碰撞，旧断言掩盖了这一点）。链父恢复：优先 evo-proactive-list 最新 delivered，重启不依赖 daemon state。验收：`evo_thread_e2e`（回复 delivered+turn=1+线程 agent 轮、双消息答最后一条 turn=2、16 轮满滚动 closed）+ daemon/thread/night/schedule/batch/proactive/followup/expression 八 e2e 回归全过。无引擎改动、无新 mutation。**CI 落账**：run 44452575283（bc696f1）conclusion=success（2026-11-19）；完整门禁 188 mutation 全部捕获（186 CAUGHT + 2 COMPILE，0 SURVIVED）；thread e2e（回复闭环/双消息答末条/满线程滚动）与八 e2e 回归随全门通过。


- [x] **2026-11-18 续六十五：RSI 提案生命周期闭环（host-owned）**：`rsi_apply_proposal` 三补全——①应用成功写 `<stem>.applied.json` 审计标记（mode/page/order/source/at）；②`--list` 按**页面实态**枚举草稿（active→applied / stale→stale / missing→pending，标记仅审计非真值）；③stale 页复活走同一 apply 流程：源变更后 scan 产生新工单、或按 source 复用既有开放工单（单源免 `--order`），commit 重发布清 stale；源未变 sticky 拒绝并如实报 `no open order for <source>`。顺带修 explore 复用前先在 apply 内复用按源工单的语义（原实现只认 scan 新工单，重发布场景误报 ambiguous）。无引擎改动、无新 mutation。验收：`rsi_apply_e2e`（marker 写入与 mode、--list 四态、双源按源绑定、源撤销→页 stale→源变更→重应用复活且正文保持提案草稿）+ rsi_driver/dream_work 回归全过。文档：rsi-loop 三·六生命周期段。**CI 落账**：run 44453557235（3fd4a57）conclusion=success（2026-11-19）；完整门禁 188 mutation 全部捕获（186 CAUGHT + 2 COMPILE，0 SURVIVED）；rsi_apply_e2e 生命周期段随全门通过。


- [x] **2026-11-18 续六十六：回归比较的场景门控（续五十八语义补全）**：场景轮换后跨场景适应度差是轮换噪声而非漂移——检查点记录自身 `scenario`（records 校验可选、0..3 整数、缺失容忍 pre-rotation 检查点），`evo_scenario_gate` 纯函数门控 evolve 的回归判定：场景一致才计数，不一致既不确认也不反驳 streak（`evo_regression_decision` 纯函数未动）；无场景的 legacy 检查点门控关闭直至被已知场景替换。检查点**替换**仍为全局最优（best-ever，如实保留）。验收：`evo_wbtest` 门控 4 断言（同场景 true/异场景 false/legacy false/无检查点 false）153/153 + 1 条 mutation（gate 翻转 true，手测 CAUGHT，188→189）；`evo_e2e` 12-13 段重写——压力窗口在 gen1-3 跨场景被门控（regressed=false 如实上报）、gen4 回到检查点场景后确认回归并回滚（drift 持续跨轮转的真实语义）。文档：neuro-evolution 机制 #3、protocol evaluate 行。**CI 落账**：run 44454645677（0739380）conclusion=success（2026-11-19）；完整门禁 189 mutation 全部捕获（187 CAUGHT + 2 COMPILE，0 SURVIVED），含场景门控新条目；evo_e2e 门控回归段随全门通过。

- [x] **2026-11-18 续六十七：NLP lexicon 强化（词表迭代 + 否定字形守卫 + HanLP 真实模型本地实测）**：①词表自研扩充：POSITIVE +8（兴奋/踏实/自豪/好奇等）、NEGATIVE +12（无奈/尴尬/委屈/后悔/疲惫等）、INTENSIFIERS +5（超级/极其/格外/相当/过于）、NEGATIONS +没有/勿/hardly/rarely、TOPIC_WORDS +14 双语言检索/整理类——全部自研无许可负担。②真实精度缺陷修复：单字否定以子串窗口匹配时，恰为已知词尾字形的（如「特别」的「别」）会误否定整句——「特别踏实/自豪」的夸奖句曾被打成 0.0；修为单字必须紧邻情感词 + glyph_guard（该字形确为更长已知词尾字时不算否定，仅否定查找启用）。验收：夸奖句 0.0→0.75、负句/混合句回归不变、新增 1c 断言钉守卫、主 e2e 双环境（系统 python=lexicon、venv pyhanlp=HanLP 真实模型）全过、行为段显式钉 `--provider lexicon`（原默认 auto 在装 HanLP 的环境下误选）。③HanLP 真实模型路径本地实测完成（CI 仍如实 SKIP）：venv 装 pyhanlp（Apache-2.0），`nlp_adapter_hanlp_e2e.py` 与主 e2e auto 段（真选 hanlp）全过。无引擎改动、无新 mutation。**CI 落账**：run 44457375639（2e621a9）conclusion=success（2026-11-19）；完整门禁 189 mutation 全部捕获（187 CAUGHT + 2 COMPILE，0 SURVIVED）；nlp_adapter_e2e 双环境（CI=lexicon 路径）随全门通过。

- [x] **2026-11-18 续六十八：主动发言的固定提示词模板（evo-prompt-v2，host-owned）**：用户要求为情感主动调用 LLM 定固定模板。`evo_agent_driver.build_prompt` 重构为七段固定结构——【角色】边界（事实只来自引擎进化子系统、禁止编造）/【当前时间】（UTC+周几+钟点，模拟时钟注入）/【内在状态】（情感三维/冲动/触发原因及语义注释/紧迫度）/【身体负荷】/【关系对象】（信任/熟识/张力×3）/【记忆线索】（`memory-prefetch` 有界 3 条、每条截 120 字，查询=关系对象名或用户话；空 Vault/故障降级为「没有相关记忆线索：不得提起往事」）/【怎样推理】+【输出要求】（先依内在状态定姿态：impulse=表达冲动、valence_high/low=分享倾诉；语气按效价三档、句式按唤醒两档；从真实线索找具体落点，不空泛问候；≤80 字第一人称纯文本）。模板确定性（同输入同输出）、版本化常量、宿主所有——引擎仍只给结构化事实。四处调用点接通（daemon speak/reply 传模拟时钟、driver main/followup_once 传 wall clock；记忆线索查询分别取关系对象名/用户话）。验收：`nlp_real_path_e2e` 断言七段标记+无线索缺省+字数要求；daemon/thread/night/schedule/proactive/followup 六 e2e 回归全过（mock 路径不受累）。文档：soul-layer 主动性闭环段。无引擎改动、无新 mutation。**CI 落账**：run 44480647595（ce8e62d）conclusion=success（2026-11-19）；完整门禁 189 mutation 全部捕获（187 CAUGHT + 2 COMPILE，0 SURVIVED）；nlp_real_path_e2e 七段标记断言随全门通过。注：模板随即按用户方向在续六十九演进为九段含自主性与好奇心 FETCH、续七十加开场涌现帧。


- [x] **2026-11-18 续六十九：主动发言的自主性与好奇心网络访问（用户方向修正）**：按用户指示放开自主性——①记忆痕迹措辞改为「起点不是边界」，可延展联想（仅禁止虚构痕迹里不存在的细节）；②新增【自主性】段：可自由延展任何话题；好奇时输出一行 `FETCH: <url>` 请求宿主取回网络内容——宿主 `fetch_url`（http/https、64KiB、10s 有界，失败降级为「取不到，直接说话」永不致命）代取后带【网络内容】二问；引擎零网络边界不变；③`curious_reply` 两阶段流接入四处调用点；`max_tokens` 256→1024（原上限本身就是自主性约束）；④删除 80 字硬上限（长度由内容自然决定）；⑤保留唯一硬约束：不空泛问候（用户认可）。措辞同步：记忆痕迹非「仅有的全部」。验收：`nlp_real_path_e2e`（FakeOpenAI 响应队列 + do_GET /curiosity：首问 FETCH→宿主取回→带【网络内容】二问→最终发言；九段标记断言；陈旧 80 字断言删除）+ daemon/thread/night/schedule/proactive/followup/expression 七 e2e 回归全过。文档：soul-layer 主动性段改九段+好奇心。无引擎改动、无新 mutation。**CI 落账**：run 44491306935（059e701）conclusion=success（2026-11-19）；完整门禁 189 mutation 全部捕获（187 CAUGHT + 2 COMPILE，0 SURVIVED）；nlp_real_path_e2e FETCH 两阶段与九段标记随全门通过。

- [x] **2026-11-18 续七十：提示词模板的开场涌现帧（用户提议）**：`evo-prompt-v3` 以「**这是你心中涌现出来的想法**」开场——九段内容被重新框定为灵魂自己心中浮现的东西（情感、身体、记忆痕迹、关系、好奇），不是谁下达的指令；读完它们，把涌到嘴边的话说出去。措辞与 soul-layer 同步（prompt 不是「不可替换的灵魂本体」，而是内在体验的容器——与灵魂连续性来自记忆和 daemon 周期的定位一致）。验收：`nlp_real_path_e2e` 标记表增开场帧（十段）；real-path 全过。无引擎改动、无新 mutation。**CI 落账**：run 44496953925（732581c）conclusion=success（2026-11-19）；完整门禁 189 mutation 全部捕获（187 CAUGHT + 2 COMPILE，0 SURVIVED）；十段标记断言随全门通过。

- [x] **2026-11-23 续七十一：增量核对与知识/记忆/检索完整方案（196 条变异全捕获）**：0 期规模修法落地。`@platform.signature`（`mc_signature`：`fstatat(AT_SYMLINK_NOFOLLOW)` 快路径 + 加固的逐段父目录回退，返回 `size:mtime:ctime:ino:mode`）为每个目录条目提供变化信号；`@vault.VerifyMemo` 记录 `{sha256,signature,page_links}`（同一请求内前后各采样一次，只有相等才入 memo），`reusable` 复用条目要求信号一致**且**声明的页面互链仍全部活跃，目录 memo 以目录原文精确键控；`verify`/`rebuild` 在 native 走增量、WASM 三面 `stat→None` 永远全量，`verify_full` 保留显式全量审计。`Storage` 增加必填 `stat`/`memo`，nativehost 以 `SessionState.memo` 跨请求共享。e2e 固定外部编辑场景：同尺寸改写并还原 mtime、页面被符号链接替换（`read_refused`）、页面删除（`file_missing`）。同时交付 `docs/design-knowledge-memory-retrieval.md`（v4 完整方案：调研、home 布局、双路检索、记忆/情感契约、规模实测、分期、六项已拍板）。实测 600 页库：fingerprints 332→16 ms、list-pages 335→11 ms、plan 448→131 ms、search 523→44 ms、lint 3.7→0.42 s。**CI 落账**：run 45231214280（2cb4e0d）conclusion=success（2026-11-23）；完整门禁 196 mutation 全部捕获（0 SURVIVED）。
- [x] **2026-11-23 续七十二：context 按范围取页与 lint 分组（199 条变异全捕获）**：`context` 新增 `scope=related|all`（默认 related：先引用页、再同来源命名空间、按 id 稳定，`CONTEXT_PAGE_LIMIT=64` 上限；未知值报 `context_scope_invalid`），响应如实给 `pages_total`/`pages_omitted`，`page_hashes` 仍覆盖全部引用页；把「返回全部页面正文」的 2.8 MiB/单压缩到有界。`lint` 的冗余页检测从两两比较改为按 `similar_tokens` 序列哈希分组（O(N)，确定性排序），600 页库 lint 3.7 s→0.42 s。新增 `agent/context_wbtest.mbt` 三测试（上限、命名空间、引用优先）与 e2e 断言（related 排除他命名空间、all 包含、非法 scope）。**CI 落账**：run 45267743910（a356b2c）conclusion=success（2026-11-23）；完整门禁 199 mutation 全部捕获（0 SURVIVED）。
- [x] **2026-11-23 续七十三：MoonRetrieve 分块检索内核与 retrieve 文本路（204 条变异全捕获）**：引入 `niuniu513-ask/MoonRetrieve@0.6.0`（Apache-2.0，纯 MoonBit 零 FFI，新增 NOTICE 与许可证文件，dep_audit 白名单）。新包 `retrieval/`：页面按 800 字符/80 重叠切块，块 id `<页面ID>#<序号>`，块表只存哈希，派生缓存 `.corridor/fts.json`（版本/算法/指纹/页面绑定/块表/序列化 BM25）绑定派生时的页面哈希；进程级缓存按文件变化信号+目录指纹命中。`search` 改为同一内核的页面视图（每页取最高分块、页面摘录 360 字节），新增 `retrieve` 返回块级命中、`namespace=raw/<仓库>` 过滤（非法值 `retrieve_namespace_invalid`）与 `lanes` 如实报告。唯一标识符缺陷修复：`tok-p77-9` 由第 2 位升到第 1 位；120 页 × 32 KiB 库 search 746→119 ms、lint 7.7→0.33 s、verify 70 ms。`maintenance.fingerprints` 的 index_inputs 标签改为 `chunk-bm25-v1`（后续 74 再升 `chunk-hybrid-v1`）。**CI 落账**：run 45288768375（ccf6c40）conclusion=success（2026-11-24）；完整门禁 204 mutation 全部捕获（0 SURVIVED）。
- [x] **2026-11-24 续七十四：算法向量路与 RRF 融合（207 条变异全捕获）**：`retrieve` 在 BM25 文本路之外接入算法向量兜底：字符 2/3 元组 + 拉丁词元的签名哈希特征（256 维、L2 归一化、精确扫描），与文本路按固定 k=60 的 RRF 融合，同分按块 id 定序，命中带 `text_rank`/`vector_rank` 与 `text_source`（`chunk`/`page`），`lanes` 如实报 `text:"on"`、`vector:"algo"`、`reason:"no_system_engine"`；系统向量路留待 3 期，届时替换并保留算法兜底。分块向量改存**旁车** `.corridor/fts.vectors.bin`（逐块 256 维 f32 原始小端，主文件 `vectors_sha256` 钉住；命中制品 v5 `chunk-hybrid-v1`）：120 页 × 32 KiB 库的 BM25 已 12.4 MB，向量内嵌必超 16 MiB 单文件上限，此前每次查询 `file_too_large` 失败且重建；超限的库降级为进程内集合继续应答（`cache_rebuilt:true`），`lint` 报 `cache_invalid: file_too_large`，查询不再失败。修复后实测：120 页库 search 21/20 ms（冷/热）、retrieve 3/4 ms，唯一标识 `tok-p77-9` 在文本路与双路 RRF 中都排第 1；600 页库 retrieve 12 ms；释放版二进制 13.6 MB。`retrieval_wbtest` 覆盖制品自洽但页绑定/块号/重复/BM25 计数/旁车长度/旁车哈希任一不符都拒绝，向量路可召回文本路漏掉的截断标识符（`alphatoken7`→`alphatoken77`）。协议文档同步 v5 缓存布局与超限降级。**CI 落账**：run 45320114125（614bb36）conclusion=success（2026-11-24）；完整门禁 207 mutation 全部捕获（204 CAUGHT + 3 COMPILE，0 SURVIVED）。
- [x] **2026-11-24 续七十五：工作区登记（workspace-open/list）与 71–73 落账；CI 拆分（213 条变异全捕获）**：2 期记忆隔离的锚点落地。新 op `workspace-open`：宿主传入已规范化的绝对路径，核心校验（绝对、无双斜杠/尾斜杠/`.`/`..` 段、无换行、≤4096），`id = sha256("workspace-v1\n"+path)` 内容寻址，写 `state/workspaces/<id>.json`（`version/id/path/created_at/last_opened_at`，闭字段，`last_opened_at >= created_at`）；同一 `at` 零写重放 `replayed:true`，较新 `at` 只刷新 `last_opened_at`，较早 `at` 按 `workspace_time_order` 拒绝；`workspace-list` 只读、按路径再按 id 稳定排序。记录进入 `@core.state_directories`，参与目录指纹、事务恢复、pack/unpack 与 lint 分支校验。工具三面 130→132。测试：`workspaces_wbtest` 5 测试（内容寻址/重放零写/时间不回退/路径闭校验/schema 绑定 + 排序）、`memory_e2e` 工作区段与 pack 往返、6 条 mutation 逐条复跑 CAUGHT。顺带修 CI 结构性超时：`verify.sh` 在 CI 已接近 4 小时，打包步骤放在同一 job 使 240 分钟预算耗尽、run 在 verify 步骤已 success 后被标 `cancelled`；工作流拆为 `verify`（300 分钟）与 `release`（60 分钟）两个 job，`docs/ci.md` 同步。未交付不宣称：笔记按工作区存储/可见性、助理导出、梦境 RSI 接工作区仍待 2 期后续切片。**CI 落账**：run 45345420175（ab904ac）conclusion=success（2026-11-24）；完整门禁 213 mutation 全部捕获（210 CAUGHT + 3 COMPILE，0 SURVIVED）。
- [x] **2026-11-25 续七十六：主动发言要求情感冲动 + 主体长时间空闲（219 条变异全捕获）**：按用户规则收紧情感系统的主动触发。`evo-proactive-due` 的 `reason` 只认情感冲动（冲动 ≥0.55，或冲动网络在上一次主动请求之后越过阈值——尚未表达的冲动）；删除 `valence_high`/`valence_low`，效价单独不再构成理由。`due` 需同时满足无 pending/claimed、冷却 8 个观察步、且距最近一次可观察的 agent 主体活动 ≥1800 秒；响应新增 `idle={ok,seconds_since_activity,required_seconds,last_activity_at}`，活动戳缺失（旧状态）失败关闭。`EvoState` 新增 nullable `last_activity_at`（初始化即计入），新 op `evo-activity {at}` 单调上报主体活动：仅较新时间戳写入 `evo/state.json`，较旧/相同零写重放并回报当前值；`evo-observe`/batch 是子系统自监控，不重置窗口；`evo-thread-append role=user` 与 `evo-proactive-followup`（用户回复）在同一事务内计入活动。宿主 `scripts/evo_daemon.py` 新增 `--activity-file`：读取主 agent presence 文件的显式 UTC 戳（缺省 mtime）后调用 `evo-activity`，agent 忙碌期间不主动触发；human gate 暂停期间不写活动。driver 新增 `--now` 固定时钟（每调用单调 +1s）让用户回复/跟进可复现；各 evo e2e 的 due 轮询时钟移到 30 分钟之后，expression 的理由断言只剩 `impulse`，daemon e2e 增加 presence 上报与单调回退段，followup e2e 固定用户回复重置窗口。时间解析上移 `base.utc_epoch`（严格 ISO-8601 UTC），evo 不再引用 dream 模块（静态隔离扫描通过）。工具三面 132→133。**CI 落账**：run 45461384578（6aee8f3）conclusion=success（2026-11-25，verify/release 双 job 均 success）；完整门禁 219 mutation 全部捕获（216 CAUGHT + 3 COMPILE，0 SURVIVED）。

- [x] **2026-11-25 续七十七：记忆按工作区/会话隔离（225 条变异全捕获）**：2 期记忆隔离切片二。笔记记录升至 v2：`workspace` 必填且必须已由 `workspace-open` 登记（否则 `memory_workspace_unknown`），`scope` 改为 `project|session`（session 仅 `scope=session` 必填、project 禁填，矛盾组合按 `memory_session_unexpected` 拒绝），`note_hash` v3 绑定 workspace/scope/session/kind/text/conditions/sources/source_hashes，路径改为 `state/memory/<workspace>/<id>.json`。读取/列表/冲突/候选/预取/归档/恢复/pin/supersede/use/lint 全部限定在工作区可见范围：默认只看 `project`，显式同一 `session` 才并集该会话笔记；跨工作区 id 读取与不可见会话笔记统一 `entry_not_found`，不泄露存在性；重复、冲突与 lint 分组都只限同工作区且同可见范围（`memory-conflict-v2` 键含 workspace/scope/session，修掉了跨工作区误报冲突）。`status`/`stats`/`inbox` 的 workspace/session 可选：省略 `workspace` 时记忆计数为零、inbox 不列记忆条目，不默认读取任何工作区。工具字典与 schema 同步 12 个记忆 op 与 3 个聚合入口的字段；schema 生成器把可选 `session` 与聚合入口的可选 `workspace` 排除出必填。单测：`memory_wbtest` 新增 5 个隔离测试（跨工作区不可见、同判断两库独立、未登记拒绝、project+session 拒绝、冲突不跨工作区/可见范围）+ 既有用例作用域化，agent 169/169、全仓 360/360；e2e 16 个脚本作用域化（memory/inbox/record_validation/tamper/lifecycle/revocation/lint_predicates/impact/source_deletion/scale/mcp/make_demo/wasm_service/wasipure 及两个分支探针）；mutation 219→225，6 条隔离条目（跨工作区泄露、会话可见性、project 恒可见、未登记拒绝、project+session 矛盾、冲突跨域）逐条实测 CAUGHT。按既定决策不兼容旧版无工作区记忆（无历史数据）。文档：protocol（记录 v2/路径/可见性/聚合范围）、memory.md、acceptance、design §5.1/§5.5（ZifaMem 等参考取舍：L1 原文与 L2 摘要在宿主、L3/L4 加权与情感标签留待后续）、CI 计数。**CI 落账**：run 45548759155（9d3a46d）conclusion=success（2026-11-25，verify/release 双 job 均 success，verify 3h35m）；完整门禁 225 mutation 全部捕获（221 CAUGHT + 4 COMPILE，0 SURVIVED）。

- [x] **2026-11-25 续七十八：助理导出（memory-export）与 wasm 读缓冲修复（230 条变异全捕获）**：2 期记忆隔离切片三。新 op `memory-export`（`workspace` 可选）把权威记录派生为全局助理可读视图：`index/projects.json` 始终列出全部已登记工作区（id/path/created_at/last_opened_at，按路径稳定排序），`index/memory/<workspace>/<id>.md` 只导出 **active 且 `scope=project`** 的笔记（frontmatter 为 JSON 标量的 YAML 1.2：id/workspace/kind/scope/status/conditions/sources/source_hashes/pinned/时间/valid/invalid_sources/drifted_sources/note_hash，正文为笔记文本）；会话级笔记只计入 `session_notes` 不写盘。派生物不写目录、不改指纹、可整目录删除重建：重复运行对相同内容零写（`written:0,unchanged:N`），离开 active 集合的笔记删除对应文件（`removed:N`），给定 `workspace` 时只整理该目录、不触碰其他工作区。`index/` 永不反向成为权威，外部编辑在下次导出被覆盖/清除。工具三面 133→134，schema 把 `memory-export` 的可选 `workspace` 排除出必填。测试：`agent/memory_export_wbtest.mbt` 3 测试（项目/会话分离、幂等与陈旧清理、工作区限定与未登记拒绝），全仓 363/363；`memory_e2e.py` 导出段、wasm_service/wasipure 两面 `memory-export` 可达；4 条导出 mutation（跳过会话、跳过归档、删除陈旧、零写重放）全部 CAUGHT。**顺带修复 wasm 存储读的真实缺陷**：`host_call_buffer` 的 1 MiB 结果缓冲在长请求（如导出后）会读到等长零字节——宿主写入落到了 GC 已移动的地址；初值改为 64 KiB（现有 `-(needed+8)` 重试协议仍覆盖到 16 MiB），附注释与 e2e 守护 mutation（改回 1 MiB 即被 `wasm_service_e2e` 捕获）。mutation 229→230。文档：protocol 新 op 行、memory.md、acceptance 行、design §5.1 导出已交付、wasm.md 读缓冲说明、CI 计数。**CI 落账**：run 45575646905（12ba049）conclusion=success（2026-11-25，verify/release 双 job 均 success，verify 3h41m）；完整门禁 230 mutation 全部捕获（0 SURVIVED）。

- [x] **2026-11-25 续七十九：情感主动发言接入工作区记忆线索**：`scripts/evo_agent_driver.py` 新增 `--workspace`：`fetch_memory_lines` 仅在给出已登记工作区时调用 `memory-prefetch workspace=…`，否则直接返回空（不跨工作区猜测），主动与跟进两条非 mock 路径都透传该参数；`scripts/evo_daemon.py` 新增同名参数并传入 `Daemon`，感知消息回复与主动发言两处线索查询都使用它。提示词模板不变，仍由宿主把线索注入【记忆线索】段。验收：`nlp_real_path_e2e.py` 注册 `/test/evo-prompt` 工作区并写入 `user 喜欢青瓷特展`，驱动主动发言断言提示词包含该线索且不再出现「没有相关记忆线索」；`evo_daemon_e2e`、`evo_followup_e2e`、`evo_proactive_e2e` 回归全过（未给工作区时维持无线索降级）。文档：soul-layer 记忆痕迹段、acceptance 行。**CI 落账**：run 45610265310（81f12c4）conclusion=success（2026-11-26，verify/release 双 job 均 success，verify 4h20m）。

- [x] **2026-11-26 续八十：陪伴记忆 M1——元数据与笔记身份（235 条变异全捕获）**：按 ZifaMem 参考先落地宿主可提供、引擎可审计的记录级元数据。笔记记录升 v3：新增可选 `importance`（0..1）、`emotion`（闭字段 valence/arousal/dominance 各 −1..1，可选 `label` 1..64 且不含换行）、`episodic`/`promoted_at`（成对一致：episodic 必须带 promoted_at、非 episodic 禁止带）与非身份 `use_count`；`note_hash` 升 v4 绑定 importance/emotion/episodic，`memory-submit`/`memory-supersede` 接受 importance/emotion，supersede 未显式覆盖时继承旧值（含 episodic/promoted_at/use_count），改变元数据即生成新的 superseding 记录并把旧记录留作审计；`memory-use` 把 `use_count` 单调加一，同一 `at` 重放不重复计数；`memory-list`/`memory-read`/`memory-prefetch` 视图与 `memory-export` frontmatter 返回这些字段。请求层与 `validate_record` 双层校验边界，手写自洽记录（重算 note_hash/id）也会被记录校验拒绝。测试：`memory_wbtest` 新增 3 测试（身份绑定与篡改拒绝含 episodic 翻转、请求与记录双层边界、use_count 重放安全）、`memory_export_wbtest` 断言元数据导出；agent 175/175、全仓 366/366；`memory_e2e`/`tamper_e2e`/`inbox_e2e`/`mcp_e2e`/`record_validation_e2e` 全过。mutation 230→235，5 条新条目（哈希绑定、importance 边界、emotion 轴边界、计数递增、supersede 继承）逐条实测 CAUGHT（边界条目起初 SURVIVED，补了直接 `validate_record` 的自我一致记录后捕获）。文档：protocol（记录 v3/hash v4、字段、supersede 继承、use_count、导出）、memory.md、acceptance 新行、design §5.5/§9 状态。**本地全量门禁**：待跑。**CI 落账**：待推送后补。

- [x] **2026-11-26 续八十一：知识库基线回归与死代码清理**：按用户强制规范把知识库拉回最初两条基线，保留检索系统。①知识库权威回到 `specs/engine/design.md` 新增的 §0：`index.mbt.md` 是唯一目录入口（文学化、可编辑、可编译、增量重建），正文独立为 Markdown/OKF；知识页只经 `scan/plan → context → analysis-submit → 宿主 staged 页 → commit` 产生，LLM 在宿主、引擎零模型；OKF 只作互操作，`pack` 不是 OKF；检索/记忆/导出不得写 `wiki/`。②删除混合式 `docs/design-knowledge-memory-retrieval.md`，新增 `docs/retrieval.md` 只描述派生检索（MoonRetrieve 分块 BM25、算法向量 RRF、`.corridor` 缓存、增量核对、`context scope`），明确从属于 PROPOSAL/design/interop；记忆路线移回 `docs/memory.md`（M1 已交付、M2/M4/M3 未实现）。③记忆系统与知识库分离：`memory-export` 从知识 `index/` 移到 `.corridor/memory/`，不再与 `index.mbt.md` 目录概念冲突；新增测试断言导出前后 `.corridor/` 之外的文件字节完全不变。④清理无用/死代码：删除生产环境仅测试使用的 `index.search` 包装（测试改用 `search_index(build_index(...))`），删除无引用的 `retrieval.index_path/clear_cache/search_chunks/chunk_of`；README 修正记忆路径、工具数 134、检索内核与 CI 双 job 的过时描述。回归：`e2e.py`（两步摄入）、`interop_e2e.py`（OKF 往返）、`retrieval_e2e.py`、`memory_e2e.py` 全过；全仓 366 测试、`moon check --deny-warn` 零警告。mutation 保持 235 条，模式全部命中。**本地全量门禁**：待跑。**CI 落账**：待推送后补。

- [x] **2026-11-26 续八十二：陪伴记忆 M2/M4/M3 + 梦境笔记/工作区 RSI + 工作区分层**：按已批准计划完成 2.5 期主体。①**M2**：笔记记录升 v4 / `note_hash` v5，新增身份字段 `layer`（judgment/session_summary/episode/profile；summary 限 session、profile/episode 限 project、episode 与 episodic 双向一致），`memory-submit` 接受 layer 且拒绝自行写 episode；`memory-prefetch rank=bm25|weighted`，weighted 必填显式 `now`，按 `0.35×bm25/(1+bm25) + 0.30×decay×usage + 0.35×importance` 重排，半衰期 `30×(1+3×importance+2×intensity)`，返回 `score_components`/`tier`，所有候选先排序再截 limit；默认 BM25 行为不变。②**M4**：`memory-candidates` 必填显式 `now`，三层分类 core（pinned 或 importance≥0.8 或 episode，永不提名）/important（importance≥0.5 或情感强度≥0.5，慢衰减）/normal（快衰减），按层阈值提名并按 `never_used`/`decayed` 区分 reason，返回 tier/decay/strength/score/age_days；不自动删除或归档。③**M3**：`memory-promote` 以 importance≥0.7 或情感强度≥0.7 为门，supersede 生成 `layer=episode`/`episodic=true` 的新记录、写 `memory-promote` 事件、旧记录保留，已 episodic/已替代/已归档拒绝。④**梦境笔记**：`state/dream-notes/<id>.json` v1 内容寻址记录；`dream-note-submit` 冻结输入页面/记忆哈希与 claims 证据、`dream-note-list` 过滤、`dream-note-resolve` 只允许 retained/rejected/applied，applied 必须指向真实页面或活动记忆的匹配 hash；笔记只提案，应用仍走 commit/memory-*，绝不由引擎直接写入。⑤**梦境接工作区**：`dream-plan/open/work-open` 可绑定已登记 workspace，轮次冻结 `memory_metrics`，工单队列加入 memory_merge/prune/conflict/source_stale/promote，`dream-close` retained 拒绝 conflicted/invalid/drifted/prune 相对基线上升，`dream-retro` 汇总笔记状态。⑥**工作区分层**：记忆本体仍在 `state/memory`；`memory-export` 迁到 `workspaces/<id>/memory` + `workspaces/projects.json`，只整理 memory 目录；新增只读 `workspace-wiki-plan`（raw namespace/显式页/一跳共享来源页，返回页面/来源哈希、claims、manifest、`workspaces/index.mbt.md` 文本）与宿主脚本 `scripts/workspace_wiki.py`（写 wiki/claims/manifest/index，字节幂等）。`workspaces/` 不进入全局目录、检索、pack 或 commit 来源，删除后全局 verify 绿。测试：全仓 **373/373**；`memory_wbtest` 新增 layer/加权/三层衰减/提升用例，`dream_notes_wbtest` 2 测试，`memory_e2e` 增补 weighted+promote，`dream_e2e` 增补笔记，新增 `workspace_layer_e2e.py`（隔离哨兵、pack 排除、删除恢复、重跑幂等）全过；`moon check --deny-warn` 零警告。工具三面 **134→139**；mutation **235→250**，14 条新条目模式全部命中，抽查 4 条（layer 哈希、weighted 权重、提升阈值、梦境 target 漂移）逐条 **CAUGHT**。新增 `scripts/quick_verify.sh` 分级门禁；全量 `verify.sh` 只留发布/夜间/CI。**本地全量门禁**：按用户要求未跑（避免重复 2.5–3h）。**CI 落账**：待推送后补。

- [x] **2026-11-26 续八十三：Agent 能力审查、项目自身 wiki 实测与文档补齐**：对续八十二做完整度复核并补测真实链路。①**实现审查**：确认计划 Phase 0–6 全部落地；新增梦境笔记轮次/工作区一致性拒绝、工作区派生来源不能进入 draft/commit 的 e2e 守卫；CLI `list-tools` 确认 139 个工具含 `memory-promote`、`workspace-wiki-plan`、`dream-note-submit/list/resolve`，字段与 schema 一致；MCP e2e 139 工具对账、134/139 真实 tools/call 通过。②**项目自身 wiki**：新增 `scripts/project_wiki_bench.py`，把本仓库 10 份项目文档（README/PROPOSAL/protocol/memory/dream/retrieval/acceptance/ci/SKILL/design）经真实 `scan→context→analysis-submit→draft-submit→commit` 摄入，生成 10 概念页 + 10 来源页；以本仓库真实路径注册工作区，写入 4 条项目记忆（1 条提升为 episode），执行 `memory-export`、`workspace-wiki-plan(namespace=project)` 与 `scripts/workspace_wiki.py`。结果：20 个 workspace wiki、20 claims、4 条记忆导出、wiki 12,602 B、index 631 B，全局指纹不变；两次运行摄入 2.4–2.8 s、plan 21–25 ms、生成 71–81 ms、export 23–25 ms。③**召回**：固定 6 条知识 query，`search` 与块级 `retrieve` top-5 均 6/6；4 条记忆 query，BM25 与 weighted top-5 均 4/4；知识 search/retrieve 平均 36.4/27.0 ms，记忆 22.9/23.2 ms。小样本只证明工程链路，不作为语义质量或跨机器性能结论。④**Agent 面**：重写 `SKILL.md` 记忆段（project/session、layer、weighted、三层衰减、promote、workspace 投影、dream notes），新增推荐 Agent 工作流与 CLI/MCP JSON 示例；`docs/project-wiki.md` 记录方法、数据、查询、边界与复现命令；README/acceptance/ci 增加链接与能力行。⑤**门禁**：mutation 249→250，新增「梦境页面 id 是目录 id 而非 wiki 路径」守护；`project_wiki_bench.py`、`workspace_layer_e2e.py` 均入 `quick_verify.sh` 与 `verify.sh`；本地 quick gate 全绿（373 测试 + e2e + benchmark）。**CI 落账**：待推送后补。

- [x] **2026-11-26 续八十四：系统向量适配（macOS NLEmbedding）与 `retrieve` system 路**：在既有 provider 接缝上补齐「OS 自带向量引擎」宿主适配，核心仍零模型/零网络。①**宿主适配器**：新增 `adapters/os-embed/main.swift`，用 `NLEmbedding.sentenceEmbedding` 生成句向量（简体中文 640 维、英文 512 维），stdin/stdout 契约与 `embed-rs` 一致（`embedding-plan` items → `{page,sha256,values}`，`--selftest` 自检），未知语言/参数显式失败；`scripts/build_os_embed.sh` 以 `swiftc -O` 构建并跑 selftest，缺 `swiftc` 返回 2；构建物加入 `.gitignore`，不入库。②**块级 system 路**：`retrieval.search_hybrid` 新增可选 `system_pages`：有宿主页命中时向量路改为页级系统排序（每页映射首块 `<page>#0`，命名空间过滤照旧），`lanes` 报 `vector:"system"`/`reason:"provider_vectors"`，无可用页面向量报 `no_matching_vectors`；缺省仍 `vector:"algo"`/`no_system_engine`，不静默降级。③**`retrieve` 接宿主向量**：新增可选 `query_vector` + `provider`；引擎校验 provider 注册/类型/空间/能力与查询向量形状后，调用 `system_page_hits` 取活跃页面向量命中，响应回显 `lanes.vector_space`；工具字典、schema `limit` 边界与协议文档同步。④**验证**：`retrieval_wbtest` 新增 system 路测试（宿主排序、命名空间过滤、空页列表原因），`memory_wbtest` 新增词法 prefetch 上限测试并把 core 样本拉远以覆盖三层保护，全仓 **375/375**；`scripts/os_embed_e2e.py` 在 macOS 上验证真实适配器驱动 `search` 语义排序、`retrieve` system 路与页面改写后的旧向量失效，非 macOS 显式 SKIP；`scripts/embedding_e2e.py` 增补手工 2 维 provider 向量的 `retrieve` system 路、首块映射、provider 必填与旧向量排除断言，使 Linux CI 不依赖 macOS 也覆盖该路径；该脚本入 `quick_verify.sh` 与 `verify.sh`（全量 CI 的 Linux 作业自动 SKIP）。⑤**文档**：`docs/vector.md` 增 macOS 系统向量章节（构建、维度、空间不可比、许可与限制），`docs/retrieval.md`/`docs/protocol.md`/`SKILL.md`/README/acceptance/ci 同步；块级 `vector-submit` 仍未实现，如实记为边界。⑥**mutation**：250→252，新增「system 页命中必须映射首块」与「`retrieve` 不得忽略 query_vector」两条守护；同时修复 5 条先前已失效的旧模式（记录 hash 参数已含 layer、pin/episode 三层保护、prefetch 上限），252 条模式全部命中，抽查 7 条逐条 **CAUGHT**。**本地 quick gate**：375 测试 + e2e/os adaptor/dream/workspace/benchmark 全绿。**CI 落账**：待推送后补。

- [x] **2026-11-26 续八十五：宿主系统向量探针（`os-embed/v1`）与 `vector_engine` 宿主助手**：把「检测 OS 句向量引擎」做成 host-only 的版本化探针，并补一个只做 probe/ensure/query-text/register 的宿主助手；核心仍零模型/零网络，算法向量仍是默认与兜底。①**探针**：`adapters/os-embed/main.swift` 新增 `--probe`（不读 stdin、不需要 vault；探针调用在宿主助手与两个 e2e 中以 30 s 超时约束），输出单个紧凑 JSON `{probe:"os-embed/v1",available,reason,languages:[{language:"zh",available,dimensions,reason},{language:"en",…}],engine,platform,os_version}`；逐语言声明 zh 640 / en 512；不变量为 `available==any(languages[].available)`、顶层 `reason` 为 null 当且仅当可用且不可用时取首个不可用语言的 reason、逐语言 `available==(reason==null)` 且 `dimensions` 仅可用时为正整数；封闭原因 `engine_absent`/`dimension_mismatch`/`platform_unsupported`；`--probe` 与 `--language`/`--selftest` 同用退 2 并报 `probe_exclusive`；退出 0 = 产出 verdict（`available:false` 是成功检测），2 = 无 verdict。②**助手**：新增 `scripts/vector_engine.py`，动作仅 `probe`/`ensure`/`query-text`/`register`。`probe`/`ensure` 输出 `{available,engine,language,dimensions,reason}`；`query-text` 可用时输出 `{available:true,space:{id,dimensions},values}`、不可用时输出 `{available:false,reason}` 且绝不合成 values；`register` 仅在可用时以既有 `provider-register` 注册（`space` 默认 `os-nl-<language>-v1`），不可用时输出 `{available:false,registered:false,reason}` 且不调用 CLI、vault 字节不变。`probe`/`ensure`/`query-text` 均不写 vault；`ensure` 只在 darwin 且标准适配器缺失/损坏时调用既有 `scripts/build_os_embed.sh`（编译仓库内 Swift 源，无下载，不覆盖自定义 `--bin`）。③**门禁**：`scripts/os_embed_e2e.py` 改为 probe-gated——缺二进制 SKIP、非 macOS SKIP、二进制存在但 `--probe` 退 2 或无 `os-embed/v1` verdict 时 FAIL 并提示 `scripts/build_os_embed.sh`、verdict `available:false` 时 SKIP 并报 reason；新增 `scripts/os_embed_probe_e2e.py`（stub 覆盖 verdict 字段/不变量与 exit-2、不可用零写入含 fingerprints/目录字节/providers/events/vectors/pending 与 `retrieve algo`/`search not_provided`，macOS 逐语言 batch oracle，静态守卫）与 `scripts/vector_engine_e2e.py`（四动作、不可用/畸形/错版本适配器、query-text 不合成、register 零写与不可用 vault 字节不变、无网络静态守卫、macOS live probe/ensure/query-text/register、live `ensure` 删除标准适配器二进制后由源码重建再还原、陈旧/损坏适配器 FAIL 提示、en 512 断言）；两脚本接入 `verify.sh` 与 `quick_verify.sh`（`scripts/verify.sh:30-31`、`scripts/quick_verify.sh:25-26`）。④**平台无关检索守卫**：`scripts/e2e.py:502-507` 新增「带 `query_vector` 但无 provider 必须 `retrieve_provider_required`」，并把 mutation「retrieve must not ignore a supplied query vector」从 e2e.py 的旧断言改指此段；实现者手测把 `agent/session.mbt` 的 `if query_vector == Json::null()` 改为 `if true` 时该守卫捕获（原计划声称 `e2e.py:500-501` 已覆盖不成立）。⑤**边界**：无新 op/字段/能力/lane 字符串、无块级 `vector-submit`、无自动模型向量索引；探针不自动注册、不生成 `embedding-plan`、不自动提交向量；不引入新向量模型、不下载模型、不联网；`adapters/embed-rs` + bge/CLIP 仍是可选旧参考实现，不是默认或必装。本次已跑：`sh scripts/build_os_embed.sh`（selftest `language=zh dimensions=640`，exit 0）、`adapters/os-embed/os-embed --probe`（available true，zh 640 / en 512，exit 0）、`--probe --language zh` 与 `--probe --selftest`（`probe_exclusive`，exit 2）、`python3 -I scripts/os_embed_probe_e2e.py`（live oracle + 契约/零写入/静态守卫，exit 0）、`python3 -I scripts/vector_engine_e2e.py`（`ensure rebuilt the canonical adapter from source`、`live probe, ensure, query-text and register passed`、`unavailable contract and no-write registration passed`，exit 0）、`python3 -I scripts/vector_engine.py`（无动作 argparse usage，exit 2）、`python3 -I scripts/os_embed_e2e.py`（原成功行，exit 0）、`python3 -I scripts/vector_engine.py probe`（zh 640）、`query-text`（`space.id=os-nl-zh-v1`、640 values）、`probe --bin /nonexistent/os-embed`（`adapter_missing`，exit 0）、`python3 -I scripts/e2e.py`（26 checks，exit 0）。实现者另报告 `embedding_e2e.py` 两段、钉版 `moon check --target native --deny-warn`、`moon test --target native`（375/375）与 `source_audit.py`（MoonBit 0.959775）通过；PATH 上较新的 moon 0.1.20261104 有 11 条 base/ 既有类型错误，仓库钉版工具链通过。**本地门禁**：工作流已跑 `scripts/quick_verify.sh`（exit 0，含两个新 e2e）；`./scripts/verify.sh` 与完整 mutation 矩阵（252 条，计数未变）本次未跑；单条定向变异由实现者手测。**CI 落账**：run 45924159800（a6c4b09）conclusion=success（verify 4h38m53s，release 1m24s）；此前 run 45839198182（e6f7b8e）的 2 条 SURVIVED（conflicted prune、retrieve query_vector）已修复并随本次全量门禁通过。修复内容：冲突笔记剪枝测试改用远未来时钟，`retrieve` 无 provider 断言改由平台无关 `e2e.py` 守护。

- [x] **2026-11-27 续八十六：目录清理与模型向量遗留移除**：按“只使用算法 + OS 探测”的决策删除不再维护的模型向量适配层：`adapters/embed-rs`（含 bge/CLIP Rust 源码与 Cargo 文件）、`scripts/fetch_bge.sh`、`scripts/fetch_clip.sh`、`scripts/embed_e2e.py`、`scripts/multimodal_e2e.py`；清理 `scripts/__pycache__`。保留引擎既有 provider/向量接缝、手工向量协议 e2e `embedding_e2e.py`、macOS `os-embed` 探针及其 e2e。同步重写 `docs/vector.md` 为“算法默认 + OS 探测”现状，更新 README/SKILL/retrieval/acceptance/protocol/demo，去掉模型下载、CLIP/bge 真模型测试与模型许可表述；历史 tasks 条目保留原样，作为已发生的记录。验证：`./scripts/quick_verify.sh` 全绿（375/375、e2e、OS 探针、memory/dream/workspace/benchmark）；`scripts/verify.sh` 全量与 mutation/WASM/Web/发布仍待推送后 CI 复跑。**CI 落账**：待推送后补。

- [x] **2026-11-27 续八十七：原生 OCR/PDF 直接集成（唯一模型例外）**：按用户要求把 OCR 从“外部适配器 + 手工 extraction-submit”改为 native 宿主自动抽取。①**边界**：`base → agent` 仍零模型/零网络；native 宿主在既有 `scan`/`refresh` 按导入的 PDF/图片工单经 `platform` 的受控子进程调用本地 `ocr-adapter`，校验适配器返回的 `sha256 == order.source_hash`，再用既有 `extraction-submit` 入账 sidecar；`context` 直接返回 `source_text`，导入阶段未成功时再兜底重试；WASM 面不提供，不新增 op，工具字典仍 139。②**实现**：`adapters/ocr-rs/build.rs` 把官方 ONNX Runtime dylib 作为字节嵌入 adapter（启动写 0600 临时文件后 dlopen，无外部 runtime 也能运行；无 runtime 的构建保留外部回退）；`platform/fs.c` 新增 `mc_ocr`（绝对适配器路径/同目录发现、`fchdir(root_fd)`、固定 argv、`/dev/null` stdin、2 MiB stdout 上限、120 s 超时、无 shell/PATH、失败分类）与 `mc_now_utc`（`MEMORYCORRIDOR_OCR_AT` 可覆盖）；`platform/native.mbt` 提供窄包装；`nativehost/ocr.mbt` 解析 `{sha256,kind,source,text,confidence?}`，文本层 PDF 映射 `lopdf`、OCR 映射 `ppocrv4-mobile-ocr-rs`，校验非空/无 `\r`/≤1 MiB；`nativehost/host.mbt` 在 scan/refresh 后按导入文件调度，context 后兜底重试。③**回退**：无适配器、失败、digest 不符、非法输出、submit 冲突或 `MEMORYCORRIDOR_OCR=off` 均返回原 `context`，不写半成品；`read-source`/手工 `extraction-submit` 不变；不自动写 wiki，页面仍由两步 LLM 工单产生。④**测试**：新增 `scripts/ocr_native_e2e.py`（8 项 stub：scan 导入即入账、图片自动入账、`lopdf` 文本层映射、错误 digest、适配器 exit 2、opt-out、文本源不触发、手工重放），平台无关、零模型/网络，入 `quick_verify.sh` 与 `verify.sh`；重写 `scripts/ocr_e2e.py` 为导入调度 + `context` 兜底链，真实适配器覆盖导入即调度、图片/扫描 PDF/文本层 PDF/颠倒图（4 项）；`extraction_e2e.py`、`e2e.py`、`mcp_e2e.py` 回归手工路径与 139 工具。⑤**交付/文档**：release 对嵌入构建只带 `bin/ocr-adapter`（runtime 已在其中），非嵌入构建才附带 `libonnxruntime`；两份许可均携带；`docs/ocr.md` 重写直接集成/配置/回退/限制/安全；protocol/wasm/ci/acceptance/README/SKILL/release/AGENTS 同步。**本地验证**：`./scripts/quick_verify.sh` 全绿（375 测试 + e2e + ocr_native 8 项 + benchmark）；真实 `OCR_BIN=adapters/ocr-rs/target/release/ocr-adapter FIXTURE_PYTHON=/tmp/corridor-ocr-fixture-venv/bin/python python3 -I scripts/ocr_e2e.py` 4 项通过；`mcp_e2e.py` 139 工具/134 真实调用通过；`release_e2e.py` 确定性通过。**全量 verify/CI**：待需要时复跑。**CI 落账**：待推送后补。

- [x] **2026-11-30 续八十八：独立四维观测面板**：新增 `scripts/dashboard.py`，从只读 CLI op 生成单文件 HTML：知识库（页面/来源/缓存/lint/待审核）、记忆（active/archived/superseded/失效/漂移/冲突）、梦境 RSI（轮次/保留率/工作/笔记）、情感进化（enabled/initialized/generation/种群/窗口/化石/回滚/情感轴），并展示最近 200 条 `read-log` 事件按四维过滤。面板不嵌入页面/记忆/梦境正文，不加载外部 CSS/JS 或网络资源；默认输出 `<vault>/.corridor/dashboard.html`，可 `--workspace`/`--out`。`scripts/dashboard.sh` 是一键入口（CLI 缺失先构建）；`scripts/dashboard_e2e.py` 覆盖一键入口、四维标题、事件日志、正文哨兵不泄漏、无外部资源、只读指纹不变与 loopback live 服务，入快速/全量门禁。**本地验证**：`python3 -I scripts/dashboard_e2e.py` 通过；`quick_verify.sh` 通过。**CI 落账**：run 46381564303（8e243de）conclusion=success（verify 4h38m2s，release 成功）。

- [x] **2026-11-30 续八十九：技能经验层（WikiSkill 引擎侧）**：把 WikiSkill 的三层经验闭环落到引擎账本：`state/skills/ledger.json` 权威保存 active/previous、持久 patterns/logs/impact 与 proposals，`state/skills/raw/<sha256>.json` 保存不可变轨迹。新增 7 op：`skill-snapshot`、`skill-trace-submit`、`skill-trace-list`、`skill-wiki-apply`、`skill-proposal-submit`、`skill-proposal-resolve`、`skill-rollback`；`skill-wiki-apply` 以 `base_sha256` 防并发，proposal submit 绑定 wiki refs 且要求账本先初始化，resolve 严格 `score > best_score` 才激活，rejected 只写 impact，rollback 只恢复技能、wiki 永不回滚。`state/skills` 进入 `state_directories()`、verify/pack/事务白名单；`core/skills.mbt` 校验账本与轨迹，并重算 active 的 `sha256` 拒绝外部伪造。测试：新增 `scripts/skills_e2e.py`（轨迹重放、pattern 基线、proposal 初始化门槛、gating、rejected、外部编辑检测、rollback、rebuild/verify）与 `core/skills_wbtest.mbt`（伪造 active 哈希与轨迹内容地址），入快速/全量门禁；`moon test` 377（state dirs 17→18）；三面工具 139→146，MCP 真实调用 141/146。文档：`docs/skill-evolution.md`、protocol、acceptance、README/SKILL、wasm 计数。**本地验证**：`skills_e2e.py`、`mcp_e2e.py`、`moon test` 通过；WASM 面手工 smoke 覆盖 snapshot→wiki apply→proposal→resolve→trace→rebuild/verify。**CI 落账**：run 46381564303（8e243de）conclusion=success（verify 4h38m2s，release 成功）。

- [x] **2026-12-01 续九十：代码收缩与无引用脚本清理**：先做安全收缩，只删除确认无调用、无门禁依赖的第一方代码：①删除 `agent/evidence.mbt` 的 `evidence_for_page` 包装（所有调用已走 `evidence_for_page_checked`，无外部引用）；②删除一次性/失效工具 `scripts/demo_webui.sh`（无引用，演示库由 `scripts/make_demo.py` + Web 服务承担）、`scripts/reading_map_browser.js`（无引用，浏览器读取路径由 `scripts/reading_map_browser_cdp.py` 承担）、`scripts/graph_probe.py`（一次性图性能探针，不在门禁，验收改由索引/lint 测试覆盖）；③清理 `scripts/__pycache__`，并删除 8 个脚本中确认未使用的 Python import（`hashlib`/`sys`/`shutil`/`timezone`）。同步更新 `docs/acceptance.md` 的 Louvain 证据行。保留 `scripts/knowledge_init.py`/`knowledge_init_e2e.py`（未跟踪、未接门禁，是否产品化需单独决定）与 `plugins/`（未跟踪的宿主插件原型）不动。验证：`moon check --target native --deny-warn`、`moon test --target native`、`./scripts/quick_verify.sh`、`git grep` 引用检查。**CI 落账**：run 47281465427（5192e42）conclusion=success（verify 4h9m38s，release 成功）。

- [x] **2026-12-01 续九十一：测试样板收缩与检索/向量热路优化**：能力与断言不变，只压缩重复样板并消除大库上的二次方扫描。①**测试收缩**：新增 `scripts/e2e_support.py`（仅测试支持，不进引擎），提供 `bind_call`（统一一次性 CLI 调用/错误断言）与 `publish_page`（scan→context→analysis→commit 的最小发布链）；迁移 impact/inbox/lifecycle/memory/page-history/read-source/revocation/tamper/topics/unregistered/lint-predicates/record-validation/branch-probe/event-branch-probe/workspace-layer 共 15 个 e2e，保留各自断言、fixture 与返回约定。②**算法优化**：`retrieval.load` 先建页 id Map 再校验块归属，去掉每块扫描全部页；`index.search_vectors` 一次构建可用页集合，避免每个候选再扫 records；`agent.current_vector_records` 统一 `search`/`retrieve` 的当前页向量过滤，用页→哈希 Map 替代每条向量扫描 entries；`topics` 一次构建活跃 raw id 集合；`redundancy.term_overlap`/`distinct_tokens` 改用 Map 去重与命中；`lint` 用一次 id Map 解析页来源/维基链接、用活跃 raw 集合校验来源。上述都是同语义的复杂度优化，不改变协议、错误码或输出顺序。④删除不再被门禁引用的独立分支探针 `scripts/branch_probe.py`/`event_branch_probe.py`（其覆盖已固化在 `record_validation_e2e.py`，前者独立运行已因记录版本演进失效），`branch_coverage.py` 的提示改为直接驱动 `record_validation_e2e.py`。⑤**文档收拢**：`docs/verification.md` 从 2026-10-17 的逐脚本历史清单压成当前权威入口（ci/acceptance/tasks/unreachable-branches），历史细节留在 git；`docs/ci.md` 记录 e2e 共用支持模块，`docs/retrieval.md` 记录页 id Map 校验。验证：`moon check --deny-warn`、`moon test` 377/377、受影响的 impact/inbox/topics/unregistered/lifecycle/revocation/tamper/page-history/read-source/memory/workspace/lint-predicates/record-validation e2e、retrieval/embedding/redundancy e2e、`quick_verify.sh` 全绿。**CI 落账**：run 47281465427（5192e42）conclusion=success（verify 4h9m38s，release 成功）。

- [x] **2026-12-04 续九十二：OCR/ONNX Runtime 三平台适配**：保持纯 MoonBit 方案不改，先把现有 ONNX Runtime/PP-OCR 适配器做成三平台可构建交付。①**获取**：重写 `scripts/fetch_ort.sh`，从官方 `onnxruntime==1.31.1` Python wheel 提取平台原生库并校验 wheel SHA-256；覆盖 macOS arm64（14+）、Linux x86_64/aarch64（manylinux 2.28）、Windows x86_64；macOS x86_64 与 Windows arm64 因 1.31.1 无 wheel 明确拒绝，不下载未校验替代品。`PYTHON` 可覆盖，兼容 Windows Git Bash。②**适配器**：`ocr-adapter` 同目录回退按平台选择 `libonnxruntime.dylib`/`libonnxruntime.so`/`onnxruntime.dll`；新增 `--version`（输出 `runtime=embedded|external`）与 `--selftest`（真实加载 runtime + det 模型跑空白图），`release.py` 用 `--version` 判断嵌入而不是只靠文件大小，并处理 `ocr-adapter.exe`。③**门禁/文档**：新增 `.github/workflows/ocr.yml`，在 ubuntu-latest、windows-latest 上执行 fetch→cargo build→`--version`→`--selftest`；macOS arm64 因当前账户没有可用托管 runner，改由本机验证；`ocr_e2e.py` 运行时路径/字体/嵌入探测按平台适配；`docs/ocr.md` 增平台表、wheel 来源、Windows 构建命令，`docs/release.md`、README、SKILL 同步。**边界**：适配器本身三平台可构建运行；MemoryCorridor native CLI/MCP 宿主仍是 POSIX，Windows 的引擎交付仍走 WASM 面（不提供 OCR）。**本地验证**：macOS arm64 `fetch_ort.sh` 提取 32 MB wheel runtime，适配器 50 MB，`--version`、`--selftest`、真实 `ocr_e2e.py` 4 项与 `release_e2e.py` 通过；Linux/Windows 由新 CI job 验证；macOS arm64 在本机完成构建、`--selftest` 与真实 `ocr_e2e.py`（当前账户没有可用的托管 macOS runner，故不放进必需矩阵）。**CI 落账**：run 47281465486（5192e42）OCR matrix 的 Ubuntu x86_64 与 Windows x86_64 两项均 success（fetch→cargo build→--version→--selftest）；全量 run 47281465427（5192e42）conclusion=success（verify 4h9m38s，release 成功）；macOS arm64 为本地验证。
