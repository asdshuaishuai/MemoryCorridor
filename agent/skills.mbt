// WikiSkill-style persistent skill evolution.
//
// The engine owns validation and commit plans only; inference, wiki
// maintenance, proposal generation and validation rollouts stay in the host.
// Active skills, wiki patterns/logs/impact and proposals live in one
// `state/skills/ledger.json`; raw execution traces are immutable
// content-addressed JSON records under `state/skills/raw/`.

const SKILL_LEDGER : String = "state/skills/ledger.json"

fn skill_token(value : String, field : String) -> Unit raise @base.Fault {
  if value.is_empty() || value.length() > 128 || value.contains("\n") || value.contains("\r") {
    @base.fail("skill_" + field + "_invalid")
  }
}

fn skill_time(value : String) -> Unit raise @base.Fault {
  if value.length() < 10 || value.contains("\n") || value.contains("\r") {
    @base.fail("skill_time_invalid")
  }
}

fn skill_hash_ok(value : String) -> Bool {
  value.length() == 64 && value.iter().all(c => (c >= '0' && c <= '9') || (c >= 'a' && c <= 'f'))
}

fn skill_optional(request : Json, key : String) -> Json? {
  match request {
    Object(fields) => fields.get(key)
    _ => None
  }
}

fn skill_number(value : Json) -> Double raise @base.Fault {
  match value {
    Number(n, ..) if n >= 0.0 && n <= 1.0 && n == n => n
    _ => raise @base.Fault("skill_score_invalid")
  }
}

fn skill_integer(value : Json) -> Int raise @base.Fault {
  match value {
    Number(n, ..) if n >= 0.0 && n == n.to_int().to_double() => n.to_int()
    _ => raise @base.Fault("skill_counter_invalid")
  }
}

fn skill_at(request : Json) -> String raise @base.Fault {
  let at = @base.text(@base.field(request, "at"))
  skill_time(at)
  at
}

fn skill_entry(path : String, content : String) -> @core.Entry {
  { id: path, path, kind: "state", format: "json",
    sha256: @base.hex_hash(content), sources: [], stale: false }
}

fn skill_upsert(entries : Array[@core.Entry], entry : @core.Entry) -> Array[@core.Entry] {
  let next : Array[@core.Entry] = []
  for current in entries {
    if current.path != entry.path { next.push(current) }
  }
  next.push(entry)
  next
}

fn skill_empty(at : String) -> Json {
  {
    "version": 1, "iteration": 0, "generation": 0, "best_score": 0.0,
    "active": Json::array([]), "previous": Json::null(),
    "patterns": Json::array([]), "logs": Json::array([]),
    "impact": Json::array([]), "proposals": Json::array([]), "updated_at": at,
  }
}

fn skill_load(store : @vault.Storage, entries : Array[@core.Entry]) -> (String, Json) raise @base.Fault {
  match entries.iter().find_first(e => e.path == SKILL_LEDGER) {
    None => raise @base.Fault("skill_not_initialized")
    Some(entry) => {
      let text = @vault.required(store, entry.path)
      (text, @base.parse(text))
    }
  }
}

fn skill_ledger_hash(store : @vault.Storage, entries : Array[@core.Entry]) -> String raise @base.Fault {
  match entries.iter().find_first(e => e.path == SKILL_LEDGER) {
    None => ""
    Some(_) => @base.hex_hash(@vault.required(store, SKILL_LEDGER))
  }
}

fn skill_base_check(store : @vault.Storage, entries : Array[@core.Entry], request : Json) -> Unit raise @base.Fault {
  let base = @base.text(@base.field(request, "base_sha256"))
  if !skill_hash_ok(base) && base != "" { @base.fail("skill_base_invalid") }
  if base != skill_ledger_hash(store, entries) { @base.fail("skill_base_mismatch") }
}

