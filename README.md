# MemoryCorridor（记忆回廊）

将资料整理为可追溯、可检索、持续维护的知识。核心由 MoonBit 实现，`base → agent` 不调用模型或网络；唯一例外是 native 宿主通过受控子进程调用本地 OCR 适配器（WASM 不提供）。

当前已有可运行的 native 引擎、CLI/MCP、单 vault 进程会话、检索维护闭环、OKF/Markdown 互操作，以及由 `.mbt.md` 编译生成的富文本阅读页和精简本地 Web 服务。本项目只交付独立引擎与 Web 传输层，不包含桌面应用或专用桌面集成。完整分期方案见 [PROPOSAL.md](PROPOSAL.md)，逐项进度见 [tasks.md](specs/engine/tasks.md)，分期验收册（PROPOSAL §14 验收门逐条对证据）见 [acceptance](docs/acceptance.md)，以本项目自身文档生成工作区 wiki 的实测见 [project-wiki](docs/project-wiki.md)，全量边界见 [实现审计](specs/engine/implementation-audit.md)。新增一类持久化工单的登记位置见 [扩展指南](docs/extending.md)，A5 理念的承接方式记忆本体只在 `state/memory/`，`memory-export` 把项目级记忆投影到 `workspaces/<id>/memory/`；工作区专属 wiki、claims、manifest 与 `workspaces/index.mbt.md` 由 `workspace-wiki-plan` + `scripts/workspace_wiki.py` 派生，绝不进入全局目录或检索。见 [记忆层说明](docs/memory.md)。

