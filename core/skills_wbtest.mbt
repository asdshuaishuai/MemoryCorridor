// The skill ledger is authoritative, so its active-skill hashes must be
// recomputed from the stored name/skill/purpose rather than trusted as opaque
// metadata. This catches an external edit that preserves every shape field.

fn skill_ledger_for(sha : String) -> Json {
  let active : Json = { "name": "loop", "skill": "read state", "purpose": "avoid retries", "sha256": sha }
  {
    "version": 1, "iteration": 0, "generation": 1, "best_score": 0.7,
    "active": Json::array([active]), "previous": Json::null(),
    "patterns": Json::array([]), "logs": Json::array([]),
    "impact": Json::array([]), "proposals": Json::array([]),
    "updated_at": "2026-11-30T00:00:00Z",
  }
}

test "skill ledger rejects a forged active identity hash" {
  let hash = @base.hex_hash("skill-v1\nloop\nread state\navoid retries")
  validate_skill_ledger(skill_ledger_for(hash))
  let outcome = try {
    validate_skill_ledger(skill_ledger_for("0".repeat(64)))
    "accepted"
  } catch {
    @base.Fault(message) => message
  }
  assert_eq(outcome, "skill_hash_invalid")
}

fn skill_trace_identity(run : String, trajectory : String) -> Json {
  {
    "run": run, "task": "task", "trajectory": trajectory, "score": 0.5,
    "at": "2026-11-30T00:00:00Z", "skills_sha256": "0".repeat(64),
  }
}

fn skill_trace_for(id : String, run : String, trajectory : String) -> Json {
  {
    "version": 1, "id": id, "run": run, "task": "task", "trajectory": trajectory,
    "score": 0.5, "at": "2026-11-30T00:00:00Z", "skills_sha256": "0".repeat(64),
  }
}

test "skill trace id is the content address" {
  let identity = skill_trace_identity("run", "first")
  let id = @base.hex_hash(@base.canonical(identity))
  let entry : Entry = {
    id, path: "state/skills/raw/" + id + ".json", kind: "state", format: "json",
    sha256: "0".repeat(64), sources: [], stale: false,
  }
  validate_skill_trace(entry, skill_trace_for(id, "run", "first"))
  let outcome = try {
    validate_skill_trace(entry, skill_trace_for(id, "run", "edited"))
    "accepted"
  } catch {
    @base.Fault(message) => message
  }
  assert_eq(outcome, "skill_trace_identity_invalid")
}
