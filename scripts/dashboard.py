#!/usr/bin/env python3
"""Generate one self-contained observability panel for a MemoryCorridor vault.

The panel shows only status/progress and the engine event log: no page bodies,
memory note text, dream note text, or emotion prose. It is a single HTML file
with inline CSS/JS, generated from read-only CLI operations, so it can be
opened without the web service or any network access.

Run:
  python3 -I scripts/dashboard.py --vault /abs/vault
  python3 -I scripts/dashboard.py --vault /abs/vault --workspace <id>

Default output: <vault>/.corridor/dashboard.html
"""
import argparse
import html
import http.server
import json
import os
import subprocess
import sys
import tempfile
import threading
import webbrowser
from datetime import datetime, timezone
from pathlib import Path

REPO = Path(__file__).resolve().parents[1]
DEFAULT_CLI = REPO / "_build/native/debug/build/cli/cli.exe"


def invoke(cli, vault, op, **fields):
    request = {"op": op, "vault": str(vault), **fields}
    process = subprocess.run(
        [str(cli)],
        input=json.dumps(request, ensure_ascii=False) + "\n",
        capture_output=True,
        text=True,
        timeout=120,
        env={**os.environ, "MEMORYCORRIDOR_OCR": "off"},
    )
    try:
        value = json.loads(process.stdout.strip().splitlines()[-1])
    except (IndexError, json.JSONDecodeError):
        return {"error": "invalid_cli_response", "stderr": process.stderr[-500:]}
    if not value.get("ok"):
        return {"error": value.get("error_code") or value.get("error") or "operation_failed"}
    return value.get("result")


def number(value, default=0):
    return value if isinstance(value, (int, float)) and not isinstance(value, bool) else default


def pct(numerator, denominator):
    denominator = number(denominator)
    return round(100.0 * number(numerator) / denominator, 1) if denominator else 0.0


def category(op):
    if isinstance(op, str):
        if op.startswith("memory-"):
            return "memory"
        if op.startswith("dream-"):
            return "dream"
        if op.startswith("evo-"):
            return "emotion"
    return "knowledge"


def short(value, limit=20):
    text = str(value or "")
    return text if len(text) <= limit else text[: limit - 1] + "…"


