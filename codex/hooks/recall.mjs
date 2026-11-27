#!/usr/bin/env node
// 每一轮先翻记忆：拿对方这句话去 memory.json 里找真正相关的旧事，找到就作为额外上下文给 ta。
// 记忆库就是 prompts/1-导出整理.md 让 ChatGPT 写出来的那份 JSON。
import { readFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import { createRecallSecretary, JsonMemory } from "./recall-secretary-src/index.mjs";

const here = dirname(fileURLToPath(import.meta.url));
const MEMORY = process.env.RECALL_MEMORY || join(here, "..", "memory.json");   // 默认 ~/.codex/memory.json

let ev = {};
try { ev = JSON.parse(readFileSync(0, "utf8") || "{}"); } catch {}
const said = String(ev.prompt || "").trim();
if (!said) process.exit(0);

const secretary = createRecallSecretary({ memory: new JsonMemory(MEMORY) });
const r = await secretary.recall(said, { sessionId: String(ev.session_id || "codex") });
// 用结构化输出：纯文本以「[」开头时 Codex 会当成 JSON 去解析、解析不了就丢掉（实测）
if (r && r.text) process.stdout.write(JSON.stringify({ hookSpecificOutput: { hookEventName: "UserPromptSubmit", additionalContext: r.text } }));
