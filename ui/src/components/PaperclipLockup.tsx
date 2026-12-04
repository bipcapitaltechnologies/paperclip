import type { HTMLAttributes, SVGProps } from "react";
import { cn } from "../lib/utils";
import { BRAND } from "../lib/brand";

/**
 * Brand artwork for the BIP Capital identity. The component names are kept
 * from the upstream codebase so imports stay stable; nothing here renders
 * upstream branding.
 *
 * Until the official `bip-logo-white` / `bip-logo-dark` files are supplied,
 * the lockup is the brand guide's text placeholder ("BIP ⬡ CAPITAL" in
 * Helvetica Neue Bold) and the mark is the hexagon glyph. Swap the artwork
 * here when the logo files arrive; every caller picks it up.
 */

/** Pointy-top hexagon in a 24×24 box, shared by the mark and loading icon. */
export const BRAND_HEXAGON_PATH = "M12 2 L20.66 7 V17 L12 22 L3.34 17 V7 Z";

interface BrandArtworkProps {
  decorative?: boolean;
  title?: string;
}

interface PaperclipLockupProps
  extends Omit<HTMLAttributes<HTMLSpanElement>, "children" | "title">,
    BrandArtworkProps {}

/**
 * The full lockup: wordmark plus hexagon. Text follows `currentColor` (white
 * on dark surfaces, black on light); the hexagon is always brand orange.
 * Size it with a text-size class; `h-*` classes set the line box.
 */
export function PaperclipLockup({
  decorative = false,
  title = BRAND.name,
  className,
  ...rest
}: PaperclipLockupProps) {
  return (
    <span
      {...rest}
      className={cn(
        "inline-flex items-center gap-1.5 whitespace-nowrap font-sans font-bold uppercase leading-none tracking-wide",
        className,
      )}
      role={decorative ? undefined : "img"}
      aria-hidden={decorative ? true : undefined}
      aria-label={decorative ? undefined : title}
    >
      <span aria-hidden="true">BIP</span>
      <PaperclipMark decorative className="h-lh w-auto text-primary" />
      <span aria-hidden="true">Capital</span>
    </span>
  );
}

type PaperclipMarkProps = Omit<SVGProps<SVGSVGElement>, "children"> & BrandArtworkProps;

/** The hexagon mark alone, filled with `currentColor`. */
export function PaperclipMark({
  decorative = false,
  title = BRAND.name,
  className,
  ...rest
}: PaperclipMarkProps) {
  return (
    <svg
      {...rest}
      className={className}
      viewBox="2 1.5 20 21"
      fill="currentColor"
      role={decorative ? undefined : "img"}
      aria-hidden={decorative ? true : undefined}
      aria-label={decorative ? undefined : title}
      focusable="false"
    >
      <path d={BRAND_HEXAGON_PATH} />
    </svg>
  );
}