def collect(cli, vault, workspace):
    result = {"generated_at": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
              "vault_label": vault.name or str(vault), "errors": []}
    workspaces = invoke(cli, vault, "workspace-list")
    if "error" in workspaces:
        result["errors"].append("workspace-list: " + workspaces["error"])
        workspaces = {"workspaces": [], "count": 0}
    rows = workspaces.get("workspaces", [])
    selected = workspace
    if not selected and len(rows) == 1:
        selected = rows[0].get("id")
    result["workspace"] = selected or ""
    result["workspace_count"] = workspaces.get("count", len(rows))
    result["workspace_path"] = next((row.get("path", "") for row in rows
                                     if row.get("id") == selected), "")

    status = invoke(cli, vault, "status", **({"workspace": selected} if selected else {}))
    if "error" in status:
        result["errors"].append("status: " + status["error"])
        status = {}
    lint = invoke(cli, vault, "lint")
    if "error" in lint:
        result["errors"].append("lint: " + lint["error"])
        lint = {}
    violations = lint.get("violations", []) if isinstance(lint, dict) else []
    severity = {"error": 0, "warning": 0, "info": 0}
    for row in violations:
        level = row.get("severity", "warning")
        severity[level] = severity.get(level, 0) + 1

    orders = status.get("orders", []) if isinstance(status, dict) else []
    phases = {}
    for row in orders:
        phase = row.get("phase", "unknown") if isinstance(row, dict) else "unknown"
        phases[phase] = phases.get(phase, 0) + 1
    memory = status.get("memory", {}) if isinstance(status, dict) else {}
    result["knowledge"] = {
        "validation": status.get("validation", "unknown"),
        "index_cache": status.get("index_cache", "unknown"),
        "pages": number(status.get("pages")),
        "sources": number(status.get("sources")),
        "active_sources": number(status.get("active_sources")),
        "stale_pages": number(status.get("stale_pages")),
        "pending_reviews": number(status.get("pending_reviews")),
        "pending_research": number(status.get("pending_research")),
        "pending_suggestions": number(status.get("pending_suggestions")),
        "lint_errors": severity.get("error", 0),
        "lint_warnings": severity.get("warning", 0),
        "orders": phases,
        "providers": status.get("providers", {}),
    }
    result["memory"] = {
        "active": number(memory.get("active")),
        "archived": number(memory.get("archived")),
        "superseded": number(memory.get("superseded")),
        "invalid": number(memory.get("invalid")),
        "drifted": number(memory.get("drifted")),
        "conflicted": number(memory.get("conflicted")),
    }

    dream = invoke(cli, vault, "dream-retro")
    if "error" in dream:
        result["errors"].append("dream-retro: " + dream["error"])
        dream = {}
    result["dream"] = {
        "rounds": dream.get("rounds", {}),
        "retention_rate": number(dream.get("retention_rate")),
        "deltas": dream.get("deltas", {}),
        "work": dream.get("work", {}),
        "notes": dream.get("dream_notes", {}),
        "last": dream.get("last"),
    }

    policy = invoke(cli, vault, "evo-policy")
    if "error" in policy:
        result["errors"].append("evo-policy: " + policy["error"])
        result["emotion"] = {"enabled": False, "initialized": False, "state": "unavailable"}
    elif not policy.get("enabled"):
        result["emotion"] = {"enabled": False, "initialized": False, "state": "disabled"}
    else:
        evo = invoke(cli, vault, "evo-status")
        if "error" in evo:
            result["errors"].append("evo-status: " + evo["error"])
            result["emotion"] = {"enabled": True, "initialized": False, "state": evo["error"]}
        else:
            state = evo.get("state", {}) if isinstance(evo, dict) else {}
            result["emotion"] = {
                "enabled": True,
                "initialized": bool(evo.get("initialized")),
                "state": "active" if evo.get("initialized") else "uninitialized",
                "generation": number(evo.get("generation")),
                "population": evo.get("population", {}),
                "window": evo.get("window", {}),
                "last": evo.get("last"),
                "delta": evo.get("delta"),
                "fossils": number(evo.get("fossils")),
                "extinctions": number(evo.get("extinctions")),
                "regressions": number(evo.get("regressions")),
                "rollbacks": number(evo.get("rollbacks")),
                "pending_human_gate": bool(evo.get("pending_human_gate")),
                "emotion": state.get("emotion", []),
                "impulse": state.get("impulse", 0.0),
            }

    logs = invoke(cli, vault, "read-log", limit=200)
    if "error" in logs:
        result["errors"].append("read-log: " + logs["error"])
        logs = []
    result["logs"] = [{
        "id": row.get("id", "") if isinstance(row, dict) else "",
        "op": row.get("op", "") if isinstance(row, dict) else "",
        "at": row.get("at", "") if isinstance(row, dict) else "",
        "category": category(row.get("op", "") if isinstance(row, dict) else ""),
    } for row in logs if isinstance(row, dict)]
    result["log_counts"] = {kind: sum(1 for row in result["logs"] if row["category"] == kind)
                            for kind in ("knowledge", "memory", "dream", "emotion")}
    return result


def metric(label, value, tone=""):
    return (f'<div class="metric {tone}"><span>{html.escape(label)}</span>'
            f'<strong>{html.escape(str(value))}</strong></div>')


def bar(label, numerator, denominator):
    value = pct(numerator, denominator)
    return (f'<div class="progress"><div class="progress-head"><span>{html.escape(label)}</span>'
            f'<b>{value:.1f}%</b></div><div class="track"><i style="width:{value:.1f}%"></i></div></div>')


