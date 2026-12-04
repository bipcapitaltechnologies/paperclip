#!/usr/bin/env node
/**
 * check-brand.mjs
 *
 * This build is branded BIP Capital. Upstream product branding must not reach
 * users, so this check fails when the upstream product name appears in
 * user-visible text: string literals, template text and JSX text in shipped
 * source, plus the static app shell (index.html, web manifest, offline page).
 *
 * Identifiers, comments, import specifiers and object keys are ignored, as are
 * internal names that are not product copy: lowercase package/CLI names
 * (`paperclipai`), env vars (`PAPERCLIP_*`) and protocol headers
 * (`X-Paperclip-*`). Tests and agent-facing skill bundles are skipped.
 *
 * A line that matches text saved before the rebrand (never displayed) may
 * carry a `// check-brand: legacy` comment to opt out.
 *
 * Usage: node scripts/check-brand.mjs
 */

import { execFileSync } from "node:child_process";
import { existsSync, readFileSync } from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { parseSync } from "oxc-parser";

const UPSTREAM_NAME = "Paperclip";
const LEGACY_MATCH_MARKER = "check-brand: legacy";
// The standalone product name, or a compound such as "Paperclip-managed".
// Not part of an identifier, path, package, header (X-Paperclip-Run) or URL.
const VISIBLE_NAME = /(?<![\w\-/.@#$<])Paperclip(?:(?![\w\-/@])|(?=-[a-z]))/g;

const SOURCE_ROOTS = [
  "ui/src",
  "server/src",
  "cli/src",
  "packages/shared/src",
  "packages/adapters",
  "packages/adapter-utils",
  "packages/plugins",
];
const STATIC_FILES = ["ui/index.html", "ui/public/site.webmanifest", "ui/public/sw.js"];
const SOURCE_EXTENSIONS = /\.(?:ts|tsx|mts|cts|js|jsx|mjs)$/;
// Agent-facing skill bundles are read by agents, not shown as product copy.
const SKIPPED = /(?:^|\/)(?:__tests__|tests|test-support|fixtures|dist|node_modules|skills)\/|\.(?:test|spec|stories)\.[cm]?[jt]sx?$/;

const TEXT_NODE_TYPES = new Set(["Literal", "StringLiteral", "TemplateElement", "JSXText"]);

function isObjectKey(node, parent, key) {
  return key === "key" && parent && !parent.computed &&
    (parent.type === "Property" || parent.type === "TSPropertySignature" || parent.type === "PropertyDefinition");
}

/** Returns `[{ line, text }]` for each user-visible upstream name in a source file. */
export function findVisibleBrandText(filename, source) {
  if (!source.includes(UPSTREAM_NAME)) return [];
  const { program, errors } = parseSync(filename, source);
  if (errors.length > 0 && !program) return [];
  const hits = [];
  const visit = (node, parent, key) => {
    if (!node || typeof node.type !== "string") return;
    if (node.type === "ImportDeclaration" || node.type === "ExportAllDeclaration") return;
    if (node.type === "ExportNamedDeclaration" && node.source) return;
    if (TEXT_NODE_TYPES.has(node.type) && !isObjectKey(node, parent, key)) {
      const text = source.slice(node.start, node.end);
      if (typeof node.value === "string" || node.type !== "Literal") {
        for (const match of text.matchAll(VISIBLE_NAME)) {
          hits.push({ line: lineOf(source, node.start + match.index), text: excerpt(text, match.index) });
        }
      }
    }
    for (const [childKey, child] of Object.entries(node)) {
      if (Array.isArray(child)) child.forEach((item) => visit(item, node, childKey));
      else if (child && typeof child === "object") visit(child, node, childKey);
    }
  };
  visit(program, null, null);
  const lines = source.split("\n");
  return hits.filter((hit) => !lines[hit.line - 1].includes(LEGACY_MATCH_MARKER));
}

/** Returns `[{ line, text }]` for each upstream name in a static shell file. */
export function findStaticBrandText(source) {
  const hits = [];
  for (const match of source.matchAll(VISIBLE_NAME)) {
    hits.push({ line: lineOf(source, match.index), text: excerpt(source, match.index) });
  }
  return hits;
}

function lineOf(source, offset) {
  let line = 1;
  for (let i = 0; i < offset; i++) if (source.charCodeAt(i) === 10) line++;
  return line;
}

function excerpt(text, index) {
  return text.slice(Math.max(0, index - 40), index + 60).replace(/\s+/g, " ").trim();
}

function listSourceFiles(repoRoot) {
  const output = execFileSync("git", ["ls-files", "--", ...SOURCE_ROOTS], { cwd: repoRoot, encoding: "utf8" });
  return output.split("\n").filter((file) =>
    SOURCE_EXTENSIONS.test(file) && !SKIPPED.test(file) && existsSync(path.join(repoRoot, file)));
}

function main() {
  const repoRoot = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
  const failures = [];
  for (const file of listSourceFiles(repoRoot)) {
    const source = readFileSync(path.join(repoRoot, file), "utf8");
    for (const hit of findVisibleBrandText(file, source)) failures.push({ file, ...hit });
  }
  for (const file of STATIC_FILES) {
    const source = readFileSync(path.join(repoRoot, file), "utf8");
    for (const hit of findStaticBrandText(source)) failures.push({ file, ...hit });
  }

  if (failures.length === 0) {
    console.log("  ✓  No upstream product branding in user-visible text.");
    return;
  }
  console.error(`  ✗  Upstream product branding found in ${failures.length} user-visible string(s):\n`);
  for (const { file, line, text } of failures) console.error(`     ${file}:${line}  ${text}`);
  console.error(`\n  Replace it with the BIP Capital name (ui/src/lib/brand.ts) or rephrase.`);
  process.exit(1);
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) main();
