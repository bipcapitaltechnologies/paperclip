import { cn } from "../lib/utils";
import { APP_NAME } from "../lib/brand";

/** Text wordmark for the product name; replaces the Paperclip lockup in chrome. */
export function BrandWordmark({ className }: { className?: string }) {
  return (
    <span className={cn("text-xl font-semibold leading-none tracking-tight text-foreground", className)}>
      {APP_NAME}
    </span>
  );
}