fn skill_commit_ledger(
  store : @vault.Storage, entries : Array[@core.Entry], ledger : Json,
) -> Json raise @base.Fault {
  let content = @base.canonical(ledger)
  let entry = skill_entry(SKILL_LEDGER, content)
  let before = (store.read)(SKILL_LEDGER)
  let next = skill_upsert(entries, entry)
  @vault.commit(store, @vault.fingerprint(entries), next,
    [{ path: SKILL_LEDGER, before, after: Some(content) }])
  { "state_sha256": @base.hex_hash(content), "fingerprint": @vault.fingerprint(next) }
}

fn skill_with(ledger : Json, key : String, value : Json) -> Json raise @base.Fault {
  match ledger {
    Object(fields) => {
      let copy = fields.copy()
      copy[key] = value
      Json::object(copy)
    }
    _ => raise @base.Fault("skill_ledger_invalid")
  }
}

fn skill_append(ledger : Json, key : String, row : Json, limit : Int) -> Json raise @base.Fault {
  let rows = @base.array(@base.field(ledger, key))
  let next : Array[Json] = []
  for item in rows { next.push(item) }
  next.push(row)
  let bounded = if next.length() > limit { next[next.length() - limit:].to_owned() } else { next }
  skill_with(ledger, key, bounded.to_json())
}

fn skill_hash(name : String, skill : String, purpose : String) -> String {
  @base.hex_hash("skill-v1\n" + name + "\n" + skill + "\n" + purpose)
}

pub fn skill_snapshot(store : @vault.Storage, entries : Array[@core.Entry], request : Json) -> Json raise @base.Fault {
  @base.keys(request, ["op", "vault", "request_id", "progress"])
  @vault.verify(store, entries)
  let hash = skill_ledger_hash(store, entries)
  let ledger = match entries.iter().find_first(e => e.path == SKILL_LEDGER) {
    None => skill_empty("1970-01-01T00:00:00Z")
    Some(_) => @base.parse(@vault.required(store, SKILL_LEDGER))
  }
  let result = skill_with(ledger, "initialized", (hash != "").to_json())
  skill_with(result, "state_sha256", hash.to_json())
}

pub fn skill_trace_submit(store : @vault.Storage, entries : Array[@core.Entry], request : Json) -> Json raise @base.Fault {
  @vault.verify(store, entries)
  let run = @base.text(@base.field(request, "run"))
  let task = @base.text(@base.field(request, "task"))
  let trajectory = @base.text(@base.field(request, "trajectory"))
  let score = skill_number(@base.field(request, "score"))
  let at = skill_at(request)
  let skills_sha256 = @base.text(@base.field(request, "skills_sha256"))
  skill_token(run, "run")
  skill_token(task, "task")
  if trajectory.is_empty() || trajectory.length() > 262144 || trajectory.contains("\u0000") {
    @base.fail("skill_trajectory_invalid")
  }
  skill_time(at)
  if !skill_hash_ok(skills_sha256) { @base.fail("skill_skills_hash_invalid") }
  let identity : Json = {
    "run": run, "task": task, "trajectory": trajectory,
    "score": score, "at": at, "skills_sha256": skills_sha256,
  }
  let id = @base.hex_hash(@base.canonical(identity))
  let path = "state/skills/raw/" + id + ".json"
  let record : Json = {
    "version": 1, "id": id, "run": run, "task": task,
    "trajectory": trajectory, "score": score, "at": at,
    "skills_sha256": skills_sha256,
  }
  let content = @base.canonical(record)
  match entries.iter().find_first(e => e.path == path) {
    Some(existing) => {
      if @vault.required(store, existing.path) == content {
        return { "id": id, "path": path, "replayed": true, "fingerprint": @vault.fingerprint(entries) }
      }
      @base.fail("skill_trace_conflict")
    }
    None => ()
  }
  let entry = skill_entry(path, content)
  let next = skill_upsert(entries, entry)
  @vault.commit(store, @vault.fingerprint(entries), next,
    [{ path, before: None, after: Some(content) }])
  { "id": id, "path": path, "replayed": false, "fingerprint": @vault.fingerprint(next) }
}

