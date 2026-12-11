#!/usr/bin/env node
// Ask BIP Capital's Chronograph agent on Claude Platform (Anthropic Managed Agents)
// a question and print its answer as JSON.
//
// The Chronograph MCP sign-in lives in an Anthropic vault attached to each
// session, so this script never sees a Chronograph credential. It needs only
// CHRONOGRAPH_ANTHROPIC_API_KEY, an Anthropic API key from the workspace that
// owns the agent, environment, and vault below.
//
// Usage:
//   node chronograph-query.mjs --question "List the funds you can see"
//   echo "question text" | node chronograph-query.mjs
//   node chronograph-query.mjs --session sesn_... --question "Follow-up"
//
// Options:
//   --question <text>   Question to ask. Reads stdin when omitted.
//   --session <id>      Continue an earlier session (keeps its context).
//   --max-usd <n>       Hard spend cap for a new session (default 2).
//   --timeout <sec>     Give up waiting after this many seconds (default 600).
//
// Exit codes: 0 answered, 1 usage/config error, 2 API error, 3 timed out,
//             4 session ended without an answer (budget, error, or termination).
//
// Raw HTTP (fetch) is used on purpose: skill scripts run without installing
// dependencies, so the Anthropic SDK is not available here.

const API = "https://api.anthropic.com";
const AGENT_ID = "agent_01SKT4kticpxxddyVK5eS5Z8";
const ENVIRONMENT_ID = "env_01UxRweREQ6kpFH3jGcStM2n";
const VAULT_ID = "vlt_011ChvNV9tY5fc97o7FHmvym";
const POLL_MS = 2000;

function fail(code, message, extra = {}) {
  process.stdout.write(`${JSON.stringify({ ok: false, error: message, ...extra }, null, 2)}\n`);
  process.exit(code);
}

function parseArgs(argv) {
  const opts = { maxUsd: 2, timeoutSec: 600 };
  for (let i = 0; i < argv.length; i += 1) {
    const arg = argv[i];
    const next = () => {
      const value = argv[i + 1];
      if (value === undefined) fail(1, `${arg} needs a value`);
      i += 1;
      return value;
    };
    if (arg === "--question") opts.question = next();
    else if (arg === "--session") opts.session = next();
    else if (arg === "--max-usd") opts.maxUsd = Number(next());
    else if (arg === "--timeout") opts.timeoutSec = Number(next());
    else if (arg === "--help" || arg === "-h") {
      process.stdout.write("Usage: node chronograph-query.mjs --question <text> [--session <id>] [--max-usd <n>] [--timeout <sec>]\n");
      process.exit(0);
    } else fail(1, `Unknown option: ${arg}`);
  }
  if (!Number.isFinite(opts.maxUsd) || opts.maxUsd <= 0) fail(1, "--max-usd must be a positive number");
  if (!Number.isFinite(opts.timeoutSec) || opts.timeoutSec <= 0) fail(1, "--timeout must be a positive number");
  return opts;
}

async function readStdin() {
  if (process.stdin.isTTY) return "";
  const chunks = [];
  for await (const chunk of process.stdin) chunks.push(chunk);
  return Buffer.concat(chunks).toString("utf8");
}

const apiKey = process.env.CHRONOGRAPH_ANTHROPIC_API_KEY?.trim();

async function api(method, path, body) {
  let response;
  try {
    response = await fetch(`${API}${path}`, {
      method,
      headers: {
        "x-api-key": apiKey,
        "anthropic-version": "2023-06-01",
        "anthropic-beta": "managed-agents-2026-04-01",
        ...(body ? { "content-type": "application/json" } : {}),
      },
      ...(body ? { body: JSON.stringify(body) } : {}),
      signal: AbortSignal.timeout(60_000),
    });
  } catch (error) {
    fail(2, `Network error calling Anthropic ${method} ${path}: ${error.message}`);
  }
  const text = await response.text();
  let json = {};
  try { json = text ? JSON.parse(text) : {}; } catch { /* non-JSON error body */ }
  if (!response.ok) {
    const detail = json?.error?.message ?? text.slice(0, 300);
    const hint = response.status === 401
      ? " (CHRONOGRAPH_ANTHROPIC_API_KEY is invalid or revoked)"
      : response.status === 404
        ? " (the key may belong to a different workspace than the Chronograph agent)"
        : "";
    fail(2, `Anthropic ${method} ${path} returned HTTP ${response.status}${hint}: ${detail}`);
  }
  return json;
}

