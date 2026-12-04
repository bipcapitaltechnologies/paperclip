import pc from "picocolors";

// BIP Capital wordmark (ANSI Shadow).
const PAPERCLIP_ART = [
  "██████╗ ██╗██████╗    ██████╗ █████╗ ██████╗ ██╗████████╗ █████╗ ██╗     ",
  "██╔══██╗██║██╔══██╗  ██╔════╝██╔══██╗██╔══██╗██║╚══██╔══╝██╔══██╗██║     ",
  "██████╔╝██║██████╔╝  ██║     ███████║██████╔╝██║   ██║   ███████║██║     ",
  "██╔══██╗██║██╔═══╝   ██║     ██╔══██║██╔═══╝ ██║   ██║   ██╔══██║██║     ",
  "██████╔╝██║██║       ╚██████╗██║  ██║██║     ██║   ██║   ██║  ██║███████╗",
  "╚═════╝ ╚═╝╚═╝        ╚═════╝╚═╝  ╚═╝╚═╝     ╚═╝   ╚═╝   ╚═╝  ╚═╝╚══════╝",
] as const;

const TAGLINE = "The app people use to manage AI agents for work";

export function printPaperclipCliBanner(): void {
  const lines = [
    "",
    ...PAPERCLIP_ART.map((line) => pc.yellow(line)),
    pc.blue("  ───────────────────────────────────────────────────────"),
    pc.bold(pc.white(`  ${TAGLINE}`)),
    "",
  ];

  console.log(lines.join("\n"));
}