pub fn skill_trace_list(store : @vault.Storage, entries : Array[@core.Entry], request : Json) -> Json raise @base.Fault {
  @base.keys(request, ["op", "vault", "request_id", "progress", "run", "limit", "include_trajectory"])
  @vault.verify(store, entries)
  let run = match skill_optional(request, "run") {
    None => ""
    Some(value) => @base.text(value)
  }
  let limit = match skill_optional(request, "limit") {
    None => 50
    Some(value) => {
      let n = skill_integer(value)
      if n < 1 || n > 500 { @base.fail("skill_limit_invalid") }
      n
    }
  }
  let with_trajectory = match skill_optional(request, "include_trajectory") {
    None => false
    Some(value) => @base.boolean(value)
  }
  let rows : Array[Json] = []
  for entry in entries {
    if entry.kind == "state" && entry.path.has_prefix("state/skills/raw/") {
      let value = @base.parse(@vault.required(store, entry.path))
      if run != "" && @base.text(@base.field(value, "run")) != run { continue }
      rows.push(if with_trajectory {
        value
      } else {
        let out : Json = {
          "id": @base.field(value, "id"), "run": @base.field(value, "run"),
          "task": @base.field(value, "task"), "score": @base.field(value, "score"),
          "at": @base.field(value, "at"), "skills_sha256": @base.field(value, "skills_sha256"),
        }
        out
      })
    }
  }
  let bounded = if rows.length() > limit { rows[rows.length() - limit:].to_owned() } else { rows }
  { "traces": bounded.to_json(), "count": bounded.length(), "fingerprint": @vault.fingerprint(entries) }
}

pub fn skill_wiki_apply(store : @vault.Storage, entries : Array[@core.Entry], request : Json) -> Json raise @base.Fault {
  @vault.verify(store, entries)
  skill_base_check(store, entries, request)
  let id = @base.text(@base.field(request, "id"))
  let title = @base.text(@base.field(request, "title"))
  let body = @base.text(@base.field(request, "body"))
  let at = skill_at(request)
  skill_token(id, "pattern_id")
  if title.is_empty() || title.length() > 256 || title.contains("\n") || title.contains("\r") {
    @base.fail("skill_pattern_title_invalid")
  }
  if body.is_empty() || body.length() > 65536 || body.contains("\u0000") || body.contains("\r") {
    @base.fail("skill_pattern_body_invalid")
  }
  let ledger = match entries.iter().find_first(e => e.path == SKILL_LEDGER) {
    None => skill_empty(at)
    Some(_) => @base.parse(@vault.required(store, SKILL_LEDGER))
  }
  let patterns = @base.array(@base.field(ledger, "patterns"))
  let next_patterns : Array[Json] = []
  let mut created = true
  for row in patterns {
    if @base.text(@base.field(row, "id")) == id {
      created = false
      next_patterns.push({
        "id": id, "title": title, "body": body,
        "created_at": @base.field(row, "created_at"), "updated_at": at,
      })
    } else {
      next_patterns.push(row)
    }
  }
  if created {
    next_patterns.push({
      "id": id, "title": title, "body": body, "created_at": at, "updated_at": at,
    })
  }
  if next_patterns.length() > 128 { @base.fail("skill_pattern_count_invalid") }
  let next = skill_with(ledger, "patterns", next_patterns.to_json())
  let next = skill_with(next, "updated_at", at.to_json())
  let next = skill_append(next, "logs", { "at": at, "event": "pattern", "detail": id }, 512)
  let committed = skill_commit_ledger(store, entries, next)
  let result = skill_with(committed, "id", id.to_json())
  skill_with(result, "created", created.to_json())
}

