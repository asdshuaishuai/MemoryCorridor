#!/usr/bin/env python3
"""Shared subprocess helpers for the CLI-driven e2e suites.

The suites keep their own assertions and fixtures; this module only removes the
repeated one-shot CLI invocation and page publication boilerplate. It is test
support, not a product adapter, and is never imported by the engine.
"""
import functools
import json
import subprocess
from pathlib import Path


def call_cli(exe, root, op, error=None, **fields):
    value = json.loads(subprocess.run(
        [str(exe)], input=json.dumps({"op": op, "vault": str(root), **fields}) + "\n",
        capture_output=True, text=True, check=True, timeout=60).stdout)
    if error is None:
        assert value["ok"], value
        return value["result"]
    assert not value["ok"] and error in value["error"], value
    return value


def bind_call(exe):
    """Return the common ``call(root, op, ...)`` signature for one CLI binary."""
    return functools.partial(call_cli, exe)


def publish_page(call, root, name, title, page_id, body, at, kind="concept"):
    """Run the two-step intake and publish one staged concept page.

    Returns the order id so callers that need it (branch probes) do not repeat
    the flow. If scan opened no order, look up an untouched order for the same
    source, matching the incremental publication path used by the suites.
    """
    root = Path(root)
    source = root / "raw" / name
    source.parent.mkdir(parents=True, exist_ok=True)
    source.write_text(body, encoding="utf-8")
    orders = call(root, "scan")["orders"]
    order = orders[0] if orders else next(
        row["id"] for row in call(root, "plan") if row["source"] == f"raw/{name}")
    context = call(root, "context", order=order)
    call(root, "analysis-submit", order=order, context_token=context["context_token"],
         analysis={"entities": [], "concepts": [title], "conflicts": [], "summary": title})
    staging = root / "staging" / order
    staging.mkdir(parents=True, exist_ok=True)
    (staging / "page.md").write_text(
        f"---\ntype: {kind}\ntitle: {title}\nsources: [\"raw/{name}\"]\n---\n{body}",
        encoding="utf-8")
    call(root, "commit", order=order,
         pages=[{"id": page_id, "path": f"wiki/{page_id}.md",
                 "staged": f"staging/{order}/page.md"}], at=at)
    return order
