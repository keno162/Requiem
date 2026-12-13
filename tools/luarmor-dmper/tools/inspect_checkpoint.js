// Luarmor Deobfuscator | modified by @pokoy_v_teple (Discord) | MIT
'use strict';

// Run a standalone checkpoint unchanged and extract its recorded writefile.
// Usage: node tools/inspect_checkpoint.js [probe.lua] [output-prefix]
const fs = require('fs');
const path = require('path');
const h = require('../src/harness');

async function main() {
  const input = path.resolve(process.argv[2] || '../probe_checkpoint.lua');
  const prefix = path.resolve(process.argv[3] || 'research/probe/checkpoint_current');
  fs.mkdirSync(path.dirname(prefix), { recursive: true });
  const result = await h.runOnce(h.findLuau(), fs.readFileSync(input, 'latin1'),
    { time_budget: 45, fold: false }, prefix + '.harness.luau', 75, true);
  const raw = h.getLastRaw();
  fs.writeFileSync(prefix + '.raw.txt', raw, 'latin1');
  if (!result.body) throw new Error(result.err);
  const match = /writefile\("checkpoint_(?:probe|target|full)\.txt", ("(?:[^"\\]|\\[\s\S])*")\)/.exec(raw);
  if (!match) throw new Error('Checkpoint did not save output: ' + result.body.slice(0, 500));
  const text = JSON.parse(match[1].replace(/\\\r?\n/g, '\\n'));
  if (!/^allocation=\S+ entries=\d+\n/.test(text)) throw new Error('Invalid checkpoint output');
  fs.writeFileSync(prefix + '.txt', text, 'utf8');
  console.log(text.split('\n')[0], 'lines=' + text.split('\n').length);
  console.log(raw.split('\n').filter(s => /run status|CI_GROW|CI_FRAME/.test(s)).join('\n'));
}

main().catch(err => { console.error(err.message); process.exitCode = 1; });
