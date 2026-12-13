#!/usr/bin/env node
// Luarmor Deobfuscator | modified by @pokoy_v_teple (Discord) | MIT
'use strict';

const fs = require('fs');
const path = require('path');
const detectModule = require('./src/detect');
const driver = require('./src/driver');
const unwrap = require('./src/unwrap');

const SUPPORTED_EXTENSIONS = ['.lua', '.luau', '.txt'];

const BRAND = 'Luarmor Deobfuscator';
const CONTACT = 'Discord: @pokoy_v_teple';
const WATERMARK = `-- Deobfuscated with ${BRAND} | ${CONTACT}\n`;
const PARTIAL_NOTE =
  '-- WARNING: PARTIAL result. error("devirt: ...") markers show where lifting stopped; the payload is not fully recovered.\n';

function parseArgs(argv) {
  const args = {
    inputs: [],
    output: null,
    detect: false,
    plugin: null,
    noDevirt: false,
    noHooks: false,
    noFold: false,
    debug: false,
    strings: false,
    keepHarness: false,
    keepPreamble: false,
    timeout: 90,
    budget: 30,
    maxRuns: 12,
    devirtRounds: 200,
    executor: 'Wave',
    inputText: null,
    outer: null,
  };

  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    if (a === '--detect') { args.detect = true; }
    else if (a === '--plugin') { args.plugin = argv[++i]; }
    else if (a === '--no-devirt') { args.noDevirt = true; }
    else if (a === '--no-hooks') { args.noHooks = true; }
    else if (a === '--no-fold') { args.noFold = true; }
    else if (a === '--debug') { args.debug = true; }
    else if (a === '--strings') { args.strings = true; }
    else if (a === '--keep-harness') { args.keepHarness = true; }
    else if (a === '--keep-preamble') { args.keepPreamble = true; }
    else if (a === '-o' || a === '--output') { args.output = argv[++i]; }
    else if (a === '--timeout') { args.timeout = parseInt(argv[++i], 10); }
    else if (a === '--prelude-file') { args.preludeFile = argv[++i]; }
    else if (a === '--budget') { args.budget = parseInt(argv[++i], 10); }
    else if (a === '--max-runs') { args.maxRuns = parseInt(argv[++i], 10); }
    else if (a === '--devirt-rounds') { args.devirtRounds = parseInt(argv[++i], 10); }
    else if (a === '--executor') { args.executor = argv[++i]; }
    else if (a === '--input-text') { args.inputText = argv[++i]; }
    else if (a === '--outer') { args.outer = argv[++i]; }
    else if (a === '--cfg-json') {
      // extra harness CFG as inline JSON or '@file.json' (e.g. readfile_map,
      // http_map, real_json) -- merged into the cfg of every run
      let spec = argv[++i];
      if (spec.startsWith('@')) spec = fs.readFileSync(spec.slice(1), 'utf8');
      args.cfgJson = JSON.parse(spec);
    }
    else if (!a.startsWith('-')) { args.inputs.push(a); }
  }

  return args;
}

class Job {
  constructor(inputPath, source, args, tracePath, debug, obfuscator = '') {
    this.input = inputPath;
    this.source = source;
    this.sourcePath = inputPath;
    this.args = args;
    this.tracePath = tracePath;
    this.debug = debug;
    this.obfuscator = obfuscator;
  }

  creditHeader() {
    return '';
  }

  get base() {
    return this.tracePath.replace(/\.(deobf\.luau|luau)$/, '');
  }

  path(suffix) {
    return this.base + suffix;
  }

  wrote(p) {
    if (this.debug) process.stderr.write(`[+] wrote ${p}\n`);
  }

  write(p, text, encoding = 'utf8') {
    fs.writeFileSync(p, text, { encoding });
    this.wrote(p);
    return p;
  }

  get outdir() {
    return path.dirname(path.resolve(this.tracePath));
  }
}

