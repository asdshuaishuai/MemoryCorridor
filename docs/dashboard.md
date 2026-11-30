# 独立观测面板

`scripts/dashboard.py` 生成一个**完全独立的单文件 HTML**，只展示知识库、记忆、梦境/RSI、情感/进化的状态与进度，以及引擎事件日志。它不显示页面正文、记忆正文、梦境笔记正文或情感文本，也不依赖 Web 服务、外部 JS/CSS 或网络。

```sh
# 一次性生成独立 HTML
scripts/dashboard.sh --vault /abs/vault --workspace <workspace-id>

# 直接启动无需 Web 服务的 live 面板（仅 loopback）
scripts/dashboard.sh --vault /abs/vault --workspace <workspace-id> --serve --port 8766
# 或
python3 -I scripts/dashboard.py --vault /abs/vault --workspace <workspace-id> --serve
```

`--serve` 每次 HTTP 请求都重新读取只读 CLI op，页面可刷新；只绑定 `127.0.0.1`。默认输出：`<vault>/.corridor/dashboard.html`（可重建缓存，不属于知识目录）。省略 `--workspace` 时，若 vault 只有一个已登记工作区则自动选用；多个工作区时记忆计数保持未指定状态，避免跨工作区猜测。

## 面板内容

| 维度 | 展示 |
| --- | --- |
| 知识库 | 页面/来源数、活跃来源、陈旧页、待审核/研究/建议、lint 错误与警告、缓存校验 |
| 记忆 | active/archived/superseded、失效、漂移、冲突、工作区数 |
| 梦境 / RSI | 轮次总数/未闭合/保留/拒绝、保留率、工作 pending/done、梦境笔记计数 |
| 情感 / 进化 | enabled/initialized、generation、种群 alive/lethal、窗口、化石/回滚、效价/唤醒/支配 |
| 事件日志 | 最近 200 条 `read-log` 事件，按知识/记忆/梦境/情感过滤；只显示时间、事件名、维度和 id 前缀 |

## 边界

- 生成过程只调用只读 op：`workspace-list`、`status`、`lint`、`dream-retro`、`evo-policy`/`evo-status`、`read-log`；不改目录、页面、记忆或事件。
- 事件日志是引擎的 `state/events` 账本，不是第二份知识权威；`.corridor/dashboard.html` 是派生快照。
- `MEMORYCORRIDOR_OCR=off` 在面板读取期间固定，避免只读观测触发导入抽取。
- `scripts/dashboard.sh` 是给用户/Agent 的一键入口，CLI 缺失时先构建；`scripts/dashboard_e2e.py` 验证一键入口生成、四维面板、日志、无正文泄漏、无外部资源、只读指纹不变和 loopback live 服务；入 `quick_verify.sh` 与 `verify.sh`。
