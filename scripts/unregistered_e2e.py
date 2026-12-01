#!/usr/bin/env python3
"""Verify unregistered managed files are reported: state/, wiki/ and vectors/
hold data the catalog does not know about, so nothing reads, verifies, searches
or packs it. Directory-driven and pending-work locations stay unflagged."""
import json
from pathlib import Path
import tempfile
import sys
sys.path.insert(0, str(Path(__file__).resolve().parent))
from e2e_support import bind_call, publish_page

ROOT = Path(__file__).resolve().parents[1]
EXE = ROOT / "_build/native/debug/build/cli/cli.exe"


call = bind_call(EXE)


def orphans(root):
    return [row["path"] for row in call(root, "lint")["violations"]
            if row["predicate"] == "file_unregistered"]


def publish(root, name, title, page_id, body):
    return publish_page(call, root, name, title, page_id, body, at="2026-10-28T09:00:00Z")


with tempfile.TemporaryDirectory(prefix="memorycorridor-unregistered-") as temp:
    root = Path(temp)
    call(root, "init", purpose="研究陶瓷")
    publish(root, "ceramics.md", "陶瓷", "concepts/ceramics", "陶瓷正文。")
    call(root, "rebuild")
    # A healthy vault, including the engine-maintained wiki views, is clean.
    assert call(root, "lint")["status"] == "clean", call(root, "lint")["violations"]
    assert orphans(root) == []
    assert call(root, "verify")["cache"] == "valid"

    # Unreachable data in the three catalog-driven directories.
    (root / "wiki/stray.md").write_text(
        "---\ntype: concept\ntitle: 游离页\nsources: [\"raw/ceramics.md\"]\n---\n正文。\n")
    (root / "vectors/stray.json").write_text(
        '{"page":"concepts/ceramics","sha256":"' + "0" * 64 +
        '","space":{"id":"s","dimensions":1},"values":[1.0]}')
    (root / "state/events/stray.json").write_text('{"op":"forget"}')
    found = orphans(root)
    assert sorted(found) == ["state/events/stray.json", "vectors/stray.json",
                             "wiki/stray.md"], found
    rows = {row["path"]: row for row in call(root, "lint")["violations"]
            if row["predicate"] == "file_unregistered"}
    for row in rows.values():
        assert row["severity"] == "error"
        assert row["fix"].startswith("remove the orphan file")

    # Directory-driven and pending-work locations are deliberately not flagged.
    (root / "views/stray.mbt.md").write_text("# 游离视图\n")
    (root / "raw/stray.md").write_text("未登记来源\n")
    assert orphans(root) == sorted(found)
    # Pending material is work, reported by the inbox rather than as damage.
    assert "unscanned-source" in {row["kind"] for row in call(root, "inbox")["items"]}
    # Staging is recoverable input, so it stays out of the check as well.
    assert not any(path.startswith("staging/") for path in orphans(root))

    for path in ["wiki/stray.md", "vectors/stray.json", "state/events/stray.json",
                 "views/stray.mbt.md", "raw/stray.md"]:
        (root / path).unlink()
    assert orphans(root) == []
    assert call(root, "lint")["status"] == "clean"
    call(root, "rebuild")
    call(root, "verify")
    print("unregistered files: state/wiki/vectors flagged, views/raw/staging exempt passed")
