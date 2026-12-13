// Luarmor Deobfuscator | modified by @pokoy_v_teple (Discord) | MIT
'use strict';

// Inspect the supplied standalone trace without changing the reference script.
// Usage: node tools/inspect_probe.js [probe.lua] [output-prefix] [--plain]
// --plain runs the reference unchanged; use it for final path comparisons.
const fs = require('fs');
const path = require('path');
const harness = require('../src/harness');

async function main() {
  const args = process.argv.slice(2).filter(a => a !== '--plain');
  const input = path.resolve(args[0] || '../probe_ops16.lua');
  const prefix = path.resolve(args[1] || 'research/probe/inspect_ops16');
  let source = fs.readFileSync(input, 'latin1');
  const anchor = '  __n=__n+1';
  if (!process.argv.includes('--plain') && !source.includes(anchor))
    throw new Error('Standalone probe logger not found');
  const diagnostic = `
  if id==9 and zqENT.n==285 and pc>=115 and pc<=120 then
    for i=0,27 do
      local v=regs[i]
      if type(v)=="function" then
        local s,l,n=debug.info(v,"sln")
        print("VMFUNCTION",pc,i,s,l,n)
        for _,lib in {"table","coroutine","debug","task","math","string"} do
          for k,f in pairs(getfenv()[lib]) do
            if f==v then print("VMIDENTITY",pc,i,lib,k) end
          end
        end
        for _,k in {"pcall","xpcall","error","getfenv","setfenv","newcclosure","clonefunction"} do
          if getfenv()[k]==v then print("VMIDENTITY",pc,i,k) end
        end
      end
    end
  end
`;
  if (!process.argv.includes('--plain')) source = source.replace(anchor, diagnostic + anchor);
  fs.mkdirSync(path.dirname(prefix), { recursive: true });
  const res = await harness.runOnce(harness.findLuau(), source,
    { time_budget: 30, fold: false }, prefix + '.harness.luau', 60, false);
  const raw = harness.getLastRaw();
  fs.writeFileSync(prefix + '.raw.txt', raw, 'latin1');
  if (!res.body) throw new Error(res.err);
  fs.writeFileSync(prefix + '.trace.luau', res.body, 'latin1');
  // The recorder quotes writefile contents with Lua %q. This particular log
  // contains printable ASCII and escaped line breaks, which JSON can decode
  // after converting Lua's backslash-newline representation.
  const match = /writefile\("oplog_probe[^"/]*\.txt", ("(?:[^"\\]|\\[\s\S])*")\)/.exec(raw);
  if (match) {
    const ops = JSON.parse(match[1].replace(/\\\r?\n/g, '\\n'));
    if (!/^e\d+ \d+:\d+@\d+/.test(ops)) throw new Error('Invalid recorded op trace');
    fs.writeFileSync(prefix + '.ops.txt', ops, 'utf8');
    console.log('Saved', ops.split('\n').length, 'ops to', prefix + '.ops.txt');
  }
  console.log(raw.split('\n').filter(s => /VMFUNCTION|VMIDENTITY|run status/.test(s)).join('\n'));
}

main().catch(e => { console.error(e.message); process.exitCode = 1; });
