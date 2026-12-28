---
name: starship-dotfiles
description: Update and verify Starship themes, prompt previews, and Windows or Linux setup guides in this dotfiles repository.
---

# Starship dotfiles

## Change a theme safely

- Edit the repository TOML, not the live `~/.config/starship.toml` or shell profile, unless the user asks to apply it. Use `STARSHIP_CONFIG` in a disposable terminal or process to preview it. Back up live files before changing them and document how to undo the change.
- Keep palette changes local. When softening an accent, leave the previous hex value commented immediately above the active value. On dark backgrounds, compare the changed text and its actual background; aim for at least 4.5:1 for ordinary text. On Powerline themes, measure against the segment colour, not the terminal background.
- Use glyphs supported by the intended font. For JetBrainsMono Nerd Font Mono, prefer `↑`, `↓`, and `↑↓` over Starship's default `⇡` and `⇣`. To preserve counts in themes that already use them, keep `${count}`, `${ahead_count}`, and `${behind_count}` in the replacement formats.
- Use `$fill` for PowerShell layouts rather than `right_format`. Test both a narrow and a wide terminal. For transient prompts, define the short-prompt function before Starship init and enable it after init.

## Verify and publish previews

1. Render `starship prompt` with the installed version in a synthetic Git project and in a plain folder. Exercise failure and slow-command output, and test ahead, behind, and diverged histories when changing Git glyphs. Check stderr for warnings and use `starship timings` when performance matters.
2. Render with synthetic `user@host` and example paths. Strip ANSI before checking text, or join the SVG `<text>` nodes before scanning for real usernames, hostnames, and absolute paths: colour changes can split an identifier across nodes.
3. Update both `previews/` and the corresponding embedded SVGs in `z_all_preview.html`. Give each inline SVG unique clip-path IDs. Verify the longest prompt fits the viewBox and open the finished gallery in a fresh or reloaded tab to avoid stale images.
4. Update examples and measurements in `00_Configs.md` when output changes. Keep underscore anchors, `<br>` breaks in callouts, and a short decision path in diagrams; put the less common options in the table.

## Write setup guides

- Lead with what the reader needs to do. Explain non-obvious flags, distinguish official documentation from local tests, and avoid first-person test narration. Show a try-before-install path and how to restore the prior setup.
- Set the font in the terminal host, not in Starship. In VS Code, distinguish `editor.fontFamily` from `terminal.integrated.fontFamily`; in Windows Terminal, use the shell profile's Appearance settings, not Windows Settings. If a new Starship install works in a fresh PowerShell but not in VS Code, fully quit and reopen VS Code so it inherits the updated `PATH`.
- Keep shared VS Code settings free of machine-specific paths and secrets. Preserve unrelated theme colours, and use JSON with Comments when validating a commented settings export.
- Treat AI terminal settings separately from a Starship shell prompt. Claude Code can call `starship statusline claude-code` on versions that support it; OpenCode configures its own TUI. Verify current provider docs and version before documenting a settings file, hook, or environment variable.
- Keep the plain agent prompt deterministic: labels such as `cwd=` and `exit=`, no clock or ANSI, and an explicit `exit=0`. Do not assume that `AI_AGENT` is present in every agent terminal.
