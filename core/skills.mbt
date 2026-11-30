// WikiSkill-style agent experience ledger.
//
// `state/skills/ledger.json` is the authoritative raw-free skill state: active
// skills, persistent wiki patterns/logs/impact, and proposals. Raw execution
// traces are immutable content-addressed records under `state/skills/raw/`.
// The engine validates shape/identity only; inference, maintainer, proposer and
// validation rollouts stay in the host.

fn skill_hash_ok(value : String) -> Bool {
  value.length() == 64 && value.iter().all(c => (c >= '0' && c <= '9') || (c >= 'a' && c <= 'f'))
}

fn skill_token(value : String, field : String) -> Unit raise @base.Fault {
  if value.is_empty() || value.length() > 128 || value.contains("\n") || value.contains("\r") {
    @base.fail("skill_" + field + "_invalid")
  }
}

fn skill_time(value : String, field : String) -> Unit raise @base.Fault {
  if value.length() < 10 || value.contains("\n") || value.contains("\r") {
    @base.fail("skill_" + field + "_invalid")
  }
}

fn skill_text(value : String, field : String, limit : Int) -> Unit raise @base.Fault {
  if value.is_empty() || value.length() > limit || value.contains("\u0000") || value.contains("\r") {
    @base.fail("skill_" + field + "_invalid")
  }
}

pub fn skill_identity(name : String, skill : String, purpose : String) -> String {
  @base.hex_hash("skill-v1\n" + name + "\n" + skill + "\n" + purpose)
}

fn skill_score(value : Json) -> Unit raise @base.Fault {
  match value {
    Number(n, ..) if n >= 0.0 && n <= 1.0 && n == n => ()
    _ => @base.fail("skill_score_invalid")
  }
}

fn skill_count(value : Json) -> Unit raise @base.Fault {
  match value {
    Number(n, ..) if n >= 0.0 && n == n.to_int().to_double() => ()
    _ => @base.fail("skill_counter_invalid")
  }
}

fn skill_active(value : Json, field : String) -> Unit raise @base.Fault {
  let rows = @base.array(value)
  if rows.length() > 32 { @base.fail("skill_active_count_invalid") }
  let seen : Map[String, Bool] = Map([])
  for row in rows {
    @base.keys(row, ["name", "skill", "purpose", "sha256"])
    let name = @base.text(@base.field(row, "name"))
    skill_token(name, "name")
    if seen.contains(name) { @base.fail("skill_duplicate_name") }
    seen[name] = true
    let skill = @base.text(@base.field(row, "skill"))
    let purpose = @base.text(@base.field(row, "purpose"))
    skill_text(skill, "skill", 65536)
    skill_text(purpose, "purpose", 65536)
    let sha = @base.text(@base.field(row, "sha256"))
    if !skill_hash_ok(sha) || sha != skill_identity(name, skill, purpose) {
      @base.fail("skill_hash_invalid")
    }
  }
  ignore(field)
}

fn skill_patterns(value : Json) -> Unit raise @base.Fault {
  let rows = @base.array(value)
  if rows.length() > 128 { @base.fail("skill_pattern_count_invalid") }
  let seen : Map[String, Bool] = Map([])
  for row in rows {
    @base.keys(row, ["id", "title", "body", "created_at", "updated_at"])
    let id = @base.text(@base.field(row, "id"))
    skill_token(id, "pattern_id")
    if seen.contains(id) { @base.fail("skill_duplicate_pattern") }
    seen[id] = true
    let title = @base.text(@base.field(row, "title"))
    if title.is_empty() || title.length() > 256 || title.contains("\n") || title.contains("\r") {
      @base.fail("skill_pattern_title_invalid")
    }
    skill_text(@base.text(@base.field(row, "body")), "pattern_body", 65536)
    skill_time(@base.text(@base.field(row, "created_at")), "pattern_created_at")
    skill_time(@base.text(@base.field(row, "updated_at")), "pattern_updated_at")
  }
}

fn skill_logs(value : Json) -> Unit raise @base.Fault {
  let rows = @base.array(value)
  if rows.length() > 512 { @base.fail("skill_log_count_invalid") }
  for row in rows {
    @base.keys(row, ["at", "event", "detail"])
    skill_time(@base.text(@base.field(row, "at")), "log_at")
    skill_token(@base.text(@base.field(row, "event")), "log_event")
    let detail = @base.text(@base.field(row, "detail"))
    if detail.length() > 1024 || detail.contains("\n") || detail.contains("\r") {
      @base.fail("skill_log_detail_invalid")
    }
  }
}

fn skill_impact(value : Json) -> Unit raise @base.Fault {
  let rows = @base.array(value)
  if rows.length() > 512 { @base.fail("skill_impact_count_invalid") }
  for row in rows {
    @base.keys(row, ["id", "name", "decision", "score", "at"])
    if !skill_hash_ok(@base.text(@base.field(row, "id"))) { @base.fail("skill_impact_id_invalid") }
    skill_token(@base.text(@base.field(row, "name")), "impact_name")
    if !["accepted", "rejected"].contains(@base.text(@base.field(row, "decision"))) {
      @base.fail("skill_impact_decision_invalid")
    }
    skill_score(@base.field(row, "score"))
    skill_time(@base.text(@base.field(row, "at")), "impact_at")
  }
}