- `index.mbt.md` 是可由 MoonBit 检查的目录；每个条目显式登记 `format`，正文和原件保持独立 Markdown 或其他格式。已知文本格式会进入 Agent context；图片/binary 在 native 宿主配置 OCR 适配器时自动抽取，否则明确交给外部抽取。旧六字段目录可读取并在下一次生成时迁移为显式格式；文学化解析器会扫描整份文件的 MoonBit 围栏并拒绝未闭合块。
- `lint` 是不写入 vault 的诊断入口：目录语义、条目路径/格式/哈希、来源与正文漂移、页面 frontmatter/断链、state/vector/evidence 记录和检索缓存问题会以稳定排序的 `predicate/subject/path/detail/fix/severity` 返回；evidence 额外检查正文与精确 raw 锚点是否漂移；`verify` 仍是硬失败门禁。
- 工单分分析与页面提交两步，验证来源、内容哈希、互链、基线和实际编译结果，再通过可恢复事务发布。
- 页面支持显式 `archive-page` / `restore-page` 生命周期：归档传播依赖失效并保留正文与事件，恢复重新校验正文、来源和互链；两者都支持事务恢复与幂等重放。
- 检索是知识页的派生层：MoonRetrieve 分块 BM25（800/80，汉字/假名/谚文音节与拉丁词）加算法向量兜底，按固定 k=60 的 RRF 融合；120 页 × 32 KiB 库 search 21 ms / retrieve 3 ms，缓存位于 `.corridor/` 且可重建。知识页仍只经 LLM 两步工单产生、正文保持 OKF，检索不生成页面。见 [检索子系统](docs/retrieval.md)。上下文定位查询证据、为多页分配预算，并对完全重复正文去重，保留每页来源和可核对的正文区间；显式 `dedup:"similar"` 还可合并分词序列相同的排版变体（大小写/空白/标点差异，双侧 64 字节门槛，来源独立保留），`spread:"even"` 按剩余候选均分预算，图邻居按「边权×跳跃⁻¹」排序补入（互链 3.0、共同来源 4.0），响应另带启发式 `estimated_tokens`/`truncated` 供成本核算。图支持互链/共同来源关系、无权和按关系权重的确定性最短路径，另有基础洞察；`quality-audit` 可把孤儿页、稀疏标签、未进入知识图的来源、证据覆盖缺口和缺少有效事实证据的页面记录为持久化 HumanGate 审核债务；四领域检索基线见 [quality.md](specs/engine/quality.md)。
- 终身记忆笔记以 `state/memory/<工作区ID>/<笔记ID>.json` 独立保存（记录 v4，`scope` 为 project/session，`layer` 为 judgment/session_summary/episode/profile），吸收 A5「终身上下文」的分层做法：`purpose.md` 与 `wiki/overview.md` 作为始终进入上下文的概览层，记忆笔记是可按需读取的细节层，并显式登记 `conditions`（适用条件）与 `sources`（可核对的 raw 依据）。同 key 新内容原子 supersede 并保留旧记录，`memory-archive`/`memory-restore` 把长期不用的笔记移出默认预取范围；来源撤销后笔记保留历史但显式报告 `valid:false`；来源被整体改写则报 `drifted_sources`——两者都让 `valid:false`，因为笔记引用的证据已经不可核对。可选 `importance`/`emotion` 与 `layer` 随笔记进入身份哈希，`memory-use` 累加 `use_count` 并登记前台使用时间；`memory-promote` 按 importance/情感阈值把判断提升为可审计的 episode；`memory-read` 按 id 读单条笔记，`memory-pin` 保护重要判断（pinned 笔记拒绝归档）。`memory-prefetch` 可按 `query` 或按某个知识页（用其 title+body 作确定性种子）给出 BM25 风格候选与 `overview`，`rank:"weighted"` 在显式 `now` 下按相关性/强度/重要性加权并返回分项；`memory-candidates` 在显式 `now` 下按 core/important/normal 三层给出衰减剪枝建议（仍不自动删除）；`dedup:"similar"` 可合并改写变体（只影响候选集合，记录仍可恢复），`kinds` 可按类型过滤；`selection:"host_required"` 表示筛选仍由外部宿主决定。`memory-conflicts` 按 `kind` 与适用条件分组列出竞争的判断，`memory-prefetch` 随候选一并 surfaced；两侧都保留可读，收窄条件或归档某一侧即解除冲突。记忆本体只在 `state/memory/`，`memory-export` 把项目级记忆投影到 `workspaces/<id>/memory/`；工作区专属 wiki、claims、manifest 与 `workspaces/index.mbt.md` 由 `workspace-wiki-plan` + `scripts/workspace_wiki.py` 派生，绝不进入全局目录或检索。见 [记忆层说明](docs/memory.md)。
- 确定性 `.mcpack` 保存原件、正文、工单、草稿与视觉源；解包校验后发布，支持中断恢复。见 [容器格式](docs/pack-format.md)。
- 研究目标、工单、审核和事件属于持久状态；`.corridor/` 仅缓存。撤销来源会传播失效，删除缓存不会丢人工决定。
- `read-source` 按 id 读取已登记 raw 来源及其哈希校验状态，可用 UTF-8 字节区间精确核对 evidence 锚点。
- 向量能力本地自持：引擎核心只存储/计算向量（`brute_force` 余弦、`embedding-submit`、混合检索、`page-redundancy` 语义冗余提名、`retrieve` 的宿主向 system 路），向量的生成由宿主原生件提供。宿主路径是 `adapters/os-embed/os-embed --probe`：先探测宿主系统句向量引擎（macOS `NLEmbedding`，中文 640 维/英文 512 维），读取版本化 verdict 的 `available`/逐语言维度/原因（不可用也退出 0），仅在可用时由宿主显式注册 provider 并提交向量；探针为正不会自动切换检索 lane。仓库不再附带模型向量适配器，旧 bge/CLIP 参考实现与模型拉取脚本已移除；引擎仍接受宿主通过既有 provider 接缝提交的任意向量，但不下载、不打包模型。宿主可用 `python3 -I scripts/vector_engine.py probe|ensure|query-text|register` 驱动同一契约；`available:false` 是干净回退（退出 0、vault 零写，检索继续 `vector:"algo"`/`no_system_engine`），不是错误。该路径不引入新向量模型、不下载模型、不联网，也不自动注册或自动索引。引擎核心不链接 OS/模型框架。见 [本地向量能力](docs/vector.md)。
- 图片/PDF 在 native 宿主上按**导入文件**调度：`scan`/`refresh` 为新增或变化的 PDF/图片建工单后，发现同目录 `ocr-adapter` 或 `MEMORYCORRIDOR_OCR_BIN` 时自动运行本地适配器、校验登记字节 SHA-256、经既有 `extraction-submit` 入账 sidecar；随后 `context` 直接返回 `source_text`（未导入成功时 context 还会兜底重试）。无适配器、WASM 面或失败时回退为 `extraction_required:true`，可手工 `extraction-submit`。这是唯一模型例外，核心 `base→agent` 仍零模型。sidecar 与登记字节哈希强绑定，来源撤销或字节漂移后不再命中；同载荷重放、异载荷 `extraction_conflict`、异通道 `extraction_exists`，OOXML 走引擎自抽通道不可被外部覆盖。适配器见 [OCR 适配器](docs/ocr.md)（Rust 单二进制，PP-OCRv4 mobile 模型与官方 ONNX Runtime 均内嵌，零 Python；支持 macOS arm64 / Linux x86_64·aarch64 / Windows x86_64；PDF 文本层优先、扫描版页内嵌图 OCR）。协议细节见 [编写协议](docs/protocol.md) 的 extraction sidecar 一节。
- `page-history` 按时间列出某页的发布、归档、恢复和来源撤销历史及各版本 SHA-256，供核对旧引用。
- `topics` 只读列出 `synthesis` 主题层页及其 wikilink 与来源，可先浏览主题再定位材料、回原文核对；来源撤销进入 `stale_sources` 而不被丢弃。
- `inbox` 只读汇总所有待宿主处理的工作：change-impact、审核债务、研究/目标/综述工单、失效页面和未登记来源，每条带建议操作（含记忆冲突、来源失效的记忆笔记这类待确认项）；一个主题只提议一次，空 inbox 表示无需主动介入。基线漂移后无法再应用的建议可用 `purpose-cancel`/`overview-cancel` 关闭，记录仍保留。
- `impact-audit` 把持久化工单冻结的输入与当前 vault 比较：研究主题的新材料、综述建议的目标/页面变化、以及人工改写的已发布综述都会记为 `state/impacts/` 的 change-impact；漂移消失自动关闭，宿主处理后按当时输入抑制重报，输入再次变化才重新打开。`impact-resolve` 记录宿主决定，`status/stats` 报告 `impacts.open`。
- 持久事件使用固定操作字典和逐操作字段集合；未知 `op`、未知字段、缺少必填字段或不匹配内容寻址路径的 `state/events/*.json` 会在验证阶段拒绝，避免伪造状态被当作审计记录保留。
- 研究空白可通过 `research-topic` 创建持久化主题/查询工单；外部 Agent 完成联网后将结果写入 `raw/`、调用 `scan`，再用 `research-complete` 或 `research-cancel` 关闭工单。引擎本身不联网。
- `purpose-suggest` 冻结目标与知识上下文供外部 Agent 生成建议，人工确认后由 `purpose-apply` 原子更新 `purpose.md`；旧基线或人类外部编辑会被拒绝。
- `overview-suggest` 冻结页面、来源和图上下文，外部 Agent 生成 `synthesis` Markdown 后由 `overview-apply` 原子发布 `wiki/overview.md`；状态会明确显示综述是否缺失或过期。
- `views/*.mbt.md` 定义标题、配色、面板布局和数据绑定，MoonBit 渲染为自包含 HTML；支持 Markdown/HTML 实际呈现、语言高亮、代码格式化、原文核对和来源跳转；`graph` 面板另有确定性环形快照图（实线互链、虚线共享来源、查表坐标、节点 hash 路由、孤立节点静态）。见 [视觉文档](docs/visual-mbtmd.md)。
- WASM 有两个面。**纯计算面**（wasm/wasm-gc 双目标，零导入）提供目录/页面/视觉解析、快照渲染、检索与图查询，另有 UTF-8 快照会话（Node 用 `sdk/wasm-node-storage.mjs`，浏览器/Worker 用 `sdk/wasm-web-storage.mjs` 走 Web Locks，缺少锁能力时明确拒绝）。**服务面**（wasm 目标）把全引擎 146 个 op——含 commit、memory、impact、inbox 的完整工单与事务语义——跑在 WASM 运行时上：`hosts/wasm-host.py`（wasmtime 薄宿主，类 Unix）提供文件系统、flock 锁与 `moon check` 子进程，行协议与 native CLI 兼容；跨平台适配由「任意 WASM 运行时 + 各自薄宿主」承担。见 [WASM 接口](docs/wasm.md)。
- 外部 Agent 通过通用 CLI/MCP 读取上下文、提交分析和结构化草稿，经 MoonBit 版本校验、编译和事务后发布。见 [编写协议](specs/engine/authoring.md)。
- CLI 可用 `progress:true` 请求结构化 started/completed/failed 事件；MCP `tools/call` 提供 `_meta.progressToken` 时映射为标准 `notifications/progress`，终态响应保持唯一。
- `embedding-plan` 按模型空间和页面哈希返回增量向量任务；外部调用方生成后提交，核心使用默认暴力搜索或替换后端。provider 支持注册、心跳、撤销、空间绑定和持久 job open/complete/cancel/fail；embedding job 完成时原子发布 `vectors/`，失败终态保留原因，实际模型进程仍由宿主运行。向量提交和查询支持可读的 `values` JSON 数组，以及 little-endian f32 Base64 的 `values_b64` 载荷。见 [向量供给](specs/engine/embedding.md)。
- 梦境轮次（RSI 面）：`dream-plan` 只读汇总确定性改进机会（lint/冗余/未引用源/漂移/稀疏主题/缺失向量），`dream-open`/`dream-close` 把改进轮次绑定到确切知识指纹并做兼容性门禁（保留不得回退 lint 错误或丢失证据覆盖），`dream-list` 供跨轮经验抽取；核心不调模型。见 [梦境与 RSI](docs/dream.md)。
- 神经进化（续三十）：默认关闭的 `evo-policy` 开启后，`evo-init` 种子化 Xavier 种群，`evo-observe` 用本地小网络把感知/身体/关系输入转为有界情感与冲动，`evo-evaluate` 在固定窗口上按稳定性/响应/成长/新颖度减能量、冷却、正向、平坦与留出缝隙评分，`evo-evolve` 做精英保留、锦标赛、交叉、排名自适应变异、移民，并在连续回归时自动回滚到最佳检查点；`evo-status`/`evo-rollback` 提供对账与手动回滚。失败谱系进入不可改写的化石层——不粉饰单调进步。核心零模型/网络/时钟，随机只来自文件内 xorshift128。续三十三把开关变成主动式：`enabled=true` 时情感/冲动状态可自主发起请求，由宿主驱动 `scripts/evo_agent_driver.py` 调用外部 LLM 并回写（`evo-proactive-ack` 确认真正投递；`evo-proactive-followup` 支持用户回复后的同链跟进，≤8 轮）；核心零模型/零网络，关闭即停。`scripts/evo_knowledge_bridge.py` 把 `dream-plan` 的知识张力与轮次结果回灌为 evo 观察；`evo-expression` 输出结构化拟人化表达帧（姿态/情绪标签/韵律/手势/表情/will_initiate/能量，引擎只出 token）；宿主可用 `scripts/nlp_adapter.py` 把用户文本转成情感信号（auto：HanLP 优先、自研 lexicon 兜底，或 LLM），`scripts/search_expander.py` 把查询扩展逐条接入检索并按页合并、记录来源，`evo-observe` 可携带宿主知识结果 `outcome`，`evo-evaluate` 用成员情感价态与结果的逐成员对齐度作为选择压力（0.10 权重，旧窗口零影响）；`scripts/evo_daemon.py` 把感知→主动→表达→RSI 串成一个宿主 daemon 周期，支持反思/凝练间隔调度、22–7 夜间队列与模拟时钟；关闭 evo 即停。RSI 侧对应 `scripts/rsi_agent_driver.py`：到期→开轮→派工→LLM 判断→关轮；`dream-retro` 只读汇总跨轮保留率、driver 成功率与任务类型趋势。同样零模型调用在核心内（native OCR 例外不参与 evo）。见 [神经进化](docs/neuro-evolution.md) 与 [RSI 循环](docs/rsi-loop.md)。
- WikiSkill 技能经验层：`state/skills/ledger.json` 持久保存 active skills、patterns/logs/impact 与 proposals；`skill-snapshot`/`skill-trace-*`/`skill-wiki-apply`/`skill-proposal-*`/`skill-rollback` 负责轨迹入账、提案 gating 与技能回滚；wiki 永不随技能回滚，推理/提案/评测仍在宿主。见 [技能进化](docs/skill-evolution.md)。
- 独立观测面板：`scripts/dashboard.py` 生成单文件 HTML，展示知识库、记忆、梦境/RSI、情感/进化四维状态、进度与事件日志，不显示正文，也不依赖 Web 服务或网络。`scripts/dashboard.sh --vault /abs/vault --serve` 可一键启动 loopback 面板。见 [观测面板](docs/dashboard.md)。
- 精简 Web 服务直接提供编译后的阅读页及 status/pages/page/search/tree/topics/lint JSON 接口，固定启动时指定的 vault；search 的预算、图扩展、去重/配额策略、向量与 provider 参数与 native 引擎对齐；`lint` 可在正文漂移或缓存损坏时返回只读诊断。见 [Web 服务说明](docs/web.md)。
- `scripts/release.py` 生成包含 CLI/MCP、精简 Web/监听适配器、协议文档、许可、逐文件清单和 SHA-256 的确定性 native 分发包；本机已构建 OCR 适配器时放入 `bin/`；嵌入构建自带 runtime，非嵌入构建才附带平台运行库（否则保持手工抽取回退）。它只打包当前主机已构建的目标，不宣称跨平台交叉编译。见 [分发说明](docs/release.md)。
- `.github/workflows/verify.yml` 拆成 `verify` 与 `release` 两个 job：前者跑 `./scripts/verify.sh` 全量验证，后者独立构建并上传 `memorycorridor-native-linux` 分发包，避免 240 分钟单 job 预算被打包耗尽。CI 早期 26 次运行全部失败，依次败于注册表依赖解析（工作流缺依赖安装步骤）、新版工具链移除无参数 `moon install`、latest 工具链把 `to_json()` 弃用告警在 `--deny-warn` 下变成错误；修复后按 `.moonbit-version` 固定工具链。Linux 证据已取得：[运行 41054173804](https://github.com/asdshuaishuai/MemoryCorridor/actions/runs/41054173804)（2026-10-30）起 Ubuntu job 连续绿并产出 Linux 分发包 artifact。Windows 原生 CI job 与 `platform/fs.c`/`platform/socket.c` 的 Windows 分支已随 WASM 为核心的架构转向移除：跨平台交付由「任意 WASM 运行时 + 薄宿主」承担（见 [WASM 接口](docs/wasm.md)），Windows native 运行时证据不再作为交付目标。见 [CI 说明](docs/ci.md)。
- `scripts/scale_benchmark.py` 可在真实临时 vault 上测量不同规模的关键词/暴力向量/混合检索和 vault 锁竞争；结果是本机诊断基线，不是跨平台 SLA。见 [规模说明](specs/engine/scale.md)。
- OKF v0.2 与普通 Markdown 可从 `imports/*` 导入、向 `exports/*` 导出；原始文件、未知元数据和断链审核记录保留，导出拒绝覆盖冲突。见 [互操作设计](specs/engine/interop.md)。

需要已安装 MoonBit 工具链；当前验证 macOS/POSIX。首次构建（克隆后先同步注册表索引，`moon.mod` 声明的依赖由构建命令按需拉取）：

```sh
moon update
moon build --target native cli mcp
mkdir -p /tmp/my-vault
_build/native/debug/build/cli/cli.exe
```

在该进程输入：

```json
{"op":"init","vault":"/tmp/my-vault","purpose":"研究目标"}
{"op":"list-tools"}
```

将资料放进 `/tmp/my-vault/raw/` 后调用 scan，通过 context / analysis-submit / draft-submit / commit 完成摄入（draft-submit 把结构化页面写入 staging，commit 校验并发布）。参数、页面格式、监听和失败恢复详见 [协议与工单](docs/protocol.md)。外部模型由宿主提供；PDF/图片抽取由 native 宿主本地 OCR 适配器完成。

运行精简 Web 服务：

```sh
python3 scripts/make_demo.py /tmp/corridor-demo
_build/native/debug/build/web/web.exe /tmp/corridor-demo --port 8768
```

浏览器打开 `http://127.0.0.1:8768/`。也可直接离线打开 `.corridor/viewer.html`。页面源仍是 vault 中的 `views/library.mbt.md`，没有独立前端项目。demo 同时包含四份概念页与一份主题综述页、七条记忆笔记（其中一条绑定 raw 来源，`dating-a`/`dating-b` 构成同条件冲突组，`reworded-a`/`reworded-b` 是仅标点不同的合并候选）、一个开放的研究工单，以及该工单冻结后新增材料造成的 baseline-drift，可直接试 `topics`、`memory-prefetch`（可用 `page` 指定某一页作种子）、`inbox`、`memory-list`、`memory-conflicts`、`memory-candidates` 和 `read-source`：

```sh
_build/native/debug/build/cli/cli.exe <<'EOF'
{"op":"topics","vault":"/tmp/corridor-demo"}
{"op":"memory-prefetch","vault":"/tmp/corridor-demo","page":"overview"}
{"op":"inbox","vault":"/tmp/corridor-demo"}
{"op":"memory-list","vault":"/tmp/corridor-demo"}
{"op":"memory-conflicts","vault":"/tmp/corridor-demo"}
{"op":"memory-candidates","vault":"/tmp/corridor-demo"}
{"op":"read-source","vault":"/tmp/corridor-demo","id":"raw/项目方案.md","start":0,"end":19}
EOF
```

验证入口为 `./scripts/verify.sh`（仅 WASM 实例化 e2e 需要 Node.js 22+ 作为 JS 引擎宿主，可通过 NODE_BINARY 指定；浏览器检查是纯 Python 标准库实现，不再需要 Node）。已验证纯函数测试、真实磁盘/编译器/进程锁与恢复、MCP 生命周期和字典/schema 对账、WASM 双产物，以及实际浏览器中的宽屏/手机 Web 交互。源码占比由 `scripts/source_audit.py` 检查，计入 C/Python/JavaScript 适配及内嵌 JS/CSS，排除测试、文档、生成样例和用户数据，门槛为 MoonBit >85%。

[富文本宽屏截图](docs/reading-rich-wide.png) · [富文本手机截图](docs/reading-rich-mobile.png) · [真实项目检索小样报告](docs/quality-report.json) · [模型生成知识双领域对照](docs/model-quality-report.json) · [分期验收册](docs/acceptance.md) · [WASM 边界](docs/wasm.md)

质量报告使用固定问题和人工参考页，只验证该真实项目样本的检索/来源装配；尚不证明模型生成知识的语义正确率，也不以小样推断普遍效果。首版视觉页面使用受控 `.mbt.md` DSL；WASM 持久文件系统、多平台分发与广泛质量/成本验收按后续阶段推进。

MIT；独立实现，无 llm_wiki 的 GPL 代码继承。许可与来源说明见 [NOTICE](NOTICE)。