function collectInputFiles(rawPaths) {
  const files = [];
  const seen = new Set();

  for (const raw of rawPaths) {
    const abs = path.resolve(raw);
    if (!fs.existsSync(abs)) {
      process.stderr.write(`[!] path not found, skipping: ${raw}\n`);
      continue;
    }
    const stat = fs.statSync(abs);
    if (stat.isDirectory()) {
      const entries = fs.readdirSync(abs, { withFileTypes: true });
      for (const entry of entries) {
        if (entry.isFile() && SUPPORTED_EXTENSIONS.includes(path.extname(entry.name).toLowerCase())) {
          const filePath = path.join(abs, entry.name);
          if (!seen.has(filePath)) {
            seen.add(filePath);
            files.push(filePath);
          }
        }
      }
    } else if (stat.isFile()) {
      const ext = path.extname(abs).toLowerCase();
      if (!SUPPORTED_EXTENSIONS.includes(ext)) {
        process.stderr.write(`[!] unsupported extension for ${raw} (expected ${SUPPORTED_EXTENSIONS.join(', ')})\n`);
        continue;
      }
      if (!seen.has(abs)) {
        seen.add(abs);
        files.push(abs);
      }
    }
  }

  return files;
}

// Original script a loadstring dump belongs to: --outer, else the file named like the
// dump minus its `_dump[_lua|_luau]` suffix (loadstring3_dump_lua.txt -> loadstring3.lua).
function findOuterScript(dumpPath, explicit) {
  if (explicit) {
    const abs = path.resolve(explicit);
    return fs.existsSync(abs) && fs.statSync(abs).isFile() ? abs : null;
  }
  const dir = path.dirname(dumpPath);
  const stem = path.basename(dumpPath).replace(/\.[^.]*$/, '').replace(/[_-]?dump(?:[_-]?luau?)?$/i, '');
  if (!stem) return null;
  for (const ext of ['.lua', '.luau']) {
    const cand = path.join(dir, stem + ext);
    if (cand !== dumpPath && fs.existsSync(cand)) return cand;
  }
  return null;
}