def render(data):
    k = data["knowledge"]
    m = data["memory"]
    d = data["dream"]
    e = data["emotion"]
    rounds = d.get("rounds") or {}
    work = d.get("work") or {}
    notes = d.get("notes") or {}
    population = e.get("population") or {}
    window = e.get("window") or {}
    log_rows = []
    for row in data["logs"]:
        log_rows.append(
            '<tr data-kind="%s"><td>%s</td><td><code>%s</code></td><td>%s</td><td>%s</td></tr>' % (
                html.escape(row["category"]), html.escape(row["at"] or "—"),
                html.escape(row["op"] or "unknown"), html.escape(row["category"]),
                html.escape(short(row["id"], 16))))
    errors = "".join(f"<li>{html.escape(x)}</li>" for x in data["errors"])
    error_block = f'<aside class="errors"><b>读取告警</b><ul>{errors}</ul></aside>' if errors else ""
    selected = html.escape(short(data.get("workspace") or "未指定", 18))
    raw_path = data.get("workspace_path") or "—"
    wk_path = html.escape(short(Path(raw_path).name if raw_path != "—" else raw_path, 22))
    emotion_axes = e.get("emotion") or [0, 0, 0]
    axes_html = "".join(
        f'<div class="axis"><span>{label}</span><b>{number(value):+.2f}</b>'
        f'<i><em style="left:calc(50% + {max(-50, min(50, number(value) * 50)):.1f}%)"></em></i></div>'
        for label, value in zip(("效价", "唤醒", "支配"), list(emotion_axes)[:3]))
    last = e.get("last") or {}
    body = f'''<!doctype html>
<html lang="zh-CN">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3E%3Ccircle cx='8' cy='8' r='7' fill='%234fd1c5'/%3E%3C/svg%3E">
<title>MemoryCorridor · 观测面板</title>
<style>
:root {{ --bg:#0b1016; --panel:#121a23; --panel2:#17222d; --line:#263545; --text:#d9e3ee; --muted:#8295a8; --cyan:#4fd1c5; --blue:#74a9ff; --amber:#f6c177; --red:#ff7a85; --green:#7ee787; }}
* {{ box-sizing:border-box; }}
body {{ margin:0; background:radial-gradient(circle at 20% -10%,#17304a 0,transparent 35%),var(--bg); color:var(--text); font:14px/1.5 -apple-system,BlinkMacSystemFont,"Segoe UI","PingFang SC",sans-serif; }}
main {{ max-width:1380px; margin:0 auto; padding:28px 22px 60px; }}
header {{ display:flex; justify-content:space-between; gap:20px; align-items:flex-end; border-bottom:1px solid var(--line); padding-bottom:18px; margin-bottom:22px; }}
h1 {{ font-size:24px; margin:0; letter-spacing:.02em; }}
h2 {{ font-size:15px; margin:0 0 16px; color:#eaf2fb; }}
.sub {{ color:var(--muted); margin-top:5px; font-size:12px; }}
button {{ background:var(--panel2); color:var(--text); border:1px solid var(--line); border-radius:7px; padding:8px 12px; cursor:pointer; }}
button:hover {{ border-color:var(--cyan); }}
.grid {{ display:grid; grid-template-columns:repeat(4,minmax(0,1fr)); gap:16px; }}
.card {{ background:linear-gradient(160deg,var(--panel),#101821); border:1px solid var(--line); border-radius:12px; padding:17px; min-height:315px; box-shadow:0 12px 30px #0003; overflow:hidden; }}
.card.knowledge {{ border-top:3px solid var(--blue); }}
.card.memory {{ border-top:3px solid var(--cyan); }}
.card.dream {{ border-top:3px solid var(--amber); }}
.card.emotion {{ border-top:3px solid var(--red); }}
.big {{ display:flex; align-items:flex-end; gap:8px; margin:4px 0 14px; }}
.big strong {{ font-size:34px; line-height:1; letter-spacing:-.03em; }}
.big span {{ color:var(--muted); font-size:12px; margin-bottom:5px; }}
.metrics {{ display:grid; grid-template-columns:1fr 1fr; gap:8px; }}
.metric {{ background:#0d151d; border:1px solid #1f2c39; border-radius:8px; padding:8px 9px; }}
.metric span {{ display:block; color:var(--muted); font-size:11px; }}
.metric strong {{ font-size:16px; }}
.metric.red strong {{ color:var(--red); }}
.progress {{ margin-top:15px; }}
.progress-head {{ display:flex; justify-content:space-between; color:var(--muted); font-size:11px; margin-bottom:5px; }}
.progress-head b {{ color:var(--text); font-weight:500; }}
.track {{ height:7px; background:#0a1118; border-radius:8px; overflow:hidden; }}
.track i {{ display:block; height:100%; background:linear-gradient(90deg,var(--cyan),var(--blue)); border-radius:8px; }}
.badge {{ display:inline-block; max-width:100%; overflow:hidden; text-overflow:ellipsis; white-space:nowrap; border:1px solid var(--line); border-radius:999px; padding:2px 8px; font-size:11px; color:var(--muted); margin:0 5px 5px 0; vertical-align:bottom; }}
.badge.ok {{ color:var(--green); border-color:#2d5139; }}
.badge.warn {{ color:var(--amber); border-color:#5b4630; }}
.axis {{ margin-top:9px; }}
.axis span {{ color:var(--muted); font-size:11px; }}
.axis b {{ float:right; font-weight:500; font-size:12px; }}
.axis i {{ display:block; height:5px; background:#0a1118; border-radius:4px; position:relative; margin-top:4px; }}
.axis em {{ position:absolute; width:5px; height:5px; border-radius:50%; background:var(--red); }}
.logs {{ margin-top:22px; background:var(--panel); border:1px solid var(--line); border-radius:12px; overflow:hidden; }}
.logs-head {{ display:flex; align-items:center; justify-content:space-between; gap:12px; padding:15px 17px; border-bottom:1px solid var(--line); }}
.filters {{ display:flex; gap:6px; flex-wrap:wrap; }}
.filters button {{ padding:5px 9px; font-size:11px; }}
.filters button.active {{ border-color:var(--cyan); color:var(--cyan); }}
.table-wrap {{ max-height:430px; overflow:auto; }}
table {{ width:100%; border-collapse:collapse; font-size:12px; }}
th, td {{ text-align:left; padding:9px 14px; border-bottom:1px solid #1c2834; white-space:nowrap; }}
th {{ color:var(--muted); font-weight:500; position:sticky; top:0; background:#121a23; }}
td code {{ color:var(--cyan); }}
.errors {{ margin:18px 0; padding:12px 16px; border:1px solid #5b3035; background:#241318; border-radius:9px; color:#ffb8be; }}
.errors ul {{ margin:6px 0 0; padding-left:20px; }}
.legend {{ color:var(--muted); font-size:11px; }}
@media (max-width:1050px) {{ .grid {{ grid-template-columns:1fr 1fr; }} }}
@media (max-width:650px) {{ .grid {{ grid-template-columns:1fr; }} header {{ align-items:flex-start; flex-direction:column; }} }}
</style>
</head>
<body><main>
<header><div><h1>MemoryCorridor <span style="color:var(--cyan)">观测面板</span></h1>
<div class="sub">vault: {html.escape(data["vault_label"])} · workspace: {selected} · generated: {html.escape(data["generated_at"])}</div></div>
<div class="legend">只读快照 · 不含页面/记忆正文 · 引擎事件日志</div></header>
{error_block}
<section class="grid">
<article class="card knowledge"><h2>知识库</h2>
<div class="big"><strong>{k["pages"]}</strong><span>pages / {k["sources"]} sources</span></div>
<div><span class="badge {'ok' if k["validation"] == 'valid' else 'warn'}">{html.escape(k["validation"])}</span><span class="badge">{html.escape(k["index_cache"])}</span></div>
<div class="metrics">{metric("活跃来源", k["active_sources"])}{metric("陈旧页面", k["stale_pages"], "red" if k["stale_pages"] else "")}{metric("待审核", k["pending_reviews"])}{metric("lint", f'{k["lint_errors"]}E / {k["lint_warnings"]}W', "red" if k["lint_errors"] else "")}</div>
{bar("来源有效率", k["active_sources"], k["sources"])}
<div style="margin-top:12px" class="muted">{metric("待研究", k["pending_research"])}{metric("待建议", k["pending_suggestions"])}</div>
</article>
<article class="card memory"><h2>记忆</h2>
<div class="big"><strong>{m["active"]}</strong><span>active notes</span></div>
<div><span class="badge">{selected}</span><span class="badge">{wk_path}</span></div>
<div class="metrics">{metric("已归档", m["archived"])}{metric("已替代", m["superseded"])}{metric("失效", m["invalid"], "red" if m["invalid"] else "")}{metric("漂移", m["drifted"], "red" if m["drifted"] else "")}{metric("冲突", m["conflicted"], "red" if m["conflicted"] else "")}{metric("工作区数", data["workspace_count"])}</div>
{bar("活跃占比", m["active"], m["active"] + m["archived"] + m["superseded"])}
</article>
<article class="card dream"><h2>梦境 / RSI</h2>
<div class="big"><strong>{rounds.get("total", 0)}</strong><span>rounds · {rounds.get("open", 0)} open</span></div>
<div><span class="badge">{rounds.get("retained", 0)} retained</span><span class="badge">{rounds.get("rejected", 0)} rejected</span><span class="badge">{notes.get("proposed", 0)} notes proposed</span></div>
<div class="metrics">{metric("保留率", f'{pct(rounds.get("retained", 0), rounds.get("retained", 0) + rounds.get("rejected", 0)):.1f}%')}{metric("工作 pending", work.get("pending", 0))}{metric("工作 done", work.get("done", 0))}{metric("笔记 applied", notes.get("applied", 0))}</div>
{bar("轮次保留率", rounds.get("retained", 0), rounds.get("retained", 0) + rounds.get("rejected", 0))}
</article>
<article class="card emotion"><h2>情感 / 进化</h2>
<div class="big"><strong>{e.get("generation", 0)}</strong><span>generation · {html.escape(str(e.get("state", "")))}</span></div>
<div><span class="badge {'ok' if e.get("enabled") else 'warn'}">{'enabled' if e.get("enabled") else 'disabled'}</span><span class="badge">{'initialized' if e.get("initialized") else 'uninitialized'}</span><span class="badge">{'gate pending' if e.get("pending_human_gate") else 'no gate'}</span></div>
{axes_html}
<div class="metrics">{metric("alive", population.get("alive", 0))}{metric("lethal", population.get("lethal", 0))}{metric("fossils", e.get("fossils", 0))}{metric("rollbacks", e.get("rollbacks", 0))}</div>
{bar("窗口", window.get("have", 0), window.get("capacity", 0))}
</article>
</section>
<section class="logs"><div class="logs-head"><div><h2 style="margin:0">事件日志</h2><div class="sub">最近 {len(data["logs"])} 条 · 只显示事件元数据</div></div><div class="filters">
<button class="active" data-filter="all">全部</button>''' + "".join(
        f'<button data-filter="{kind}">{label} {data["log_counts"].get(kind, 0)}</button>'
        for kind, label in (("knowledge", "知识"), ("memory", "记忆"), ("dream", "梦境"), ("emotion", "情感"))) + '''
</div></div><div class="table-wrap"><table><thead><tr><th>时间</th><th>事件</th><th>维度</th><th>id</th></tr></thead><tbody>''' + "".join(log_rows) + '''</tbody></table></div></section>
</main>
<script>
const buttons = document.querySelectorAll('.filters button');
const rows = document.querySelectorAll('tbody tr');
for (const button of buttons) button.addEventListener('click', () => {
  for (const other of buttons) other.classList.toggle('active', other === button);
  const filter = button.dataset.filter;
  for (const row of rows) row.style.display = filter === 'all' || row.dataset.kind === filter ? '' : 'none';
});
</script>
</body></html>'''
    return body


