#!/usr/bin/env python3
"""WikiSkill engine ledger: raw traces, persistent wiki, proposals, gating, rollback."""
import json
import subprocess
import sys
import tempfile
from pathlib import Path

REPO = Path(__file__).resolve().parents[1]
EXE = REPO / "_build/native/debug/build/cli/cli.exe"
AT = "2026-11-30T00:00:00Z"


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
        print("SKIP skills_e2e: build the native CLI first")
        return 0
    with tempfile.TemporaryDirectory(prefix="corridor-skills-") as work:
        root = Path(work) / "vault"
        root.mkdir()
        call(root, "init", purpose="技能经验沉淀")
        snap = call(root, "skill-snapshot")
        assert snap["initialized"] is False and snap["state_sha256"] == "", snap
        assert snap["active"] == [] and snap["patterns"] == [], snap
        call(root, "skill-proposal-submit", name="premature", skill="x", purpose="x",
             wiki_refs=[], at=AT, base_sha256="", error="skill_not_initialized")

        applied = call(root, "skill-wiki-apply", id="failure-loop", title="循环失败模式",
                       body="重复调用同一工具前先核对状态。", base_sha256="", at=AT)
        assert applied["created"] is True
        snap = call(root, "skill-snapshot")
        assert snap["initialized"] is True and snap["state_sha256"] == applied["state_sha256"], snap
        assert [p["id"] for p in snap["patterns"]] == ["failure-loop"], snap
        assert snap["logs"] and snap["logs"][-1]["event"] == "pattern", snap

        trace = call(root, "skill-trace-submit", run="run-1", task="task-1",
                     trajectory="thought -> tool -> retry -> answer", score=0.5,
                     at=AT, skills_sha256=snap["state_sha256"])
        assert trace["replayed"] is False
        replay = call(root, "skill-trace-submit", run="run-1", task="task-1",
                      trajectory="thought -> tool -> retry -> answer", score=0.5,
                      at=AT, skills_sha256=snap["state_sha256"])
        assert replay["replayed"] is True
        listed = call(root, "skill-trace-list", run="run-1", limit=10)
        assert listed["count"] == 1 and "trajectory" not in listed["traces"][0], listed
        full = call(root, "skill-trace-list", run="run-1", include_trajectory=True)
        assert full["traces"][0]["trajectory"].startswith("thought"), full

        proposal = call(root, "skill-proposal-submit", name="break-loop",
                        skill="当同一工具连续失败两次时，先读取状态再决定下一步。",
                        purpose="由 failure-loop pattern 驱动", wiki_refs=["failure-loop"],
                        at=AT, base_sha256=snap["state_sha256"])
        snap = call(root, "skill-snapshot")
        assert snap["active"] == [] and len(snap["proposals"]) == 1, snap
        call(root, "skill-proposal-submit", name="break-loop", skill="x", purpose="x",
             wiki_refs=["missing"], at=AT, base_sha256=snap["state_sha256"],
             error="skill_ref_missing")

        accepted = call(root, "skill-proposal-resolve", id=proposal["id"], decision="accepted",
                        score=0.7, at="2026-11-30T01:00:00Z")
        assert accepted["generation"] == 1 and accepted["best_score"] == 0.7, accepted
        snap = call(root, "skill-snapshot")
        assert len(snap["active"]) == 1 and snap["active"][0]["name"] == "break-loop", snap
        assert snap["impact"][-1]["decision"] == "accepted", snap

        # An external edit that keeps the shape but forges the content hash
        # must fail validation; restoring the exact bytes keeps the catalog
        # baseline intact.
        ledger_path = root / "state/skills/ledger.json"
        original = ledger_path.read_text(encoding="utf-8")
        forged = json.loads(original)
        forged["active"][0]["sha256"] = "0" * 64
        ledger_path.write_text(json.dumps(forged, ensure_ascii=False), encoding="utf-8")
        call(root, "verify", error="content_changed")
        ledger_path.write_text(original, encoding="utf-8")
        call(root, "rebuild")
        assert call(root, "verify")["violations"] == [], "restored ledger did not verify"

        worse = call(root, "skill-proposal-submit", name="break-loop", skill="weaker",
                     purpose="same", wiki_refs=["failure-loop"], at="2026-11-30T02:00:00Z",
                     base_sha256=snap["state_sha256"])
        call(root, "skill-proposal-resolve", id=worse["id"], decision="accepted",
             score=0.6, at="2026-11-30T02:01:00Z", error="skill_gate_not_improved")

        rejected = call(root, "skill-proposal-submit", name="other", skill="other skill",
                        purpose="other", wiki_refs=["failure-loop"], at="2026-11-30T03:00:00Z",
                        base_sha256=call(root, "skill-snapshot")["state_sha256"])
        call(root, "skill-proposal-resolve", id=rejected["id"], decision="rejected",
             score=0.9, at="2026-11-30T03:01:00Z")
        snap = call(root, "skill-snapshot")
        assert len(snap["active"]) == 1 and snap["active"][0]["name"] == "break-loop", snap
        assert any(p["id"] == rejected["id"] and p["status"] == "resolved" for p in snap["proposals"]), snap

        rolled = call(root, "skill-rollback", at="2026-11-30T04:00:00Z")
        assert rolled["rolled_back"] is True
        snap = call(root, "skill-snapshot")
        assert snap["active"] == [], snap
        assert [p["id"] for p in snap["patterns"]] == ["failure-loop"], snap
        assert len(snap["logs"]) >= 4 and snap["best_score"] == 0.0, snap
        call(root, "rebuild")
        assert call(root, "verify")["violations"] == [], "skill ledger failed verify"
        call(root, "lint")
        print("skills e2e: raw traces, persistent wiki, proposal gating, rejection, rollback and verify passed")
    return 0


if __name__ == "__main__":
    sys.exit(main())