async function listEvents(sessionId) {
  const events = [];
  let page = null;
  do {
    const query = new URLSearchParams({ limit: "1000" });
    if (page) query.set("page", page);
    const result = await api("GET", `/v1/sessions/${sessionId}/events?${query}`);
    if (Array.isArray(result.data)) events.push(...result.data);
    page = typeof result.next_page === "string" && result.next_page ? result.next_page : null;
  } while (page);
  return events;
}

function textOf(content) {
  return (Array.isArray(content) ? content : [])
    .filter((block) => block?.type === "text" && typeof block.text === "string")
    .map((block) => block.text)
    .join("\n");
}

const sleep = (ms) => new Promise((resolve) => setTimeout(resolve, ms));

async function main() {
  const opts = parseArgs(process.argv.slice(2));
  if (!apiKey) fail(1, "CHRONOGRAPH_ANTHROPIC_API_KEY is not set in this agent's environment");
  const question = (opts.question ?? (await readStdin())).trim();
  if (!question) fail(1, "No question given. Pass --question or pipe text on stdin.");

  let sessionId = opts.session;
  if (!sessionId) {
    const session = await api("POST", "/v1/sessions", {
      agent: AGENT_ID,
      environment_id: ENVIRONMENT_ID,
      vault_ids: [VAULT_ID],
      metadata: { source: "paperclip" },
      budget: {
        type: "limit",
        max_list_cost: { amount: String(Math.round(opts.maxUsd * 100)), currency: "USD" },
      },
    });
    sessionId = session.id;
    if (!sessionId) fail(2, "Anthropic did not return a session ID");
  }

  // Remember which events already existed so a follow-up only reports new output.
  const seen = new Set((await listEvents(sessionId)).map((event) => event.id));
  const sent = await api("POST", `/v1/sessions/${sessionId}/events`, {
    events: [{ type: "user.message", content: [{ type: "text", text: question }] }],
  });
  const sentId = Array.isArray(sent.data) ? sent.data[0]?.id : undefined;

  const answers = [];
  const toolCalls = [];
  const deniedCalls = [];
  const errors = [];
  let sawOurMessage = !sentId;
  let stopReason = null;
  const deadline = Date.now() + opts.timeoutSec * 1000;

  while (Date.now() < deadline) {
    await sleep(POLL_MS);
    let finished = false;
    for (const event of await listEvents(sessionId)) {
      if (seen.has(event.id)) continue;
      seen.add(event.id);
      if (event.id === sentId) sawOurMessage = true;

      switch (event.type) {
        case "agent.message": {
          const text = textOf(event.content);
          if (text) answers.push(text);
          break;
        }
        case "agent.mcp_tool_use":
        case "agent.tool_use":
        case "agent.custom_tool_use": {
          toolCalls.push(event.name ?? event.tool_name ?? event.type);
          if (event.evaluated_permission === "ask") {
            // Nobody is watching this run, so paused calls are denied, never auto-allowed.
            await api("POST", `/v1/sessions/${sessionId}/events`, {
              events: [{
                type: "user.tool_confirmation",
                tool_use_id: event.id,
                result: "deny",
                deny_message: "This run is unattended, so calls that need approval are denied. Answer with the data you already have and say what you could not retrieve.",
              }],
            });
            deniedCalls.push(event.name ?? event.type);
          }
          break;
        }
        case "session.error":
          errors.push(event.error?.message ?? JSON.stringify(event.error ?? event).slice(0, 300));
          break;
        case "session.status_terminated":
          stopReason = "terminated";
          finished = true;
          break;
        case "session.status_idle": {
          const type = event.stop_reason?.type;
          // Idle with requires_action means the session waits on a confirmation we just sent.
          if (sawOurMessage && type && type !== "requires_action") {
            stopReason = type;
            finished = true;
          }
          break;
        }
        default:
          break;
      }
    }
    if (finished) break;
  }

  const result = {
    ok: stopReason === "end_turn" && answers.length > 0,
    sessionId,
    consoleUrl: `https://platform.claude.com/workspaces/default/agents/sessions/${sessionId}`,
    stopReason: stopReason ?? "timeout",
    answer: answers.join("\n\n"),
    toolCalls,
    deniedCalls,
    errors,
  };
  process.stdout.write(`${JSON.stringify(result, null, 2)}\n`);
  if (!stopReason) process.exit(3);
  if (!result.ok) process.exit(4);
}

main().catch((error) => fail(2, error?.message ?? String(error)));