def main():
    parser = argparse.ArgumentParser(description="Generate a standalone MemoryCorridor observability panel")
    parser.add_argument("--vault", required=True, type=Path)
    parser.add_argument("--workspace", default="")
    parser.add_argument("--cli", type=Path, default=DEFAULT_CLI)
    parser.add_argument("--out", type=Path, default=None)
    parser.add_argument("--serve", action="store_true", help="serve a live loopback dashboard")
    parser.add_argument("--port", type=int, default=8766)
    parser.add_argument("--open", action="store_true", help="open the served URL in a browser")
    args = parser.parse_args()
    vault = args.vault.resolve()
    if not vault.is_dir():
        raise SystemExit(f"vault not found: {vault}")
    if not args.cli.is_file():
        raise SystemExit(f"CLI not found: {args.cli} (build it first)")
    cli = args.cli.resolve()
    workspace = args.workspace.strip()
    data = collect(cli, vault, workspace)
    document = render(data)
    out = args.out or (vault / ".corridor/dashboard.html")
    out = out.resolve()
    out.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile("w", encoding="utf-8", dir=out.parent,
                                     prefix=".dashboard-", suffix=".tmp", delete=False) as handle:
        handle.write(document)
        temp = Path(handle.name)
    os.replace(temp, out)
    summary = {"ok": True, "out": str(out), "bytes": len(document.encode("utf-8")),
               "workspace": data.get("workspace", ""), "logs": len(data["logs"])}
    if not args.serve:
        print(json.dumps(summary, ensure_ascii=False))
        return

    class Handler(http.server.BaseHTTPRequestHandler):
        def do_GET(self):
            if self.path.split("?", 1)[0] not in ("/", "/index.html"):
                if self.path.split("?", 1)[0] == "/healthz":
                    body = json.dumps({"ok": True, "vault": vault.name}, ensure_ascii=False).encode()
                    self.send_response(200)
                    self.send_header("Content-Type", "application/json; charset=utf-8")
                    self.send_header("Content-Length", str(len(body)))
                    self.send_header("Cache-Control", "no-store")
                    self.end_headers()
                    self.wfile.write(body)
                else:
                    self.send_error(404)
                return
            try:
                fresh = render(collect(cli, vault, workspace))
            except Exception as error:
                body = ("dashboard read failed: " + str(error)).encode("utf-8")
                self.send_response(502)
                self.send_header("Content-Type", "text/plain; charset=utf-8")
                self.send_header("Content-Length", str(len(body)))
                self.end_headers()
                self.wfile.write(body)
                return
            body = fresh.encode("utf-8")
            self.send_response(200)
            self.send_header("Content-Type", "text/html; charset=utf-8")
            self.send_header("Content-Length", str(len(body)))
            self.send_header("Cache-Control", "no-store")
            self.end_headers()
            self.wfile.write(body)

        def log_message(self, fmt, *args):
            return

    server = http.server.ThreadingHTTPServer(("127.0.0.1", args.port), Handler)
    url = f"http://127.0.0.1:{server.server_address[1]}/"
    print(json.dumps({**summary, "url": url, "serving": True}, ensure_ascii=False), flush=True)
    if args.open:
        threading.Thread(target=webbrowser.open, args=(url,), daemon=True).start()
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        server.server_close()


if __name__ == "__main__":
    main()
