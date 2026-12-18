'use strict';

// Model-routing hook. It identifies delegation tools but never inspects tool arguments.
// Governed dispatch validates its own schema, approved policy and per-invocation guard.
const fs = require('node:fs');
const { StringDecoder } = require('node:string_decoder');

const guidance = 'Use agent_workspace_discover_models and agent_workspace_dispatch_agent. Native subagents are blocked in this workspace. '
  + 'The workspace owner approves the routing policy with Technical Workspace: Approve Model Routing Policy.';

// Tool names are normalized by removing punctuation and case.
const governedDelegationTools = new Set(['agentworkspacedispatchagent', 'governedagent']);
const unmanagedDelegationTools = new Set(['task', 'agent']);
const unmanagedDelegationSuffixes = ['runsubagent', 'runagent', 'delegateagent'];

const normalizeTool = name => name.replace(/[^a-z]/gi, '').toLowerCase();
const isUnmanagedDelegation = name => unmanagedDelegationTools.has(name)
  || unmanagedDelegationSuffixes.some(suffix => name.endsWith(suffix));

const verdict = (shape, reason) => {
  const flat = { permissionDecision: 'deny', permissionDecisionReason: reason };
  const nested = { hookSpecificOutput: { hookEventName: 'PreToolUse', ...flat } };
  return shape === 'flat' ? flat : shape === 'classic' ? nested : { ...flat, ...nested };
};

const log = (event, reason, toolName) => {
  const entry = JSON.stringify({
    ts: new Date().toISOString(),
    component: 'model-routing-hook',
    event,
    outcome: event === 'delegation-denied' ? 'deny' : 'allow',
    toolName: toolName || null,
    reason: String(reason).slice(0, 500),
  });
  try { fs.writeSync(2, `Technical Workspace model-routing hook: ${entry}\n`); } catch (_) {}
};

function identify(envelope) {
  if (!envelope || typeof envelope !== 'object' || Array.isArray(envelope)) {
    log('unknown-input', 'input is not an object');
    return { allow: true };
  }
  if (envelope.hook_event_name === 'SessionStart') { return { lifecycle: 'SessionStart' }; }
  if (envelope.hook_event_name === 'SubagentStart') { return { lifecycle: 'SubagentStart' }; }

  const classicName = typeof envelope.tool_name === 'string' ? envelope.tool_name : undefined;
  const sdkName = typeof envelope.toolName === 'string' ? envelope.toolName : undefined;
  const toolName = classicName ?? sdkName;
  if (!toolName) {
    log('tool-name-missing', 'no tool_name or toolName was present');
    return { allow: true };
  }
  return {
    toolName,
    normalizedTool: normalizeTool(toolName),
    shape: sdkName ? 'flat' : envelope.tool_use_id === undefined ? 'both' : 'classic',
  };
}

function judge(event) {
  if (event.allow) { return {}; }
  if (event.lifecycle === 'SessionStart') {
    return { hookSpecificOutput: { hookEventName: 'SessionStart', additionalContext: guidance } };
  }
  if (event.lifecycle === 'SubagentStart') {
    return { continue: false, stopReason: guidance };
  }
  if (isUnmanagedDelegation(event.normalizedTool)) {
    log('delegation-denied', guidance, event.toolName);
    return verdict(event.shape, guidance);
  }
  if (governedDelegationTools.has(event.normalizedTool)) {
    return {};
  }
  return {};
}

let input = '';
let finished = false;
const decoder = new StringDecoder('utf8');
const timer = setTimeout(() => {
  log('input-timeout', 'complete hook input was not received within 1500 ms');
  finish({});
}, 1500);

function finish(output) {
  if (finished) { return; }
  finished = true;
  clearTimeout(timer);
  try { fs.writeSync(1, JSON.stringify(output)); } catch (_) {}
  process.stdin.destroy();
  process.exit(0);
}

function processInput(atEnd = false) {
  if (finished) { return; }
  let envelope;
  try { envelope = JSON.parse(input.charCodeAt(0) === 0xFEFF ? input.slice(1) : input); } catch {
    if (atEnd) {
      log('unknown-input', 'input is not valid JSON');
      finish({});
    }
    return;
  }
  let output;
  try { output = judge(identify(envelope)); } catch {
    log('unknown-input', 'unexpected hook failure');
    output = {};
  }
  finish(output);
}

process.stdin.on('data', chunk => {
  if (finished) { return; }
  input += decoder.write(chunk);
  processInput();
});
process.stdin.on('end', () => {
  input += decoder.end();
  processInput(true);
});
process.stdin.on('error', () => {
  log('unknown-input', 'stdin read failed');
  finish({});
});