pub fn skill_proposal_submit(store : @vault.Storage, entries : Array[@core.Entry], request : Json) -> Json raise @base.Fault {
  @vault.verify(store, entries)
  // A proposal must name the ledger baseline it was generated against. With
  // no ledger there is no baseline to bind, so require a wiki apply first.
  if skill_ledger_hash(store, entries) == "" { @base.fail("skill_not_initialized") }
  skill_base_check(store, entries, request)
  let name = @base.text(@base.field(request, "name"))
  let skill = @base.text(@base.field(request, "skill"))
  let purpose = @base.text(@base.field(request, "purpose"))
  let refs = @base.strings(@base.field(request, "wiki_refs"))
  let at = skill_at(request)
  skill_token(name, "name")
  if skill.is_empty() || skill.length() > 65536 || skill.contains("\u0000") || skill.contains("\r") {
    @base.fail("skill_skill_invalid")
  }
  if purpose.is_empty() || purpose.length() > 65536 || purpose.contains("\u0000") || purpose.contains("\r") {
    @base.fail("skill_purpose_invalid")
  }
  if refs.length() > 32 { @base.fail("skill_refs_invalid") }
  let ledger = match entries.iter().find_first(e => e.path == SKILL_LEDGER) {
    None => skill_empty(at)
    Some(_) => @base.parse(@vault.required(store, SKILL_LEDGER))
  }
  let patterns = @base.array(@base.field(ledger, "patterns"))
  let known : Map[String, Bool] = Map([])
  for row in patterns { known[@base.text(@base.field(row, "id"))] = true }
  for pattern_ref in refs {
    skill_token(pattern_ref, "proposal_ref")
    if !known.contains(pattern_ref) { @base.fail("skill_ref_missing: " + pattern_ref) }
  }
  let base = @base.text(@base.field(request, "base_sha256"))
  let identity : Json = {
    "name": name, "skill": skill, "purpose": purpose,
    "wiki_refs": refs.to_json(), "base_sha256": base, "at": at,
  }
  let id = @base.hex_hash(@base.canonical(identity))
  let proposals = @base.array(@base.field(ledger, "proposals"))
  for row in proposals {
    if @base.text(@base.field(row, "id")) == id {
      return { "id": id, "replayed": true, "status": "pending" }
    }
  }
  if proposals.length() >= 256 { @base.fail("skill_proposal_count_invalid") }
  let proposal : Json = {
    "id": id, "name": name, "skill": skill, "purpose": purpose,
    "wiki_refs": refs.to_json(), "base_sha256": base, "status": "pending",
    "score": Json::null(), "created_at": at, "resolved_at": Json::null(),
  }
  let next = skill_append(ledger, "proposals", proposal, 256)
  let next = skill_with(next, "updated_at", at.to_json())
  let next = skill_append(next, "logs", { "at": at, "event": "proposal", "detail": id }, 512)
  let committed = skill_commit_ledger(store, entries, next)
  let result = skill_with(committed, "id", id.to_json())
  skill_with(result, "replayed", false.to_json())
}