async function processFile(absInput, args) {
  let source = fs.readFileSync(absInput, 'latin1');
  // loadstring-logger dump (.txt or .lua): the payload is an escaped string
  // literal inside a wrapper script; decode it back to the plain VM chunk.
  const dump = unwrap.unwrapLoadstringDump(source);
  const fromDump = !!dump;
  if (dump && !args.detect) {
    process.stderr.write(`[*] ${dump.note}\n`);
    // The dumped chunk is the INNER VM chunk: it is called as `...:m7(...)` and
    // gets its constant buffer from the outer script, so on its own it cannot
    // run (readu8: buffer expected, got nil). Pair it with that outer script.
    const outer = findOuterScript(absInput, args.outer);
    if (!outer) {
      throw new Error(
        'this file is a loadstring dump: it holds only the inner VM chunk, which needs the ' +
        'outer script that feeds it its buffer. Put the original script next to it ' +
        '(e.g. loadstring3.lua for loadstring3_dump_lua.txt) or pass --outer <script.lua>.'
      );
    }
    process.stderr.write(`[*] dump pairs with outer script ${path.basename(outer)}; devirtualizing that\n`);
    return processFile(outer, Object.assign({}, args, { outer: null }));
  }
  if (dump) source = dump.source;
  let plugin, confidence;
  if (args.plugin) {
    plugin = detectModule.byName(args.plugin); // force a plugin (e.g. v14.x headers score 0.3)
    confidence = 1.0;
  } else {
    ({ plugin, confidence } = detectModule.detect(source));
  }

  if (args.detect) {
    console.log(`${path.basename(absInput)}\t${plugin.name}\t${confidence.toFixed(2)}\t${plugin.label}`);
    return;
  }

  process.stderr.write(`[*] obfuscator: ${plugin.label} (detected, ${confidence.toFixed(2)})\n`);

  const outdir = path.join(path.dirname(absInput), 'output');
  fs.mkdirSync(outdir, { recursive: true });

  const tracename = path.basename(absInput).replace(/(\.luau?|\.txt)?$/, '.deobf.luau');
  const os = require('os');
  const workdir = args.debug ? null : fs.mkdtempSync(path.join(os.tmpdir(), 'deobf_node_'));

  const tracePath = args.debug
    ? (args.output || path.join(outdir, tracename))
    : path.join(workdir, tracename);
  const final = (args.output && args.inputs.length === 1)
    ? args.output
    : path.join(outdir, path.basename(absInput));

  fs.mkdirSync(path.dirname(path.resolve(final)), { recursive: true });

  try {
    const fixed = detectModule.restoreHeaderNewline(source);
    let jobSource = source;
    let sourcePath = absInput;

    if (fromDump) {
      sourcePath = path.join(workdir || outdir, path.basename(absInput).replace(/\.[^.]*$/, '') + '.chunk.lua');
      fs.writeFileSync(sourcePath, source, 'latin1');
    } else if (fixed !== source) {
      process.stderr.write('[*] header comment ran into the code: split it\n');
      jobSource = fixed;
      sourcePath = path.join(workdir || outdir, path.basename(absInput) + '.src.lua');
      fs.writeFileSync(sourcePath, fixed, 'latin1');
    }

    const job = new Job(absInput, jobSource, args, tracePath, args.debug, plugin.label);
    job.sourcePath = sourcePath;

    let result;
    if (plugin.name === 'luarmor_client') {
      // Auth-gated loader: control flow is not virtualized, and tracing can
      // deadlock on wall-clock anti-tamper. Skipped by default; the VM lifter
      // can be forced on an extracted chunk with --plugin luraph_v15 (WIP).
      throw new Error(
        'Luarmor whitelist client detected (auth-gated loader) - automatic lifting is skipped. ' +
        'To try the VM lifter on an extracted chunk anyway, pass --plugin luraph_v15 (work in progress, see STATUS.md).'
      );
    } else if (plugin.name === 'luraph_v15') {
      result = await driver.run(job);
    } else {
      result = await driver.runGeneric(job);
    }

    if (final && result && fs.existsSync(result)) {
      let content = fs.readFileSync(result, 'utf8');
      if (!content.trim()) {
        process.stderr.write(`[!] empty result for ${path.basename(absInput)}: nothing was recovered\n`);
        return null;
      }
      content = content.replace(/^(\s*--(?:[ \t]*(?:Deobfuscated by|Detected obfuscation|Local names are inferred|source:|NOTE: reconstructed|during the trace)[^\n]*\n?|\s*\n))+/, '');
      const markers = (content.match(/error\("devirt: /g) || []).length;
      fs.writeFileSync(final, WATERMARK + (markers > 0 ? PARTIAL_NOTE : '') + content, 'utf8');
      if (markers > 0) {
        process.stderr.write(
          `[!] PARTIAL result: ${markers} 'error("devirt: ...")' marker(s) mark where lifting stopped; ` +
          'the code after them was not recovered\n');
      }
      process.stderr.write(`[+] result: ${final}\n`);
      return final;
    }
    process.stderr.write(`[!] no result for ${path.basename(absInput)}\n`);
    return null;
  } finally {
    if (workdir && fs.existsSync(workdir)) {
      try { fs.rmSync(workdir, { recursive: true, force: true }); } catch {}
    }
  }
}

async function main() {
  process.stderr.write(`[*] ${BRAND} | ${CONTACT} | work in progress: payload recovery is not complete (see STATUS.md)\n`);
  const args = parseArgs(process.argv.slice(2));

  if (args.inputs.length === 0) {
    console.error('Usage: node deob.js <input.lua | folder> [more_files_or_folders...] [-o <output.lua>] [--plugin <name>] [--no-devirt] [--debug] [--detect] [--outer <script.lua>]');
    process.exit(2);
  }

  const files = collectInputFiles(args.inputs);
  if (files.length === 0) {
    console.error('[!] no valid .lua / .luau input files found');
    process.exit(1);
  }

  if (args.detect) {
    for (const file of files) {
      let source = fs.readFileSync(file, 'latin1');
      const dump = unwrap.unwrapLoadstringDump(source);
      if (dump) source = dump.source;
      let plugin, confidence;
      if (args.plugin) { plugin = detectModule.byName(args.plugin); confidence = 1.0; }
      else ({ plugin, confidence } = detectModule.detect(source));
      console.log(`${path.basename(file)}\t${plugin.name}\t${confidence.toFixed(2)}\t${plugin.label}`);
    }
    return;
  }

  if (files.length > 1 && args.output) {
    process.stderr.write('[!] --output is ignored for multiple inputs (each file goes into its own output/ folder)\n');
  }

  let succeeded = 0;
  let failed = 0;

  for (const file of files) {
    process.stderr.write(`\n[*] processing ${file}\n`);
    try {
      const res = await processFile(file, args);
      if (res) succeeded++;
      else failed++;
    } catch (err) {
      process.stderr.write(`[!] failed on ${path.basename(file)}: ${err.message || err}\n`);
      failed++;
    }
  }

  process.stderr.write(`\n[*] done: ${succeeded} succeeded, ${failed} failed out of ${files.length}\n`);
  if (failed > 0 && succeeded === 0) process.exit(1);
}

main().catch(err => {
  process.stderr.write('[!] Fatal error: ' + (err.message || err) + '\n');
  process.exit(1);
});
