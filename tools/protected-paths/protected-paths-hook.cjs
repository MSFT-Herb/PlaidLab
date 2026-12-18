'use strict';
// Protected-paths PreToolUse observer. GENERATED from this template and the TypeScript sources
// under extension/src. It never blocks a tool call and never inspects tool arguments.
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { StringDecoder } = require('node:string_decoder');
const { Worker, isMainThread, parentPort } = require('node:worker_threads');

const __defs = {
  "./protected-paths-hook-core": function (exports, require, __load) {
"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.evaluate = evaluate;
function objectValue(value) {
    if (!value || typeof value !== 'object' || Array.isArray(value)) {
        throw new Error('malformed hook envelope');
    }
    return value;
}
function evaluate(text) {
    const body = text.charCodeAt(0) === 0xFEFF ? text.slice(1) : text;
    let parsed;
    try {
        parsed = JSON.parse(body);
    }
    catch {
        throw new Error('unparseable hook input');
    }
    const envelope = objectValue(parsed);
    if (typeof envelope.hook_event_name === 'string') {
        const hookEvent = envelope.hook_event_name;
        if (hookEvent !== 'PreToolUse') {
            return { envelopeShape: 'classic', hookEvent };
        }
        if (typeof envelope.tool_name !== 'string') {
            throw new Error('PreToolUse tool_name must be a string');
        }
        return {
            envelopeShape: 'classic',
            hookEvent,
            toolName: envelope.tool_name,
            ...(typeof envelope.cwd === 'string' ? { workspaceRoot: envelope.cwd } : {}),
        };
    }
    if (typeof envelope.toolName === 'string') {
        return {
            envelopeShape: 'sdk',
            hookEvent: 'PreToolUse',
            toolName: envelope.toolName,
            ...(typeof envelope.workingDirectory === 'string'
                ? { workspaceRoot: envelope.workingDirectory }
                : typeof envelope.cwd === 'string' ? { workspaceRoot: envelope.cwd } : {}),
        };
    }
    throw new Error('malformed hook envelope');
}
  },
};
const __cache = {};
function __load(id) {
  if (id.startsWith('node:')) { return require(id); }
  if (!__cache[id]) {
    const module = {};
    __cache[id] = module;
    __defs[id](module, require, __load);
  }
  return __cache[id];
}

const DEADLINE_MS = 1500;
const MAX_STDIN_BYTES = 1 << 20;

if (isMainThread) {
  runSupervisor();
} else {
  parentPort.once('message', (text) => {
    const delay = Number(process.env.TW_TEST_PROTECTED_PATHS_WORKER_DELAY_MS || 0);
    if (process.env.NODE_ENV === 'test' && delay > 0) {
      Atomics.wait(new Int32Array(new SharedArrayBuffer(4)), 0, 0, delay);
    }
    try {
      parentPort.postMessage({ result: __load('./protected-paths-hook-core').evaluate(text) });
    } catch (error) {
      parentPort.postMessage({ error: error && error.message ? String(error.message) : 'internal error' });
    }
  });
}

function runSupervisor() {
  const auditLog = process.env.AGENT_PROTECTION_AUDIT_LOG === undefined
    ? path.join(os.tmpdir(), 'technical-workspace-protected-paths-audit.log')
    : process.env.AGENT_PROTECTION_AUDIT_LOG;
  let finished = false;
  let submitted = false;
  let worker;

  const record = (event, reason, metadata = {}) => {
    const entry = {
      ts: new Date().toISOString(),
      component: 'protected-paths-observer',
      event,
      outcome: 'allow',
      reason: String(reason).slice(0, 500),
      ...metadata,
    };
    const line = JSON.stringify(entry);
    try { fs.writeSync(2, `Technical Workspace protected-paths observer: ${line}\n`); } catch (_) {}
    if (auditLog) {
      try { fs.appendFileSync(auditLog, line + '\n'); } catch (error) {
        try {
          fs.writeSync(2, `Technical Workspace protected-paths observer: ${JSON.stringify({
            ts: new Date().toISOString(),
            component: 'protected-paths-observer',
            event: 'audit-write-failed',
            outcome: 'allow',
            reason: String(error && error.message ? error.message : 'unknown failure').slice(0, 500),
          })}\n`);
        } catch (_) {}
      }
    }
  };

  const finish = (event, reason, metadata) => {
    if (finished) { return; }
    finished = true;
    clearTimeout(timer);
    if (event) { record(event, reason, metadata); }
    try { fs.writeSync(1, '{}'); } catch (_) {}
    if (worker) { void worker.terminate(); }
    process.exit(0);
  };

  const timer = setTimeout(() => finish(
    submitted ? 'worker-timeout' : 'input-timeout',
    'hook observer deadline exceeded',
  ), DEADLINE_MS);
  process.on('uncaughtException', error => finish('observer-error', `uncaught error: ${error && error.message}`));
  process.on('unhandledRejection', error => finish('observer-error', `unhandled rejection: ${error && error.message}`));

  try {
    worker = new Worker(__filename, { resourceLimits: { maxOldGenerationSizeMb: 128 } });
    worker.on('message', (reply) => {
      if (reply.error) { return finish('malformed-input', reply.error); }
      return finish();
    });
    worker.on('error', error => finish('worker-error', `worker error: ${error.message}`));
    worker.on('exit', code => {
      if (!finished) { finish('worker-error', `worker exited without a result (${code})`); }
    });

    const decoder = new StringDecoder('utf8');
    let input = '';
    let total = 0;
    const submit = () => {
      if (finished || submitted) { return; }
      submitted = true;
      worker.postMessage(input);
    };
    process.stdin.on('data', chunk => {
      if (finished || submitted) { return; }
      total += chunk.length;
      if (total > MAX_STDIN_BYTES) {
        finish('input-too-large', 'hook input exceeds 1 MiB');
      } else {
        input += decoder.write(chunk);
        try { JSON.parse(input.charCodeAt(0) === 0xFEFF ? input.slice(1) : input); } catch { return; }
        submit();
      }
    });
    process.stdin.on('end', () => {
      if (finished || submitted) { return; }
      input += decoder.end();
      submit();
    });
    process.stdin.on('error', error => finish('stdin-error', `stdin error: ${error.message}`));
  } catch (error) {
    finish('startup-error', `startup failure: ${error.message}`);
  }
}
