import assert from "node:assert/strict";
import test from "node:test";
import { findStaticBrandText, findVisibleBrandText } from "./check-brand.mjs";

const lines = (hits) => hits.map((hit) => hit.line);

test("flags the upstream name in string, template and JSX text", () => {
  const source = [
    'const title = "Sign in to Paperclip";',
    "const body = `Paperclip will retry ${task}`;",
    "export const View = () => <p>Open Paperclip settings</p>;",
    'const hint = "Defaults to Paperclip-managed storage.";',
  ].join("\n");
  assert.deepEqual(lines(findVisibleBrandText("view.tsx", source)), [1, 2, 3, 4]);
});

test("ignores identifiers, comments, imports, keys and internal names", () => {
  const source = [
    'import { Paperclip } from "lucide-react";',
    "// Paperclip upstream comment",
    "const icon = <Paperclip className=\"size-4\" />;",
    'const map = { Paperclip: 1, "Paperclip": 2 };',
    'const headers = { "X-Paperclip-Run": id };',
    'const cmd = "npx paperclipai onboard";',
    'const env = "PAPERCLIP_API_URL";',
    'const name = "BIP Capital";',
  ].join("\n");
  assert.deepEqual(findVisibleBrandText("view.tsx", source), []);
});

test("flags the upstream name in static shell files", () => {
  assert.deepEqual(lines(findStaticBrandText("<title>BIP Capital</title>\n<h1>Paperclip is offline</h1>")), [2]);
  assert.deepEqual(findStaticBrandText('<link href="/paperclip-thinking.svg">'), []);
});

test("allows lines marked as legacy matches for pre-rebrand records", () => {
  const source = 'const legacy = text === "Paperclip"; // check-brand: legacy match for old rows';
  assert.deepEqual(findVisibleBrandText("match.ts", source), []);
});
