/**
 * Product identity shown to users. The visual identity (palette, type) lives
 * in the `--bip-*` tokens in `index.css`; the artwork lives in
 * `components/PaperclipLockup.tsx`.
 *
 * `scripts/check-brand.mjs` fails the build if upstream product branding
 * reappears in user-visible UI copy.
 */
export const BRAND = {
  /** Product name used in titles, copy and accessible labels. */
  name: "BIP Capital",
} as const;
