#!/usr/bin/env python3
"""Standalone observability dashboards: all four dimensions, event logs, no content."""
import json
import socket
import subprocess
import sys
import tempfile
import urllib.request
from pathlib import Path

REPO = Path(__file__).resolve().parents[1]
EXE = REPO / "_build/native/debug/build/cli/cli.exe"
PAGE_SENTINEL = "页面正文不可出现在面板"
MEMORY_SENTINEL = "记忆正文不可出现在面板"


def call(root, op, error=None, **fields):
    process = subprocess.run(
        [str(EXE)], input=json.dumps({"op": op, "vault": str(root), **fields}, ensure_ascii=False) + "\n",
        capture_output=True, text=True, timeout=120, check=True)
    value = json.loads(process.stdout)
    if error is None:
        assert value["ok"], value
        return value["result"]
    assert not value["ok"] and error in value["error"], value
    return value


def main():
    if not EXE.exists():
        print("SKIP dashboard_e2e: build the native CLI first")
        return 0
    with tempfile.TemporaryDirectory(prefix="corridor-dashboard-") as work:
        root = Path(work) / "vault"
        root.mkdir()
        call(root, "init", purpose="观测面板验收")
        (root / "raw").mkdir(exist_ok=True)
        (root / "raw/dashboard.md").write_text(PAGE_SENTINEL + "\n", encoding="utf-8")
        order = call(root, "scan")["orders"][0]
        context = call(root, "context", order=order)
        call(root, "analysis-submit", order=order, context_token=context["context_token"],
             analysis={"entities": [], "concepts": [], "conflicts": [], "summary": "dashboard"})
        staging = root / "staging" / order
        staging.mkdir(exist_ok=True)
        (staging / "page.md").write_text(
            '---\ntype: concept\ntitle: 观测页\nsources: ["raw/dashboard.md"]\n---\n' + PAGE_SENTINEL + "\n",
            encoding="utf-8")
        call(root, "commit", order=order,
             pages=[{"id": "concepts/dashboard", "path": "wiki/concepts/dashboard.md",
                     "staged": f"staging/{order}/page.md"}], at="2026-11-30T00:00:00Z")
        call(root, "rebuild")
        workspace = call(root, "workspace-open", path=str(root / "workspace"),
                         at="2026-11-30T00:00:00Z")["id"]
        call(root, "memory-submit", kind="preference", scope="project", workspace=workspace,
             text=MEMORY_SENTINEL, conditions=[], sources=[], at="2026-11-30T00:00:00Z",
             key="dashboard-memory")
        before = call(root, "fingerprints")["vault"]
        out = Path(work) / "dashboard.html"
        process = subprocess.run(
            [sys.executable, "-I", str(REPO / "scripts/dashboard.py"),
             "--vault", str(root), "--workspace", workspace, "--out", str(out)],
            capture_output=True, text=True, timeout=180)
        assert process.returncode == 0, process.stderr
        document = out.read_text(encoding="utf-8")
        for label in ("知识库", "记忆", "梦境 / RSI", "情感 / 进化", "事件日志",
                      "page", "sources", "active notes", "rounds", "generation", "ingest"):
            assert label in document, label
        assert PAGE_SENTINEL not in document
        assert MEMORY_SENTINEL not in document
        assert "<script src=" not in document and "<link rel=\"stylesheet\"" not in document
        assert "data-filter=\"memory\"" in document and "data-filter=\"emotion\"" in document
        assert call(root, "fingerprints")["vault"] == before, "dashboard reads changed the vault"

        # The documented one-command launcher must generate the same panel.
        launched = Path(work) / "launched.html"
        process = subprocess.run(
            [str(REPO / "scripts/dashboard.sh"), "--vault", str(root),
             "--workspace", workspace, "--out", str(launched)],
            capture_output=True, text=True, timeout=180)
        assert process.returncode == 0, process.stderr
        assert "事件日志" in launched.read_text(encoding="utf-8")
        assert PAGE_SENTINEL not in launched.read_text(encoding="utf-8")

        # The one-command launcher mode serves the same independent panel on
        # loopback and regenerates it per request.
        probe = socket.socket()
        probe.bind(("127.0.0.1", 0))
        port = probe.getsockname()[1]
        probe.close()
        server = subprocess.Popen(
            [sys.executable, "-I", str(REPO / "scripts/dashboard.py"),
             "--vault", str(root), "--workspace", workspace, "--out", str(out),
             "--serve", "--port", str(port)],
            stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        try:
            line = server.stdout.readline()
            assert line, server.stderr.read()
            info = json.loads(line)
            assert info["serving"] and info["url"].startswith("http://127.0.0.1:")
            live = urllib.request.urlopen(info["url"], timeout=10).read().decode("utf-8")
            assert "知识库" in live and "事件日志" in live and PAGE_SENTINEL not in live
        finally:
            server.terminate()
            server.wait(timeout=10)
        print("dashboard e2e: knowledge/memory/dream/emotion panels, event log, no-content, read-only and live server passed")

    return 0


if __name__ == "__main__":
    sys.exit(main())