fn skill_proposals(value : Json) -> Unit raise @base.Fault {
  let rows = @base.array(value)
  if rows.length() > 256 { @base.fail("skill_proposal_count_invalid") }
  let seen : Map[String, Bool] = Map([])
  for row in rows {
    @base.keys(row, ["id", "name", "skill", "purpose", "wiki_refs", "base_sha256",
      "status", "score", "created_at", "resolved_at"])
    let id = @base.text(@base.field(row, "id"))
    if !skill_hash_ok(id) || seen.contains(id) { @base.fail("skill_proposal_id_invalid") }
    seen[id] = true
    skill_token(@base.text(@base.field(row, "name")), "proposal_name")
    skill_text(@base.text(@base.field(row, "skill")), "proposal_skill", 65536)
    skill_text(@base.text(@base.field(row, "purpose")), "proposal_purpose", 65536)
    let refs = @base.strings(@base.field(row, "wiki_refs"))
    if refs.length() > 32 { @base.fail("skill_proposal_refs_invalid") }
    for pattern_ref in refs { skill_token(pattern_ref, "proposal_ref") }
    if !skill_hash_ok(@base.text(@base.field(row, "base_sha256"))) { @base.fail("skill_proposal_base_invalid") }
    let status = @base.text(@base.field(row, "status"))
    if !["pending", "resolved"].contains(status) { @base.fail("skill_proposal_status_invalid") }
    skill_time(@base.text(@base.field(row, "created_at")), "proposal_created_at")
    let score = @base.field(row, "score")
    let resolved = @base.field(row, "resolved_at")
    if status == "pending" {
      if score != Json::null() || resolved != Json::null() { @base.fail("skill_proposal_pending_invalid") }
    } else {
      skill_score(score)
      skill_time(@base.text(resolved), "proposal_resolved_at")
    }
  }
}

pub fn validate_skill_ledger(value : Json) -> Unit raise @base.Fault {
  @base.keys(value, ["version", "iteration", "generation", "best_score", "active", "previous",
    "patterns", "logs", "impact", "proposals", "updated_at"])
  if @base.field(value, "version") != Json::number(1.0) { @base.fail("skill_ledger_version_invalid") }
  skill_count(@base.field(value, "iteration"))
  skill_count(@base.field(value, "generation"))
  skill_score(@base.field(value, "best_score"))
  skill_active(@base.field(value, "active"), "active")
  match @base.field(value, "previous") {
    Null => ()
    Object(_) => {
      let previous = @base.field(value, "previous")
      @base.keys(previous, ["generation", "best_score", "active"])
      skill_count(@base.field(previous, "generation"))
      skill_score(@base.field(previous, "best_score"))
      skill_active(@base.field(previous, "active"), "previous")
    }
    _ => @base.fail("skill_previous_invalid")
  }
  skill_patterns(@base.field(value, "patterns"))
  skill_logs(@base.field(value, "logs"))
  skill_impact(@base.field(value, "impact"))
  skill_proposals(@base.field(value, "proposals"))
  skill_time(@base.text(@base.field(value, "updated_at")), "updated_at")
}

pub fn validate_skill_trace(entry : Entry, value : Json) -> Unit raise @base.Fault {
  @base.keys(value, ["version", "id", "run", "task", "trajectory", "score", "at", "skills_sha256"])
  if @base.field(value, "version") != Json::number(1.0) { @base.fail("skill_trace_version_invalid") }
  let id = @base.text(@base.field(value, "id"))
  if !skill_hash_ok(id) || entry.path != "state/skills/raw/" + id + ".json" {
    @base.fail("skill_trace_identity_invalid")
  }
  skill_token(@base.text(@base.field(value, "run")), "trace_run")
  skill_token(@base.text(@base.field(value, "task")), "trace_task")
  skill_text(@base.text(@base.field(value, "trajectory")), "trace_trajectory", 262144)
  skill_score(@base.field(value, "score"))
  skill_time(@base.text(@base.field(value, "at")), "trace_at")
  let skills_sha256 = @base.text(@base.field(value, "skills_sha256"))
  if !skill_hash_ok(skills_sha256) { @base.fail("skill_trace_skills_hash_invalid") }
  // The trace id is the content address of the six identity fields. Checking
  // only the filename would let an external edit keep a valid-looking name
  // while replacing the trajectory.
  let identity : Json = {
    "run": @base.field(value, "run"), "task": @base.field(value, "task"),
    "trajectory": @base.field(value, "trajectory"), "score": @base.field(value, "score"),
    "at": @base.field(value, "at"), "skills_sha256": skills_sha256,
  }
  if id != @base.hex_hash(@base.canonical(identity)) {
    @base.fail("skill_trace_identity_invalid")
  }
}
