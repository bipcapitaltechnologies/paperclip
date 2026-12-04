import { createLucideIcon } from "lucide-react";
import { BRAND_HEXAGON_PATH } from "../PaperclipLockup";

/**
 * The BIP Capital hexagon mark as a `lucide-react` icon: same props and
 * `LucideIcon` type as any lucide icon, so it drops into icon slots that mean
 * "this product" (managed skills, assistant connections).
 */
export const BrandIcon = createLucideIcon("bip-capital", [
  ["path", { d: BRAND_HEXAGON_PATH, key: "bip-hexagon" }],
]);
