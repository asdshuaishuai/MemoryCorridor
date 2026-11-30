pub fn tool_name(t : Tool) -> String {
  "corridor_" + @base.replace_all(t.name, "-", "_")
}

pub fn input_schema(t : Tool) -> Json {
  let properties : Map[String, Json] = Map([])
  properties["vault"] = { "type": "string", "description": "Vault root; required by session-open and legacy one-shot calls, omitted after session-open" }
  properties["progress"] = { "type": "boolean", "description": "CLI transport hint; emit structured progress events before the terminal response" }
  properties["receipts"] = { "type": "array", "items": { "type": "object" }, "description": "Transport field; compile receipts [{path, sha256, ok}] proving the caller ran moon check itself (required by hosts without an in-process compiler)" }
  let required : Array[String] = if t.name == "session-open" { ["vault"] } else { [] }
  for name in t.fields {
    let ty = if ["pages", "items", "queries", "capabilities", "sources", "conditions",
      "kinds", "ids", "claims", "wiki_refs"].contains(name) { "array" }
      else if name == "archived" || name == "pinned" || name == "enabled" || name == "include_trajectory" { "boolean" }
      else { match name {
        "limit" | "budget" | "hops" | "start" | "end" | "step" | "seed" => "integer"
        "cosine_floor" | "salience" | "valence" | "outcome" | "score" => "number"
        "analysis" | "space" | "query_vector" | "vector_candidates" | "request" | "result" | "policy" | "params" | "body" | "emotion" | "inputs" | "target" => "object"
        _ => "string"
      } }
    properties[name] = if ty == "array" {
      { "type": ty, "items": if ["queries", "capabilities", "sources", "conditions",
        "kinds", "ids"].contains(name) ||
        (t.name == "workspace-wiki-plan" && name == "pages") ||
        (t.name == "skill-proposal-submit" && name == "wiki_refs") { { "type": "string" } }
        else { { "type": "object" } } }
    } else if ty == "integer" {
      if t.name == "evo-init" && name == "seed" {
        { "type": ty, "minimum": 0, "maximum": 4294967295.0 }
      } else {
      let bounds = match (t.name, name) {
        ("read-log", "limit") => (0, 1000)
        ("search", "limit") => (1, 100)
        ("retrieve", "limit") => (1, 100)
        ("search", "budget") => (1, 65536)
        ("search", "hops") => (0, 2)
        ("graph", "hops") => (0, 8)
        ("page-redundancy", "limit") => (1, 1000)
        ("embedding-plan", "limit") => (1, 128)
        ("dream-plan", "limit") => (1, 500)
        ("dream-work-open", "limit") => (1, 50)
        ("dream-policy", "due_after_seconds") => (0, 2592000)
        ("dream-policy", "min_opportunities") => (0, 500)
        ("dream-policy", "max_open_rounds") => (1, 8)
        ("memory-prefetch", "limit") => (1, 50)
        ("workspace-wiki-plan", "limit") => (1, 500)
        ("read-source", "start") => (0, 16777216)
        ("read-source", "end") => (0, 16777216)
        ("evo-observe", "step") => (1, 2147483647)
        _ => (0, 2147483647)
      }
      { "type": ty, "minimum": bounds.0, "maximum": bounds.1 }
      }
    } else if ty == "number" {
      let (low, high) = match (t.name, name) {
        ("evo-observe", "valence") | ("evo-observe", "outcome") => (-1.0, 1.0)
        ("skill-proposal-resolve", "score") => (0.0, 1.0)
        ("skill-trace-submit", "score") => (0.0, 1.0)
        _ => (0.0, 1.0)
      }
      { "type": ty, "minimum": low, "maximum": high }
    } else { { "type": ty } }
    if !["purpose", "view", "bundle", "limit", "budget", "hops", "query_vector", "vector_candidates", "provider", "seed", "key", "dedup", "spread", "conditions", "archived", "kinds",
      "start", "end", "query", "page", "ids", "cosine_floor", "policy",
      "params", "enabled", "subject", "outcome", "due_after_seconds", "min_opportunities", "importance", "emotion",
      "max_open_rounds", "session", "layer", "rank", "target",
      "inputs", "claims", "namespace"].contains(name) &&
      !(name == "round" && ["dream-note-submit", "dream-note-list"].contains(t.name)) &&
      !(name == "pages" && t.name == "workspace-wiki-plan") &&
      !(name == "status" && t.name == "dream-note-list") &&
      !(name == "now" && t.name == "memory-prefetch") &&
      !(name == "workspace" && ["dream-plan", "dream-open", "dream-note-submit",
        "dream-note-list"].contains(t.name)) &&
      !(name == "at" && t.name == "dream-plan") &&
      !(name == "workspace" && ["status", "stats", "inbox", "memory-export"].contains(t.name)) &&
      !(name == "context_token" && t.name != "draft-submit") &&
      !(name == "at" && t.name == "evo-policy") &&
      !(name == "note" && t.name == "dream-close") &&
      !(name == "run" && t.name == "skill-trace-list") &&
      !(name == "include_trajectory" && t.name == "skill-trace-list") { required.push(name) }
  }
  { "type": "object", "properties": Json::object(properties), "required": required.to_json(), "additionalProperties": false }
}

pub fn mcp_tools() -> Json {
  tools().map(t => {
    let value : Json = { "name": tool_name(t), "description": t.description, "inputSchema": input_schema(t) }
    value
  }).to_json()
}

pub fn describe_tools() -> Json {
  tools().map(t => {
    let value : Json = { "name": t.name, "description": t.description, "fields": t.fields.to_json(), "inputSchema": input_schema(t) }
    value
  }).to_json()
}