pub fn skill_proposal_resolve(store : @vault.Storage, entries : Array[@core.Entry], request : Json) -> Json raise @base.Fault {
  @vault.verify(store, entries)
  let id = @base.text(@base.field(request, "id"))
  let decision = @base.text(@base.field(request, "decision"))
  let score = skill_number(@base.field(request, "score"))
  let at = skill_at(request)
  if !skill_hash_ok(id) { @base.fail("skill_proposal_id_invalid") }
  if !["accepted", "rejected"].contains(decision) { @base.fail("skill_decision_invalid") }
  let loaded = skill_load(store, entries)
  let mut ledger = loaded.1
  let proposals = @base.array(@base.field(ledger, "proposals"))
  let next_proposals : Array[Json] = []
  let mut target : Json = Json::null()
  for row in proposals {
    if @base.text(@base.field(row, "id")) == id {
      if @base.text(@base.field(row, "status")) != "pending" { @base.fail("skill_proposal_terminal") }
      target = row
      next_proposals.push({
        "id": id, "name": @base.field(row, "name"), "skill": @base.field(row, "skill"),
        "purpose": @base.field(row, "purpose"), "wiki_refs": @base.field(row, "wiki_refs"),
        "base_sha256": @base.field(row, "base_sha256"), "status": "resolved",
        "score": score, "created_at": @base.field(row, "created_at"), "resolved_at": at,
      })
    } else {
      next_proposals.push(row)
    }
  }
  if target == Json::null() { @base.fail("skill_proposal_not_found") }
  if decision == "accepted" {
    let best = match @base.field(ledger, "best_score") { Number(n, ..) => n; _ => 0.0 }
    if score <= best { @base.fail("skill_gate_not_improved") }
    let active = @base.array(@base.field(ledger, "active"))
    let previous : Json = {
      "generation": @base.field(ledger, "generation"),
      "best_score": @base.field(ledger, "best_score"),
      "active": active.to_json(),
    }
    let name = @base.text(@base.field(target, "name"))
    let skill = @base.text(@base.field(target, "skill"))
    let purpose = @base.text(@base.field(target, "purpose"))
    let next_active : Array[Json] = []
    for row in active {
      if @base.text(@base.field(row, "name")) != name { next_active.push(row) }
    }
    next_active.push({
      "name": name, "skill": skill, "purpose": purpose, "sha256": skill_hash(name, skill, purpose),
    })
    if next_active.length() > 32 { @base.fail("skill_active_count_invalid") }
    let generation = skill_integer(@base.field(ledger, "generation")) + 1
    ledger = skill_with(ledger, "previous", previous)
    ledger = skill_with(ledger, "active", next_active.to_json())
    ledger = skill_with(ledger, "generation", generation.to_json())
    ledger = skill_with(ledger, "best_score", score.to_json())
  }
  let iteration = skill_integer(@base.field(ledger, "iteration")) + 1
  ledger = skill_with(ledger, "iteration", iteration.to_json())
  ledger = skill_with(ledger, "proposals", next_proposals.to_json())
  ledger = skill_with(ledger, "updated_at", at.to_json())
  ledger = skill_append(ledger, "impact",
    { "id": id, "name": @base.field(target, "name"), "decision": decision, "score": score, "at": at }, 512)
  ledger = skill_append(ledger, "logs",
    { "at": at, "event": "resolve", "detail": id + ":" + decision }, 512)
  let committed = skill_commit_ledger(store, entries, ledger)
  let result = skill_with(committed, "id", id.to_json())
  let result = skill_with(result, "decision", decision.to_json())
  let result = skill_with(result, "score", score.to_json())
  let result = skill_with(result, "generation", @base.field(ledger, "generation"))
  skill_with(result, "best_score", @base.field(ledger, "best_score"))
}

pub fn skill_rollback(store : @vault.Storage, entries : Array[@core.Entry], request : Json) -> Json raise @base.Fault {
  @vault.verify(store, entries)
  let at = skill_at(request)
  let (_, ledger) = skill_load(store, entries)
  let previous = @base.field(ledger, "previous")
  if previous == Json::null() { @base.fail("skill_no_previous") }
  let next = skill_with(ledger, "active", @base.field(previous, "active"))
  let next = skill_with(next, "generation", @base.field(previous, "generation"))
  let next = skill_with(next, "best_score", @base.field(previous, "best_score"))
  let next = skill_with(next, "previous", Json::null())
  let iteration = skill_integer(@base.field(ledger, "iteration")) + 1
  let next = skill_with(next, "iteration", iteration.to_json())
  let next = skill_with(next, "updated_at", at.to_json())
  let next = skill_append(next, "logs", { "at": at, "event": "rollback", "detail": "skills" }, 512)
  let committed = skill_commit_ledger(store, entries, next)
  let result = skill_with(committed, "rolled_back", true.to_json())
  skill_with(result, "generation", @base.field(next, "generation"))
}

pub fn skills(store : @vault.Storage, entries : Array[@core.Entry], request : Json) -> Json raise @base.Fault {
  match @base.text(@base.field(request, "op")) {
    "skill-snapshot" => skill_snapshot(store, entries, request)
    "skill-trace-submit" => skill_trace_submit(store, entries, request)
    "skill-trace-list" => skill_trace_list(store, entries, request)
    "skill-wiki-apply" => skill_wiki_apply(store, entries, request)
    "skill-proposal-submit" => skill_proposal_submit(store, entries, request)
    "skill-proposal-resolve" => skill_proposal_resolve(store, entries, request)
    "skill-rollback" => skill_rollback(store, entries, request)
    _ => raise @base.Fault("operation_not_implemented: " + @base.text(@base.field(request, "op")))
  }
}
