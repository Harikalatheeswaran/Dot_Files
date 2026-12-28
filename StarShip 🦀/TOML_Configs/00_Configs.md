<a id="top"></a>

# 🎨 Starship Prompt Gallery & Research

> A collection of ready-to-use `starship.toml` files and the research behind them.<br>
> Every config was **run through Starship 1.28.1**.<br>

![Starship](https://img.shields.io/badge/Starship-1.28.1-DD0B78?logo=starship&logoColor=white)
![Shell](https://img.shields.io/badge/PowerShell-5.1%20tested-5391FE?logo=powershell&logoColor=white)
![Windows Terminal](https://img.shields.io/badge/Windows%20Terminal-1.25-4D4D4D?logo=windowsterminal&logoColor=white)

---

<a id="index"></a>

## 📑 Index

| # | Section | What is in it |
|---|---|---|
| 1 | [Quick start](#quick_start) | Try a prompt, install it, undo it (Windows and Linux) |
| 2 | [Pick in 10 seconds](#pick_fast) | A flowchart and the one-line answer |
| 3 | [The gallery](#gallery) | 11 prompt configs and a transient-prompt script, with pictures |
| 4 | [Side-by-side numbers](#compare) | Size, glyphs, contrast and speed, measured |
| 5 | [Most readable](#readable) | Contrast measurements and top picks |
| 6 | [Most productive](#productive) | Density, typing room, speed |
| 7 | [AI-friendly](#ai_friendly) | Agent prompts, [Claude Code](#ai_claude) and [OpenCode](#ai_opencode) |
| 8 | [Creative extras](#extras) | Transient prompt, palette switch, prod warnings and more |
| 9 | [What works in PowerShell](#powershell) | The feature table that decides what is possible |
| 10 | [Research: 9 styles](#styles) | Common prompt layouts |
| 11 | [Official presets](#presets) | The built-in `starship preset` list, rendered |
| 12 | [Famous developers & collections](#devs) | Who uses what, and where to look |
| 13 | [Daily-driver pick](#my_pick) | A calm prompt with tidy scrollback |
| 14 | [Known issues & test coverage](#honest) | Limitations and what was verified |
| 15 | [Credits](#credits) | Sources and licences |

---

<a id="quick_start"></a>

## 🚀 1. Quick start

> [!NOTE]
> Open your terminal in the **root of this repo**.<br>
> `StarShip*` matches the `StarShip 🦀` folder without typing the emoji.<br>
> Steps A, B and D were tested in Windows PowerShell 5.1 and Git Bash with a temporary home folder.<br>

<a id="quick_try"></a>

### 👀 A. Try one without installing (this terminal only)

**Windows PowerShell**

```powershell
$env:STARSHIP_CONFIG = (Resolve-Path ".\StarShip*\TOML_Configs\Catppuccin_Minimal.toml").Path
```

**Linux / macOS / Git Bash**

```bash
export STARSHIP_CONFIG="$(cd StarShip*/TOML_Configs && pwd)/Catppuccin_Minimal.toml"
```

Swap the file name for any config in this folder. Close the terminal (or run the line below) to go back to your normal prompt:

```powershell
Remove-Item Env:STARSHIP_CONFIG        # Windows
```

```bash
unset STARSHIP_CONFIG                  # Linux / macOS
```

| Part | Meaning |
|---|---|
| `$env:STARSHIP_CONFIG` | A setting Starship reads **every time it draws a prompt**. It overrides the default `~/.config/starship.toml`. |
| `Resolve-Path` | Turns the wildcard path into the real full path. `.Path` keeps just the text. |
| `export` | Makes the variable visible to Starship (bash/zsh). |
| `unset` / `Remove-Item Env:` | Deletes the variable again. |

<a id="quick_install"></a>

### 💾 B. Install one for good (with a backup first)

**Windows PowerShell**

```powershell
New-Item -ItemType Directory -Force "$HOME\.config" | Out-Null
if (Test-Path "$HOME\.config\starship.toml") { Copy-Item "$HOME\.config\starship.toml" "$HOME\.config\starship.toml.before-configs.bak" }
Copy-Item ".\StarShip*\TOML_Configs\Catppuccin_Minimal.toml" "$HOME\.config\starship.toml" -Force
```

**Linux / macOS**

```bash
mkdir -p ~/.config
[ -f ~/.config/starship.toml ] && cp ~/.config/starship.toml ~/.config/starship.toml.before-configs.bak
cp StarShip*/TOML_Configs/Catppuccin_Minimal.toml ~/.config/starship.toml
```

Open a **new** terminal to see it.

| Part | Meaning |
|---|---|
| `New-Item -ItemType Directory -Force` | Creates the folder if missing; `-Force` means "no error if it already exists". |
| `\| Out-Null` | Hides the "folder created" message. |
| `Test-Path` / `[ -f ... ]` | Check that the file exists before backing it up. |
| `Copy-Item` / `cp` | Copy a file. `-Force` allows overwriting the old `starship.toml`. |
| `.before-configs.bak` | The backup's name: your old file plus this suffix. |

<a id="quick_paste"></a>

### 📋 C. No terminal commands: copy and paste

1. Open the `.toml` file on GitHub, click **Copy raw file** (the two-squares icon).
2. In PowerShell run `notepad "$HOME\.config\starship.toml"` (Linux: `nano ~/.config/starship.toml`).
3. Select all, paste, save, open a new terminal.

<a id="quick_revert"></a>

### ↩️ D. Go back

```powershell
Copy-Item "$HOME\.config\starship.toml.before-configs.bak" "$HOME\.config\starship.toml" -Force
```

```bash
cp ~/.config/starship.toml.before-configs.bak ~/.config/starship.toml
```

If you had no config before, delete `starship.toml` instead. For removing Starship itself and the full beginner walkthrough, see [StarShip_Setup.md](../StarShip_Setup.md).

> [!IMPORTANT]
> Most themes need a **Nerd Font** (the guide uses *JetBrainsMono Nerd Font Mono*).<br>
> For a prompt without special symbols, try [Plain_ASCII](#cfg_plain_ascii) or [AI_Friendly](#cfg_ai_friendly).<br>

[⬆ back to index](#index)

---

<a id="pick_fast"></a>

## 🧭 2. Pick in 10 seconds

```mermaid
flowchart TD
    Start{"Who reads the prompt?"}
    Start -->|Agent or script| AI["AI_Friendly"]
    Start -->|You| Font{"Nerd Font installed?"}
    Font -->|No| Plain["Plain_ASCII"]
    Font -->|Yes| Layout{"Prefer a dense one-liner?"}
    Layout -->|Yes| Dev["Dev_Dashboard"]
    Layout -->|No| Min["Catppuccin_Minimal"]
```

| If you want... | Use |
|---|---|
| A quiet daily prompt | [Catppuccin_Minimal](#cfg_catppuccin_minimal) + [transient prompt](#extra_transient) |
| Best contrast (easiest to read) | [AI_Friendly](#cfg_ai_friendly) (12.2:1), then [Catppuccin_Powerline](#cfg_catppuccin_powerline) (8.1:1) |
| Most information per line | [Dev_Dashboard](#cfg_dev_dashboard) |
| Works on any font / server | [Plain_ASCII](#cfg_plain_ascii) |
| A timestamp or monochrome look | [Info_Bar](#cfg_info_bar) or [Nothing_Dot](#cfg_nothing_dot) |
| Most fun | [Batman_Gotham](#cfg_batman_gotham), [Joker](#cfg_joker), [hacker](#cfg_hacker) |

[⬆ back to index](#index)

---

<a id="gallery"></a>

## 🖼️ 3. The gallery

**[All previews on one page](z_all_preview.html)** — open the HTML file locally in a browser to compare the themes, palette variants and transient prompt.

> [!NOTE]
> **Previews:** Drawn from Starship output, not screenshots. Your terminal may look slightly different.<br>
> **Privacy:** `user@host` stands in for the username and computer name in the examples. The live themes still use your system values.<br>
> **Demo project:** Python 3.11, Node 24, branch `main`, one commit ahead, one stash and one file each modified, staged and untracked.<br>
> **Text samples:** `⎇` means Git branch, `⊞` means operating system and `🦇` represents the bat icon. Other icons are omitted.<br>
> **Common Git marks:** `!` modified, `+` staged, `?` untracked, `≡` stash, `↑` ahead. Some themes use different marks.<br>

| Config | Look | Lines | Font | Mood |
|---|---|---|---|---|
| [Catppuccin_Minimal](#cfg_catppuccin_minimal) | Pure-style, pastel | 2 | Nerd (1 icon) | Calm ⭐ |
| [Nothing_Dot](#cfg_nothing_dot) | Black, white, one red, dots | 2 | Any | Quiet |
| [Catppuccin_Powerline](#cfg_catppuccin_powerline) | Rounded pills | 2 | Nerd | Pretty |
| [Info_Bar](#cfg_info_bar) | Frame with clock | 2 | Nerd (1 icon) | Tidy |
| [Dev_Dashboard](#cfg_dev_dashboard) | Dense one-liner | 1 | Nerd | Busy |
| [Batman_Gotham](#cfg_batman_gotham) | Slanted purple/yellow | 2 | Nerd | Fun |
| [Plain_ASCII](#cfg_plain_ascii) | Letters only | 2 | **Any** | Universal |
| [AI_Friendly](#cfg_ai_friendly) | `key=value`, no colour | 2 | **Any** | Machine-readable |
| [Joker_StarShip](#cfg_joker) | Neon green/purple/cyan | 2 | Nerd | Fun |
| [starship_hacker](#cfg_hacker) | Kali-style green | 2 | Nerd | Fun |
| [base_starship](#cfg_base) | Your original baseline | 2 | Nerd | Plain |
| [Transient_Prompt.ps1](#extra_transient) | Not a theme: shrinks old prompts | - | - | Tidy ⭐ |

<a id="cfg_catppuccin_minimal"></a>

### ⭐ Catppuccin_Minimal

<img src="previews/Catppuccin_Minimal.svg" width="760" alt="Catppuccin_Minimal prompt: folder, git branch and marks, Python and Node versions, then an arrow on the second line">

```text
~\Projects\my-app  ⎇ main ≡1 !1 +1 ?1 ↑1  py 3.11 node 24
❯
```

[`Catppuccin_Minimal.toml`](Catppuccin_Minimal.toml): a Pure-style two-line prompt. The info is on top; the line you type on starts at the far left. One colour per job (blue = where, grey = branch, peach = uncommitted work, yellow = slow command), and nothing extra when there is nothing to say.

- **Four flavours with one line**: `palette = "catppuccin_mocha"` (default), `catppuccin_macchiato`, `catppuccin_frappe`, `catppuccin_latte`. **Latte is for light terminals only** (its text is 2.4:1 on a dark background).
- **Only icon:** the branch glyph. Everything else is plain Unicode.
- **Measured:** min contrast 6.93:1 (Windows Terminal) / 7.44:1 (VS Code), 100% of text at or above 4.5:1.

<img src="previews/Catppuccin_Minimal_flavours.svg" width="760" alt="The same prompt in four Catppuccin flavours">

<a id="cfg_nothing_dot"></a>

### ⚪ Nothing_Dot

<img src="previews/Nothing_Dot.svg" width="760" alt="Nothing_Dot prompt: monochrome with a row of dots and the clock at the right edge, then a solid dot">

```text
~\Projects\my-app ⎇ main ≡1 ○1 ●1 ·1 ↑1  py·3.11 node·24 ······················ 15:13
●
```

[`Nothing_Dot.toml`](Nothing_Dot.toml): white, grey and **one** red, inspired by the Nothing-OS look. The arrow is a solid `●`; after a failed command it turns red and `○ 1` shows the exit code. A line of dots joins the folder to a right-aligned clock (made with `$fill`, because `right_format` does not work in PowerShell).

- Red `#FF3B3B` is used **only for errors**. It reaches 5.94:1 on black, compared with 4.05:1 for `#D71921`.
- The dotted line stretches to fit and adjusts the next time the prompt redraws after a resize.
- **Measured:** min contrast 5.53:1 / 5.94:1.

<a id="cfg_catppuccin_powerline"></a>

### 💊 Catppuccin_Powerline

<img src="previews/Catppuccin_Powerline.svg" width="760" alt="Catppuccin_Powerline: coloured segments with arrows for OS, folder, git, languages">

```text
(⊞ ▶ ~\Projects\my-app ▶ ⎇ main ≡1 !1 +1 ?1 ↑1 ▶ 3.11 ▶ 24 ▶
❯
```

[`Catppuccin_Powerline.toml`](Catppuccin_Powerline.toml): a rounded cap, then coloured segments: OS (mauve), folder (blue), git (green), languages (peach), a red pill for a failed command and a yellow pill for slow ones. Text is dark on every pill.

- Each arrow takes the **previous segment's colour as its foreground** (`fg:prev_bg`), as shown by the ANSI output.
- Mocha, macchiato and frappe are supported; **latte is not** (explained in the file's header).
- **Measured:** min contrast 8.1:1 on both terminals.
- Needs a Nerd Font; the pill edges depend on how your terminal draws glyphs (see [known issues](#honest)).

<img src="previews/Catppuccin_Powerline_flavours.svg" width="760" alt="Catppuccin_Powerline in three dark flavours">

<a id="cfg_info_bar"></a>

### 🧱 Info_Bar

<img src="previews/Info_Bar.svg" width="760" alt="Info_Bar: a framed first line with the folder and git on the left and languages, duration and clock on the right">

```text
╭─ ~\Projects\my-app ⎇ main ≡1 !1 +1 ?1 ↑1  ────────── py 3.11 · node 24 · 15:13 ─╮
╰─❯
```

[`Info_Bar.toml`](Info_Bar.toml): the left side says **where** you are (folder, git); the right side says **what is running** (languages, last duration, exit code, clock). Nord colours. The clock is a free timestamp for every command, handy when you scroll back.

- A `$fill` stretches the line to the window width. When a command fails: `... · 4s · ✗ 1 · 15:13 ─╮`.
- Tested at 100 columns in a real PowerShell session captured through a terminal-emulator library: the line did not wrap. If your terminal wraps it, delete the final `[ ─╮](frame)` (noted in the file).
- **Measured:** min contrast 7.99:1 / 8.58:1 (5.1:1 on Nord's own background).

<a id="cfg_dev_dashboard"></a>

### 🧰 Dev_Dashboard

<img src="previews/Dev_Dashboard.svg" width="760" alt="Dev_Dashboard: a single dense line with OS, folder, git, line changes, languages">

```text
⊞ ~\Projects\my-app ⎇ main ≡1 !1 +1 ?1 ↑1 +15 -8 3.11 24 ❯
```

[`Dev_Dashboard.toml`](Dev_Dashboard.toml): everything a developer needs on **one line**, only when it matters: OS, folder, git, `+added -removed` lines, Python, Node, Rust, Go, Docker, Kubernetes, Terraform, slow-command timer, background jobs and the exit code of a failed command. Tokyo Night colours.

In a folder with `Dockerfile`, `main.tf` and `kustomization.yaml` it also shows `docker context`, `k8s context (namespace)` and `terraform workspace`. In an empty folder it is tiny.

- Trade-off: it is the busiest prompt, and typing starts after it. Turn modules off with `disabled = true` if lines get long.
- **Measured:** min contrast 5.25:1 / 5.63:1 (4.58:1 on Tokyo Night's own background).

<a id="cfg_batman_gotham"></a>

### 🦇 Batman_Gotham

<img src="previews/Batman_Gotham.svg" width="760" alt="Batman_Gotham: slanted segments in purple, blue, yellow and green with a bat icon">

```text
◢ 🦇 ◤ ~\Projects\my-app ◤ ⎇ main ≡1 !1 +1 ?1 ↑1 ◤ 3.11 ◤ 24 ◤
❯
```

[`Batman_Gotham.toml`](Batman_Gotham.toml): slanted separators and the colours of *Batman: The Animated Series*: Joker purple (OS), cape blue (folder), Bat-Signal yellow (git), Robin green (languages), crimson (failed command, slow command).

- Python and Node share one green segment, so the arrow between them is invisible by design.
- The error arrow uses `#FC8181` for better contrast on black.
- **Measured:** min contrast 4.54:1. Palette credit: *jpwhite3/starship-batman-powerline* (MIT); this file is a fresh layout.

<a id="cfg_plain_ascii"></a>

### 🔤 Plain_ASCII

<img src="previews/Plain_ASCII.svg" width="760" alt="Plain_ASCII: only letters and symbols from the keyboard">

```text
~\Projects\my-app on main *1 !1 +1 ?1 ^1 py 3.11 node 24 took 4s x 1
>
```

[`Plain_ASCII.toml`](Plain_ASCII.toml): keyboard characters only (0 non-ASCII characters, checked). It uses your terminal's **own named colours** (`bright-*`), so whatever theme you chose still applies. Marks: `!` modified, `+` staged, `?` untracked, `^` ahead, `v` behind, `*` stash, `x` deleted, `>` renamed, `=` conflict.

- Best for SSH, servers, old terminals and any font without icons.
- The branch is plain **bold** on purpose: the default Windows Terminal purple is only 3.2:1.
- **Measured:** min contrast 5.09:1 / 5.88:1.

<a id="cfg_ai_friendly"></a>

### 🤖 AI_Friendly

<img src="previews/AI_Friendly.svg" width="760" alt="AI_Friendly: labelled key=value text, no colour">

```text
cwd=~\Projects\my-app git=main *1 !1 +1 ?1 ^1 py=3.11 node=24 took=4s exit=1
>
```

[`AI_Friendly.toml`](AI_Friendly.toml): built to be read by tools and AI agents. Details and how to use it only inside an agent terminal are in [section 7](#ai_friendly).

<a id="cfg_joker"></a>

### 🃏 Joker_StarShip

<img src="previews/Joker_StarShip.svg" width="760" alt="Joker_StarShip: Kali-style frame in neon green, purple and cyan">

```text
┌──(user@host)-[~\Projects\my-app] ⎇ main [$!+?↑] v3.11.9 v24.14.0 [14:32:07]
└─❯
```

[`Joker_StarShip.toml`](Joker_StarShip.toml): neon green frame, readable purple `#AC69DE` for the host and branch, and softer cyan `#43A9B8` for `@` and the folder. The original neon cyan is kept as a comment in the palette.

<a id="cfg_hacker"></a>

### 💻 starship_hacker

<img src="previews/starship_hacker.svg" width="760" alt="starship_hacker: Kali-style two-line prompt in green">

```text
┌──(user@host)-[~\Projects\my-app] ⎇ main [$!+?↑] v3.11.9 v24.14.0 [14:32:07]
└─❯
```

[`starship_hacker.toml`](starship_hacker.toml): the Kali-style green theme. Pairs with the random ASCII greeting ([greeting.ps1](../greeting.ps1), [greeting.sh](../greeting.sh)); see [Level Up in the guide](../StarShip_Setup.md#level_up).

- The folder uses softer cyan `#43A9B8` and the clock uses muted green `#6A916C`. The original neon cyan is kept as a comment in the palette.

<a id="cfg_base"></a>

### 🧱 base_starship

<img src="previews/base_starship.svg" width="760" alt="Base prompt: cyan directory, Git status, language versions and an arrow on the next line">

[`base_starship.toml`](base_starship.toml): your starting config (directory in bold cyan, git, Python, Node, Rust, duration, then a new line and the arrow). Keep it as the "known good" fallback.

[⬆ back to index](#index)

---

<a id="compare"></a>

## 📊 4. Side-by-side numbers

Measurements use `starship prompt` output from the demo project and an empty folder.

| Config | Lines | Widest line* | Non-ASCII chars | Nerd glyphs | Min contrast: Windows Terminal | Min contrast: VS Code terminal | Text ≥ 4.5:1 |
|---|---:|---:|---:|---:|---:|---:|---:|
| AI_Friendly | 2 | 68 | 0 | 0 | 12.18 | 9.58 | 100% |
| Catppuccin_Powerline | 2 | 66 | 13 | 10 | 8.10 | 8.10 | 100% |
| Info_Bar | 2 | 83 | 22 | 1 | 7.99 | 8.58 | 100% |
| Catppuccin_Minimal | 2 | 57 | 4 | 1 | 6.93 | 7.44 | 100% |
| Nothing_Dot | 2 | 83 | 30 | 0 | 5.53 | 5.94 | 100% |
| Dev_Dashboard | 1 | 63 | 7 | 4 | 5.25 | 5.63 | 100% |
| Plain_ASCII | 2 | 57 | 0 | 0 | 5.09 | 5.88 | 100% |
| Batman_Gotham | 2 | 66 | 13 | 10 | 4.54 | 4.54 | 100% |
| Joker_StarShip | 2 | 89 | 10 | 3 | 5.36 | 5.75 | 100% |
| starship_hacker | 2 | 89 | 10 | 3 | 4.60 | 4.94 | 100% |

\* Characters in the demo project. Nerd glyphs count as one character each.

**Prompt time** (median of several runs on the test PC, including Starship starting up):

| Where | Every config |
|---|---|
| Inside the demo git project | about 450 to 550 ms |
| In a plain folder | about 65 to 85 ms |

The look of a prompt costs almost nothing. Every config spends its time in the **same** places, so they all measured alike. More in [Most productive](#productive).

[⬆ back to index](#index)

---

<a id="readable"></a>

## 👁️ 5. Most readable

**Method.** The WCAG 2 contrast ratio, `(L1 + 0.05) / (L2 + 0.05)`, compares each character's foreground against its segment or terminal background. For normal-size text, **4.5:1** meets AA and **7:1** meets AAA. The terminal backgrounds were Windows Terminal Campbell (`#0C0C0C`) and the black VS Code terminal from [VS_Code_Settings.json](../../VS_Code/VS_Code_Settings.json).

| Rank | Config | Why |
|---|---|---|
| 🥇 Highest contrast | **AI_Friendly** | No colour at all; the terminal's own text colour (12.2:1) |
| 🥈 Best coloured | **Catppuccin_Powerline** | Dark text on pastel pills, 8.1:1 everywhere |
| 🥉 Best coloured text-only | **Info_Bar**, **Catppuccin_Minimal** | 8.0:1 and 6.9:1 |
| 😌 Easiest on the eyes (opinion) | **Catppuccin_Minimal** | Soft pastels, tiny amount of colour, lots of empty space |
 
- **Neon is not always readable.** The original Joker purple `#9D00FF` was under 4:1 on black; the lighter `#AC69DE` keeps the purple accent readable.
- **Light themes need a light terminal.** Catppuccin *latte* text is 2.4:1 on a dark background, so only Catppuccin_Minimal offers it and it says so.
- **Terminal ANSI purple is weak.** Windows Terminal's default purple `#B4009E` is 3.2:1, so Plain_ASCII uses bold instead of purple.
- **VS Code can adjust low contrast.** `terminal.integrated.minimumContrastRatio` defaults to 4.5. The table compares configured colours, not the editor's adjusted output.
- **Fonts matter too.** JetBrainsMono Nerd Font Mono includes `↑` and `↓` but not Starship's default `⇡` and `⇣`. Joker and Hacker now use `↑` for ahead, `↓` for behind and `↑↓` for diverged.

[⬆ back to index](#index)

---

<a id="productive"></a>

## ⚡ 6. Most productive

"Productive" is a mix of **scan speed**, **typing room**, **vertical space** and **speed**.

| Goal | Best choice | Why |
|---|---|---|
| Fast to scan | Catppuccin_Minimal | One colour per job, and a clean repo shows no git marks at all |
| Most info per glance | Dev_Dashboard | One line with git, lines changed, 4 languages, Docker, k8s, Terraform, jobs and the exit code |
| Most typing room | Any two-line prompt | Your command starts at column 0 however long the folder name is |
| Least vertical space | Dev_Dashboard | One line per prompt (a two-line prompt plus [transient](#extra_transient) is just as tidy) |
| Best history trail | Info_Bar | A timestamp on every prompt; also shows exit code and duration |
| Fewest surprises | Plain_ASCII | Same everywhere |

**What costs time.** `starship timings` in the demo project:

| Module | Time |
|---|---:|
| directory | about 200 ms |
| git_status | about 185 to 190 ms |
| nodejs | about 81 ms |
| python | about 47 to 50 ms |
| everything else | under 5 ms each |

Take-aways: colours and symbols are free; **git and language detection are not**. Run `starship timings` in your own slow folder, then add `disabled = true` under the module that hurts. Dev_Dashboard sets `command_timeout = 800` and AI_Friendly sets `500` so a slow tool cannot freeze the prompt for long.

[⬆ back to index](#index)

---

<a id="ai_friendly"></a>

## 🤖 7. AI-friendly setups

| Idea | What it does | Status |
|---|---|---|
| **A. A prompt agents can read** | `AI_Friendly.toml`: labelled text, no colour | Built; metrics measured |
| **B. Switch to it only for agents** | `AI_AGENT` check in your profile | Tested end-to-end in a real PowerShell |
| **C. Starship as a Claude Code status line** | `starship statusline claude-code` | Tested with sample data |
| **D. OpenCode's terminal UI** | Built-in dark theme or minimal UI, separate from Starship | Based on the OpenCode v2 docs |

<a id="ai_prompt"></a>

### A. The prompt design

```text
cwd=~\Projects\my-app git=main *1 !1 +1 ?1 ^1 py=3.11 node=24 took=4s exit=1
>
```

What makes the output easier to parse:

- **Zero colour codes, zero non-ASCII characters** (both counted): nothing to strip, nothing to mis-decode.
- **Every value has a label** (`cwd=`, `git=`, `exit=`), so "which folder?" and "did it fail?" need no guessing from icons.
- **`exit=0` is printed on success too** so "it worked" is a visible fact, not an absence.
- **Deterministic and short:** no clock, no random order, no blank line between prompts (`add_newline = false`).

> [!NOTE]
> Model performance was not measured.<br>
> The demo output is two lines, up to 68 characters wide, with no ANSI colour codes or non-ASCII characters.<br>

<a id="ai_switch"></a>

### B. Use it only when an agent is driving the terminal

Starship does not detect agents by itself. Some agent shells set `AI_AGENT`, but it is not a standard variable. Check whether your tool sets it before relying on the switch.

```mermaid
flowchart LR
    T["New terminal opens"] --> P["PowerShell profile runs"]
    P --> Q{"AI_AGENT set?"}
    Q -- "yes" --> A["STARSHIP_CONFIG = starship_ai.toml"]
    Q -- "no" --> H["default starship.toml"]
    A --> S["starship init"]
    H --> S
```

**Windows PowerShell** (tested with `AI_AGENT` set and unset):

```powershell
Copy-Item ".\StarShip*\TOML_Configs\AI_Friendly.toml" "$HOME\.config\starship_ai.toml"
notepad $PROFILE
```

Add this line to the profile **above** the `Invoke-Expression (&starship init powershell)` line, then save:

```powershell
if ($env:AI_AGENT) { $env:STARSHIP_CONFIG = "$HOME\.config\starship_ai.toml" }
```

**bash** (verified in Git Bash from a script file), above the `starship init` line in `~/.bashrc`:

```bash
if [ -n "$AI_AGENT" ]; then export STARSHIP_CONFIG="$HOME/.config/starship_ai.toml"; fi
```

Another real-world example of the same trick: *technicalpickles/dotfiles* switches the prompt and the pager when `CURSOR_AGENT=1` (`config/fish/conf.d/cursor_agent.fish`).

<a id="ai_claude"></a>

### C. Starship inside Claude Code

Starship 1.28.1 ships a `statusline` command and three modules (`claude_model`, `claude_context`, `claude_cost`) for [Claude Code's status line](https://code.claude.com/docs/en/statusline). `AI_Friendly.toml` already contains a colour-free `[profiles] claude-code` section.

In `~/.claude/settings.json` (Windows: `%USERPROFILE%\.claude\settings.json`). The `statusLine` field and the JSON that Claude Code sends (`model.display_name`, `cost.total_cost_usd`, `context_window.used_percentage`) match Claude Code's own docs:

```json
{
  "statusLine": { "type": "command", "command": "starship statusline claude-code" }
}
```

Test it without Claude Code by piping this sample JSON into `starship statusline claude-code` while `AI_Friendly.toml` is active:

```json
{"model": {"display_name": "Opus 4"}, "cost": {"total_cost_usd": 1.37}, "context_window": {"used_percentage": 47}}
```

```text
cwd=~\Projects\my-app git=main *1 !1 +1 ?1 ^1 model=Opus 4 ctx=47% cost=$1.37
```

| Flag / part | Meaning |
|---|---|
| `statusline claude-code` | Draw the status line for Claude Code (reads its JSON from standard input) |
| `[profiles] claude-code = "..."` | Your own layout for that status line; used if present |
| `[[claude_cost.display]] threshold = 0` | "Show from 0 upwards". By default cost is hidden under $1 and context under 30% |

> [!WARNING]
> `starship statusline` was tested with sample JSON, not a live Claude Code session.<br>
> It is not documented on starship.rs and may change between versions.<br>

A fancier community option: [martinemde/starship-claude](https://github.com/martinemde/starship-claude) (context progress bar, cost, model).

<a id="ai_opencode"></a>

### D. OpenCode: dark theme and minimal UI

OpenCode draws its own terminal interface. Starship styles the **shell prompt** you launch it from, not the OpenCode footer. The documented OpenCode v2 settings do not provide a Claude-style `statusLine` command, so keep the two configurations separate.

1. Install the CLI using the [official OpenCode guide](https://opencode.ai/docs/). On Windows, grab the standalone ZIP for your architecture, extract it, and add the folder containing `opencode.exe` to `PATH`. Open a new terminal.
2. Run `opencode` from your project folder. Type `/connect` to choose and connect a model provider if you have not set one up yet.
3. Press **Ctrl+P → Open settings → Theme**. Pick **Tokyo Night** (`tokyonight`) and set the mode to **Dark**. Use `/themes` to browse other palettes.

For a manual setup, merge the `theme` block into `~/.config/opencode/cli.json` (`$HOME\.config\opencode\cli.json` in PowerShell). If `XDG_CONFIG_HOME` is set, use its `opencode` subfolder instead. Keep your other settings:

```json
{
  "$schema": "https://opencode.ai/v2/cli.json",
  "theme": { "name": "tokyonight", "mode": "dark" }
}
```

| Command | What it does |
|---|---|
| `opencode` | Opens the full terminal UI in the current project |
| `opencode mini` | Opens the minimal terminal UI on v2 |
| `/themes` | Opens the theme picker inside OpenCode |

**Undo:** Pick the previous theme in OpenCode, or restore your previous `theme` block in `cli.json`. Nothing in `starship.toml` or your shell profile needs to change.

See [OpenCode CLI settings](https://opencode.ai/docs/cli/config/) and [theme options](https://opencode.ai/docs/cli/theme/). The setup follows the v2 docs and was not run locally; older releases may use different settings.

**Community Starship skill references**

| Skill file | Useful idea |
|---|---|
| `wcygan/dotfiles` → `.agents/skills/starship-config/SKILL.md` | Test with `STARSHIP_CONFIG=... starship prompt`, compare `starship timings`, check narrow terminals |
| `mina-atef-00/agent-skills` → `skills/starship-prompt/SKILL.md` | CLI and module reference: `explain`, `toggle`, `timings` |

[⬆ back to index](#index)

---

<a id="extras"></a>

## ✨ 8. Creative extras

All tested on Starship 1.28.1 unless marked otherwise.

<a id="extra_transient"></a>

### 🫧 Transient prompt

After you press **Enter**, the big prompt of the finished command shrinks to one short line. Only the newest prompt stays full-size.

<img src="previews/Transient_Prompt.svg" width="760" alt="Before and after: without the transient prompt every old two-line prompt stays; with it only the newest is full size">

```text
WITHOUT the transient prompt (old prompts pile up)

~\Projects\my-app  ⎇ main
❯ echo one
one

~\Projects\my-app  ⎇ main
❯ echo two
two

~\Projects\my-app  ⎇ main
❯
```

```text
WITH the transient prompt (only the newest is full-size)

❯ echo one
one
❯ echo two
two

~\Projects\my-app  ⎇ main
❯
```

**One command to turn it on** ([`Transient_Prompt.ps1`](Transient_Prompt.ps1)):

```powershell
& (Resolve-Path ".\StarShip*\TOML_Configs\Transient_Prompt.ps1").Path
```

To undo it, add `-Remove`. To test it on a copy first: `-ProfilePath "$HOME\test_profile.ps1"`.

What the script does (all tested): it backs up your profile (`.bak_<date>_<time>`), adds a small function **above** the Starship line and `Enable-TransientPrompt` **below** it, never adds them twice, keeps the file's encoding, and gives a clear error if Starship is not in the profile. `-Remove` restores the original byte for byte.

| Part | Meaning |
|---|---|
| `Enable-TransientPrompt` | Starship's own command: makes **Enter** collapse the old prompt |
| `function Invoke-Starship-TransientFunction { &starship module character }` | What the collapsed prompt looks like: just the `❯` |
| `& (...)` | "Run this script" (`&` is the call operator) |
| `-Remove` | Take both blocks out again |

Tested in Windows PowerShell 5.1 with PSReadLine 2.0.0. PowerShell 7 is supported by Starship but was not tested locally.

<a id="extra_palette"></a>

### 🎚️ Palette switch

`Catppuccin_Minimal` and `Catppuccin_Powerline` keep every colour in a palette table. Change one line to recolour everything:

```toml
palette = "catppuccin_frappe"
```

<a id="extra_greeting"></a>

### 👋 Random ASCII greeting

A new ASCII banner each time you open a terminal: [greeting.ps1](../greeting.ps1) / [greeting.sh](../greeting.sh), set up in [Level Up in the guide](../StarShip_Setup.md#level_up).

<a id="extra_tiny_modules"></a>

### 🧩 Small modules worth stealing

Outputs below were rendered by Starship 1.28.1 in the demo project.

| Idea | Add to `starship.toml` | Output |
|---|---|---|
| **Short folder names** | `[directory]`<br>`substitutions = { "Projects" = "dev" }` | `~\dev\my-app` |
| **One-letter parent folders** | `[directory]`<br>`truncation_length = 1`<br>`truncate_to_repo = false`<br>`fish_style_pwd_dir_length = 1` | `~\P\my-app` |
| **Commit hash** | `[git_commit]`<br>`only_detached = false`<br>`commit_hash_length = 7` | `90b95d8` (varies) |
| **Lines changed** | `[git_metrics]`<br>`disabled = false` | `+15 -8` |
| **Environment tag** | `[env_var.APP_ENV]`<br>`variable = "APP_ENV"`<br>`default = "local"`<br>`format = "[env:$env_value]($style) "` | `env:local`, or `env:prod` after `$env:APP_ENV = "prod"` |
| **Clock** | `[time]`<br>`disabled = false`<br>`time_format = "%R"` | `15:13` |

**Make production loud.** Kubernetes context in red when it looks like prod (tested; the context in the demo is `prod-eu`):

```toml
[kubernetes]
disabled = false
symbol = "k8s "
format = '[$symbol$context( \($namespace\))]($style) '
detect_files = ["kustomization.yaml"]
style = "green"

[[kubernetes.contexts]]
context_pattern = "prod.*"
style = "bold red"
context_alias = "PROD!"
```

```text
~\Projects\infra  k8s PROD! (payments)
```

| Part | Meaning |
|---|---|
| `detect_files` | Show the module only in folders containing one of these files |
| `[[kubernetes.contexts]]` | A rule list: the first `context_pattern` (a regular expression) that matches wins |
| `context_alias` | Replace the real name with this text |
| `'...'` (single quotes) | A *literal* string, so `\(` and `\)` need no extra escaping |

<a id="extra_commands"></a>

### 🛠️ Starship's own helper commands

| Command | What it does |
|---|---|
| `starship explain` | Lists every module currently showing, and why |
| `starship timings` | Shows how many milliseconds each module took |
| `starship toggle <module>` | Turns a module on or off (flips its `disabled` setting) |
| `starship config <key> <value>` | Edits `starship.toml` for you |
| `starship preset <name> -o <file>` | Saves an official preset to a file |
| `starship preset --list` | Lists the official presets |

### 🧪 Ideas to try

- A `[custom]` module that prints `git config user.email`, to catch commits from the wrong identity.
- The `battery` module for laptops.
- A colour that changes by day of week or time of day.

[⬆ back to index](#index)

---

<a id="powershell"></a>

## 🪟 9. What works in PowerShell

Not every config trick works in every shell. This table decided how the configs here are built.

| Feature | PowerShell | Evidence |
|---|:---:|---|
| `$fill` (stretch a line to the window width) | ✅ | Tested: a line was exactly 80 characters at width 80 |
| Transient prompt | ✅ | Tested in a real PowerShell 5.1 session |
| `continuation_prompt` (the `...` for unfinished commands) | ✅ | Starship docs |
| `right_format` (text at the right edge) | ❌ | Starship docs list only elvish, fish, zsh, xonsh, cmd, nushell and bash. The Jetpack preset loses its folder and git info on PowerShell |
| vi-mode arrow (`vimcmd_symbol`) | ➖ | Not tested live |

Practical rule: on **Windows PowerShell** use `$fill` for right-aligned content. `right_format` is fine on **Linux zsh/fish**, but those files would not work on your PC.

[⬆ back to index](#index)

---

<a id="styles"></a>

## 🔎 10. Research: nine prompt styles

| # | Style | What it looks like | Examples | PowerShell |
|---|---|---|---|:---:|
| 1 | **Minimal one-liner** | `folder ❯`, git only inside a repo | Pure preset, Basecamp Omarchy (about 25 lines, all cyan) | ✅ |
| 2 | **Mono + one accent** | White and grey, red only for errors, `●` as the arrow | Nothing-OS dotfiles | ✅ |
| 3 | **Powerline / pills** | Coloured blocks with arrows or rounded ends | Pastel Powerline, Gruvbox Rainbow, Tokyo Night, Catppuccin Powerline, Typecraft, Jacob Tomlinson | ✅ |
| 4 | **Two-line frame** | `┌──(user@host)-[dir]` then `└─❯` | Kali-style: Joker, hacker here | ✅ |
| 5 | **Info bar with `$fill`** | `info ──── time` above a clean typing line | Info_Bar here | ✅ |
| 6 | **Right-prompt split** | Only `folder ❯` on the left, everything else on the right | Omer's dotfiles, Jetpack | ❌ (✅ zsh/fish/nushell) |
| 7 | **Icon dashboard** | One line, an icon per module, git counts, cloud/k8s context | Folke, Christian Lempa | ✅ |
| 8 | **Plain / ASCII** | No special font | Plain Text Symbols, Bracketed Segments, Crampack text variants | ✅ |
| 9 | **Palette-switchable** | One `palette = "..."` line changes every colour | Catppuccin (4 flavours), Crampack (mellow, lush, fervor, blaze) | ✅ |

Where each is in this folder: 1 → Catppuccin_Minimal · 2 → Nothing_Dot · 3 → Catppuccin_Powerline, Batman_Gotham · 4 → Joker, hacker · 5 → Info_Bar · 6 → not included (PowerShell) · 7 → Dev_Dashboard · 8 → Plain_ASCII, AI_Friendly · 9 → Catppuccin_Minimal, Catppuccin_Powerline.

[⬆ back to index](#index)

---

<a id="presets"></a>

## 📦 11. Official presets

Save a built-in preset with `starship preset <name> -o <file>`. The examples below show the output without colours; `⎇` stands for the branch icon.

| Preset | What it is (from starship.rs) |
|---|---|
| `bracketed-segments` | Shows each module's segment in `[ ]` instead of words like "via" and "on" |
| `catppuccin-powerline` | Gruvbox Rainbow with the Catppuccin palette |
| `gruvbox-rainbow` | Powerline, inspired by Pastel Powerline and Tokyo Night |
| `jetpack` | "Pseudo minimalist", inspired by geometry and spaceship (**broken on PowerShell**: see below) |
| `nerd-font-symbols` | Nerd Font symbols for every module |
| `no-empty-icons` | Hides a language icon when its toolset is not found |
| `no-nerd-font` | No Nerd Font symbols anywhere |
| `no-runtime-versions` | Hides language runtime versions (handy in containers) |
| `pastel-powerline` | Inspired by M365Princess; also shows path substitution |
| `plain-text-symbols` | Plain text instead of symbols; for terminals without Unicode |
| `pure-preset` | Emulates the Pure prompt |
| `tokyo-night` | Inspired by the Tokyo Night VS Code theme |

```text
bracketed-segments    Dot_Files [⎇ main][✘?][⏱ 3s]
                      ❯

plain-text-symbols    Dot_Files on git main [x?] took 3s
                      >

tokyo-night           ░▒▓ 󰍲  …\Dot_Files  ⎇ main ✘?   14:01
                      ❯

jetpack (PowerShell)  ◄ 3s ◎          <- the folder and git info are gone
```

[⬆ back to index](#index)

---

<a id="devs"></a>

## 👩‍💻 12. Famous developers & collections

These examples come from the linked repositories' configuration files.

| Who | Repo and file | Style |
|---|---|---|
| **Folke** | [folke/dot](https://github.com/folke/dot) `config/starship.toml` | Default layout, Nerd icons on every module, coloured git counts, `git_metrics` on |
| **Christian Lempa** | [ChristianLempa/dotfiles-win](https://github.com/ChristianLempa/dotfiles-win) `.starship/starship.toml` | **Windows**: OS icon, `user on host at path via branch`, no arrow, Kubernetes |
| **Omer Hamerman** | [omerxx/dotfiles](https://github.com/omerxx/dotfiles) | Left: folder + `➜`. Everything else in `right_format`. Catppuccin Mocha |
| **Typecraft** | [typecraft-dev/dotfiles](https://github.com/typecraft-dev/dotfiles) | Catppuccin Mocha powerline pills |
| **Jacob Tomlinson** | [jacobtomlinson/dotfiles](https://github.com/jacobtomlinson/dotfiles) | Dracula powerline, battery icons, hostname aliases |
| **Basecamp (Omarchy)** | [basecamp/omarchy](https://github.com/basecamp/omarchy) | About 25 lines, all cyan, `❯` / `✗` |
| **TJ DeVries** | [tjdevries/config_manager](https://github.com/tjdevries/config_manager) | The whole file is `[gcloud] disabled = true`: defaults are enough |
| **Nothing-OS dots** | [uzayr-iqbal-hamid/nothing-os-dots-hyprland](https://github.com/uzayr-iqbal-hamid/nothing-os-dots-hyprland) | White / grey / one red, `●` and `○` prompts |

**Collections and tools**

| Link | What it is |
|---|---|
| [Maroc02/awesome-starship-prompts](https://github.com/Maroc02/awesome-starship-prompts) | A gallery of prompts, with links to many dotfiles |
| [catppuccin/starship](https://github.com/catppuccin/starship) | The four Catppuccin palettes |
| [TaouMou/starship-presets](https://github.com/TaouMou/starship-presets) | Pastel, Pills and Text presets (notes that some terminals show gaps between powerline pieces) |
| [Noktomezo/CrampackForStarship](https://github.com/Noktomezo/CrampackForStarship) | Four palettes in Nerd, plain, emoji and text variants |
| [jpwhite3/starship-batman-powerline](https://github.com/jpwhite3/starship-batman-powerline) | Batman TAS powerline |
| [martinemde/starship-claude](https://github.com/martinemde/starship-claude) | Starship as a Claude Code status line |
| [felipecm-br/starship-studio](https://felipecm-br.github.io/starship-studio/) | A visual editor that exports `starship.toml` |
| [a3chron/stellar](https://github.com/a3chron/stellar) | A theme manager for Starship |
| [nicklambourne/starship-prompt-builder](https://github.com/nicklambourne/starship-prompt-builder) | A prompt builder |

[⬆ back to index](#index)

---

<a id="my_pick"></a>

## 💚 13. Daily-driver pick

**[Catppuccin_Minimal](#cfg_catppuccin_minimal) + the [transient prompt](#extra_transient).**

- **Easy on the eyes:** soft pastels instead of neon; 6.9:1 or better contrast.
- **Productive:** the typing line is always at the left edge; git, Python and Node only show up when relevant; `4s` appears only for slow commands; the arrow goes red after a failure.
- **Clean scrollback:** old prompts collapse to a single `❯`.
- **Robust:** one icon only, no powerline arrows, so no glyph gaps in any terminal.
- **Keep Joker and Batman for fun**, and `AI_Friendly` for agents ([section 7](#ai_friendly)).

[⬆ back to index](#index)

---

<a id="honest"></a>

## ⚠️ 14. Known issues & test coverage

**Known issues**

| Issue | Detail |
|---|---|
| Catppuccin latte | Only for light terminals; Catppuccin_Minimal is the only config that includes it |
| Info_Bar on narrow windows | If a terminal wraps the line, delete the final `[ ─╮](frame)` |

**Verified**

- Every config renders with 0 warnings in Starship 1.28.1.
- All contrast, size, glyph and speed numbers above came from real renders.
- The powerline arrows (raw ANSI), transient prompt (PowerShell 5.1), installer (apply, reapply, remove), agent switch (PowerShell and Git Bash), Claude Code status line (sample JSON), and quick-start commands.
- Joker and Hacker: ahead, behind and diverged Git states; the softer cyan and revised clock or branch colours in the generated previews.

**Not verified**

- How Windows Terminal itself draws powerline gaps and exact-width `$fill` lines. The SVGs are generated from prompt output, not screenshots.
- The "AI-friendly" benefit: the properties are measured, the benefit is reasoning.
- Whether `AI_AGENT` is set by other tools or versions.
- The Claude Code status line inside a live Claude Code (and it is undocumented upstream).
- OpenCode v2 setup in a running OpenCode session.
- Linux and macOS rendering of the new configs: only the bash commands were run (in Git Bash).
- PowerShell 7 (not installed here).

[⬆ back to index](#index)

---

<a id="credits"></a>

## 🙏 15. Credits

All configs here are **original files written for this repo**. They are inspired by, not copied from:

| What | Source |
|---|---|
| Pure-style two-line layout | [sindresorhus/pure](https://github.com/sindresorhus/pure) and Starship's `pure-preset` |
| Catppuccin palettes | [catppuccin/starship](https://github.com/catppuccin/starship) (MIT) |
| Batman TAS palette | [jpwhite3/starship-batman-powerline](https://github.com/jpwhite3/starship-batman-powerline) (MIT) |
| Nothing OS palette idea | [uzayr-iqbal-hamid/nothing-os-dots-hyprland](https://github.com/uzayr-iqbal-hamid/nothing-os-dots-hyprland) |
| Tokyo Night palette | [folke/tokyonight.nvim](https://github.com/folke/tokyonight.nvim) (MIT) |
| Nord palette | [nordtheme.com](https://www.nordtheme.com) |
| Joker palette | The AUTT web UI theme (this project's owner) |
| Powerline pill idea | Starship's `catppuccin-powerline` preset and [typecraft-dev/dotfiles](https://github.com/typecraft-dev/dotfiles) |
| Everything else | [Starship docs](https://starship.rs/config/) and presets |

[⬆ back to index](#index)
