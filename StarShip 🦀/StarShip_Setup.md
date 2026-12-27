# 🚀 Starship Setup Guide (Windows & Linux)

<a id="what_is_starship"></a>

## 🤔 What Is Starship? (The Simple Version)

Think of your terminal as a **car**. Every time it's ready for a command, it shows a little line called the **prompt**:

```text
PS C:\Users\you\Projects\my-app>
```

That prompt is the car's **dashboard**. The default one is like an old dashboard with just a speedometer. It only tells you *where* you are.

**Starship swaps in a smart dashboard.** Before you type anything, it glances around and tells you what matters *right now*:

- 📁 **Which folder** you're in (shortened, so it doesn't fill the screen)
- 🌿 **Which Git branch** you're on, and whether you have unsaved changes
- 🐍 **Which Python/Node/Rust version** the project uses, but only when the folder is that kind of project
- ⏱️ **How long** the last slow command took
- ✅ / ❌ **Whether the last command worked** (green or red arrow)

**How does it do that?** Before drawing the prompt, your shell asks a tiny program, `starship`, "What should the prompt look like here?" Starship checks the folder (Is there a `.git`? A `requirements.txt`?), reads your style rules from `starship.toml`, and answers in a few milliseconds.

**Three things make it nice:**

| Idea | In plain words |
|---|---|
| ⚡ **Fast** | Written in Rust, so you never wait for your prompt |
| 🌍 **Works everywhere** | Same prompt and same config file on Windows, Linux and macOS, in PowerShell, bash, zsh, fish… |
| 🔌 **Easy to undo** | It never changes your shell. It's **one line** in a config file: delete the line and everything is back to normal |

> [!NOTE]
> **What you'll end up with:** a fast, colourful prompt that shows your folder, Git branch, Git changes, Python/Node/Rust versions and how long slow commands took.
>
> - 🦀 **Starship**: a small program that draws your prompt (no Rust install needed)
> - 🔤 **Nerd Font**: a font with extra icons so the symbols display properly
> - 📜 **Shell config**: one line that switches Starship on (`$PROFILE` on Windows, `~/.bashrc` on Linux)
> - 🎨 **`starship.toml`**: the file that controls how the prompt looks

```text
Before:   PS C:\Users\you\Projects\my-app>

After:    …\Projects\my-app 🌿 main ? 🐍 v3.12.0
          ❯
```

## 📑 Index

0. [What Is Starship? (The Simple Version)](#what_is_starship)
1. [How It Works](#how_it_works)
2. [🪟 Windows Setup](#windows_setup)
   1. [Step 1 - Install Starship](#win_step_1_install_starship)
   2. [Step 2 - Install a Nerd Font](#win_step_2_install_a_nerd_font)
   3. [Step 3 - Back Up Your PowerShell Profile](#win_step_3_back_up_your_profile)
   4. [Step 4 - Turn Starship On](#win_step_4_turn_starship_on)
   5. [Step 5 - Create starship.toml](#win_step_5_create_starship_toml)
   6. [Step 6 - Check It Works](#win_step_6_check_it_works)
   7. [Using Starship in the VS Code Terminal](#win_vs_code_terminal)
3. [🐧 Linux Setup](#linux_setup)
   1. [Step 1 - Install Starship](#linux_step_1_install_starship)
   2. [Step 2 - Install a Nerd Font](#linux_step_2_install_a_nerd_font)
   3. [Step 3 - Back Up Your Shell Config](#linux_step_3_back_up_your_shell_config)
   4. [Step 4 - Turn Starship On](#linux_step_4_turn_starship_on)
   5. [Step 5 - Create starship.toml](#linux_step_5_create_starship_toml)
   6. [Step 6 - Check It Works](#linux_step_6_check_it_works)
4. [🎨 The Theme (starship.toml)](#the_theme)
   1. [What Each Module Shows](#what_each_module_shows)
5. [🟢 Level Up: Hacker Theme & Random Greeting](#level_up)
   1. [Install on Windows](#level_up_windows)
   2. [Install on Linux](#level_up_linux)
   3. [🃏 Prefer Purple? The Joker Theme](#level_up_joker)
   4. [Make It Your Own](#level_up_customise)
   5. [Undo the Hacker Look](#level_up_revert)
6. [🧹 Remove Starship & Revert - Windows](#revert_windows)
   1. [Option A - Turn Starship Off (Keep Installed)](#revert_windows_option_a)
   2. [Option B - Full Uninstall](#revert_windows_option_b)
7. [🧹 Remove Starship & Revert - Linux](#revert_linux)
   1. [Option A - Turn Starship Off (Keep Installed)](#revert_linux_option_a)
   2. [Option B - Full Uninstall](#revert_linux_option_b)
8. [✅ Revert Checklist](#revert_checklist)
9. [🛠️ Troubleshooting](#troubleshooting)
10. [📖 Command Explainer](#command_explainer)
11. [🔗 Reference Links](#reference_links)

---

<a id="how_it_works"></a>

## How It Works

```mermaid
flowchart LR
    T["🖥️ Terminal<br/>(uses a Nerd Font)"] --> S["🐚 Shell starts<br/>PowerShell / bash / zsh"]
    S --> C["📜 Shell config runs<br/>the 'starship init' line"]
    C --> X["🦀 starship draws<br/>the prompt"]
    TOML["🎨 ~/.config/starship.toml<br/>(how it should look)"] --> X
    X --> P["❯ Your new prompt"]
```

There are **two config files**. Keep them apart in your head:

```text
┌───────────────────────────────┐          ┌───────────────────────────────┐
│ 1. Shell config               │          │ 2. starship.toml              │
│    Windows: $PROFILE          │          │    ~/.config/starship.toml    │
│    Linux:   ~/.bashrc         │ ───────► │                               │
│ "Hey shell, load Starship!"   │          │ "Hey Starship, look like      │
│                               │          │  this!"                       │
└───────────────────────────────┘          └───────────────────────────────┘
          the ON switch                              the paint job
```

| | 1️⃣ Shell config | 2️⃣ `starship.toml` |
|---|---|---|
| **Windows** | `$PROFILE` (PowerShell script) | `$HOME\.config\starship.toml` |
| **Linux** | `~/.bashrc`, `~/.zshrc` or `~/.config/fish/config.fish` | `~/.config/starship.toml` |
| **Change it when** | Turning Starship on/off | Changing colours, icons, modules |

---

<a id="windows_setup"></a>

## 🪟 Windows Setup

> [!TIP]
> Do every step in **Windows Terminal** with **PowerShell**. No WSL, Linux or Rust needed.

| Step | What you do | File touched |
|---|---|---|
| 1 | Install Starship | none |
| 2 | Install a Nerd Font & select it | Windows Terminal settings |
| 3 | Back up your profile | `$PROFILE` (copied) |
| 4 | Add the Starship line | `$PROFILE` |
| 5 | Add the theme | `$HOME\.config\starship.toml` |
| 6 | Check it works | none |

<a id="win_step_1_install_starship"></a>

### Step 1 - Install Starship

```powershell
winget install --id Starship.Starship -e
```

| Part | Meaning |
|---|---|
| `winget` | **Windows Package Manager**, the built-in "app store for the terminal" |
| `install` | The action: download and install a program |
| `--id Starship.Starship` | Pick the package by its unique **ID** (`Publisher.App`), not by a name that could match several apps |
| `-e` (`--exact`) | Match the ID **exactly** (case-sensitive), no fuzzy guessing, so you can't get a look-alike package |

**Close and reopen** the terminal so it finds the new program, then check:

```powershell
starship --version
```

- `--version` = "print your version number and exit". If it works, Windows can find `starship.exe`.

✅ You should see something like `starship 1.28.1`.

<a id="win_step_2_install_a_nerd_font"></a>

### Step 2 - Install a Nerd Font

Without a Nerd Font, icons show up as empty boxes `□`.

**Option 1: with winget (quickest)**

```powershell
winget install --id DEVCOM.JetBrainsMonoNerdFont -e
```

- Same flags as [Step 1](#win_step_1_install_starship): `--id` = the package's unique ID (publisher `DEVCOM`, app `JetBrainsMonoNerdFont`), `-e` = exact match only.

**Option 2: by hand** (any Nerd Font, for example FiraCode or CaskaydiaCove)

1. Download a font from [nerdfonts.com/font-downloads](https://www.nerdfonts.com/font-downloads).
2. Extract the ZIP.
3. Select all `.ttf` files → right-click → **Install**.

**Then tell Windows Terminal to use it:**

> [!IMPORTANT]
> This is the **Windows Terminal app's own settings**, not Windows Settings (`Win + I`).

1. Press `Win`, type **Terminal**, and open **Terminal**.
2. Click the small **⌄** arrow next to the tab's **+**, then **Settings** (or press `Ctrl + ,` inside the Terminal).
3. In the left sidebar, under **Profiles**, click **Windows PowerShell** (and/or **PowerShell**). Or click **Defaults** to change **every** profile at once.
4. Scroll to **Additional settings** → click **Appearance**.
5. **Font face** → choose **`JetBrainsMono Nerd Font Mono`** (or the font you installed).
6. Click **Save** (bottom right).

> [!NOTE]
> **The original font is `Cascadia Mono`.** That's Windows Terminal's default; pick it again to undo this step.

**Which JetBrains font should I pick?** The dropdown shows a few versions of the same font:

| Name | What's different | For the terminal? |
|---|---|---|
| **JetBrainsMono Nerd Font Mono** | Every icon is exactly **one character wide** | ✅ **Best pick**: the prompt never overlaps or shifts |
| JetBrainsMono Nerd Font | Icons can be up to **two characters wide** (bigger) | 🆗 Works, but icons may touch the next letter |
| JetBrainsMono Nerd Font Propo | **Proportional**: letters have different widths | ❌ Not for terminals (columns won't line up) |
| JetBrainsMono**NL** Nerd Font … | **NL = No Ligatures**: `->`, `!=`, `>=` stay as separate characters instead of joining into one symbol | 🆗 Pick the **NL Mono** one if you dislike joined symbols |

> [!TIP]
> **No "Terminal" app?** In the old blue PowerShell window, right-click the **title bar** → **Properties** → **Font** tab → pick the Nerd Font → **OK**.

<a id="win_step_3_back_up_your_profile"></a>

### Step 3 - Back Up Your PowerShell Profile

Your **profile** (`$PROFILE`) is a script PowerShell runs every time it starts. Back it up so you can [revert](#revert_windows) exactly.

> [!NOTE]
> **`$PROFILE` shows a path, but the file isn't there? That's normal.**
> `$PROFILE` only tells you *where PowerShell would look* for a profile. On a fresh PC, neither the file nor its folder (`Documents\WindowsPowerShell`) exists until you create one. [Step 4](#win_step_4_turn_starship_on) creates both. With no profile there's nothing to back up, so you can skip to Step 4.

**Option 1: one command (recommended).** It checks for you and tells you what happened:

```powershell
if (Test-Path $PROFILE) { Copy-Item $PROFILE "$PROFILE.before-starship.bak"; "Backup created" } else { "No profile yet - nothing to back up" }
```

| Part | Meaning |
|---|---|
| `$PROFILE` | A built-in variable holding the **path** of your profile file |
| `Test-Path $PROFILE` | Returns `True` if that file exists, `False` if not |
| `if (...) { A } else { B }` | Do A when the check is `True`, otherwise do B |
| `Copy-Item <from> <to>` | Copy a file |
| `"$PROFILE.before-starship.bak"` | The copy's name: same path + `.before-starship.bak`. Double quotes let PowerShell fill in `$PROFILE` |
| `"Backup created"` | A plain text line on its own just gets printed, so you see what happened |

**Option 2: by hand in File Explorer** (only if the profile file exists):

1. Open the profile folder from PowerShell:

   ```powershell
   if (Test-Path (Split-Path $PROFILE)) { explorer (Split-Path $PROFILE) } else { "Folder doesn't exist - nothing to back up" }
   ```

   - `Split-Path $PROFILE` = the path **without** the file name, so just the folder. `explorer <folder>` opens it in File Explorer.
2. Turn on **View → Show → File name extensions**, so you can see and rename the real ending `.ps1`.
3. Click `Microsoft.PowerShell_profile.ps1` → `Ctrl + C` → `Ctrl + V`. Windows creates `Microsoft.PowerShell_profile - Copy.ps1`.
4. Rename the copy (`F2`) to `Microsoft.PowerShell_profile.ps1.before-starship.bak` and confirm the extension warning with **Yes**.

> [!TIP]
> Use exactly that name: the [revert commands](#revert_windows_option_a) look for `...profile.ps1.before-starship.bak`.

> [!IMPORTANT]
> **Remember which message you saw.** It tells you which revert option to use later.

<a id="win_step_4_turn_starship_on"></a>

### Step 4 - Turn Starship On

**1. Try it in this window only (optional):**

```powershell
Invoke-Expression (&starship init powershell)
```

The prompt changes right away. Close the window and it's gone again.

- `&starship init powershell` runs Starship and asks it to **print** its PowerShell setup code. `Invoke-Expression` then **runs** that code. Full breakdown in the [Command Explainer](#command_explainer).

**2. Make it permanent.** Create the profile file if it doesn't exist:

```powershell
if (!(Test-Path $PROFILE)) { New-Item -ItemType File -Path $PROFILE -Force }
```

| Part | Meaning |
|---|---|
| `!( ... )` | **NOT**: flips `True` ↔ `False`, so this reads "if the profile does **not** exist" |
| `New-Item` | Create something new |
| `-ItemType File` | What to create: a **file** (not a folder) |
| `-Path $PROFILE` | Where to create it |
| `-Force` | Also create any **missing parent folders** (like `Documents\WindowsPowerShell`). Safe here because the `if` only runs when the file doesn't exist yet |

**3. Open it:**

```powershell
notepad $PROFILE
```

- Opens the file at the path stored in `$PROFILE` in Notepad.

**4. Add this line at the end, then save and close:**

```powershell
Invoke-Expression (&starship init powershell)
```

**5. Check the script permission** (Windows PowerShell blocks profiles by default on some PCs):

```powershell
Get-ExecutionPolicy
```

If it says `Restricted`, allow local scripts for your user only:

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
```

| Part | Meaning |
|---|---|
| `Get-ExecutionPolicy` | Shows the current rule for running PowerShell scripts (your profile **is** a script) |
| `Set-ExecutionPolicy` | Changes that rule |
| `-Scope CurrentUser` | Change it **only for your Windows user**. No admin rights needed, other users unaffected |
| `-ExecutionPolicy RemoteSigned` | Scripts **on your PC** (like your profile) may run. Scripts **downloaded from the internet** must be signed by their author |

**6. Close and reopen the terminal.** ✅ Starship now loads automatically.

> [!WARNING]
> **Using Oh My Posh?** Remove its `oh-my-posh init ...` line from `$PROFILE`. Two prompt tools fight over the same prompt and only the last one wins.

> [!NOTE]
> **PowerShell 7 and Windows PowerShell 5.1 have separate profiles.** Run Steps 3 and 4 **in each shell you use**. Type `$PROFILE` to see the file path of the current shell.
>
> | Shell | Start it with | Profile folder |
> |---|---|---|
> | Windows PowerShell 5.1 | `powershell` | `Documents\WindowsPowerShell\` |
> | PowerShell 7 | `pwsh` | `Documents\PowerShell\` |

<a id="win_step_5_create_starship_toml"></a>

### Step 5 - Create starship.toml

**1. Create the config folder** (safe to re-run, existing files are kept):

```powershell
New-Item -ItemType Directory -Force "$HOME\.config"
```

| Part | Meaning |
|---|---|
| `-ItemType Directory` | Create a **folder** |
| `-Force` | If the folder already exists, just use it (no error, contents kept) |
| `"$HOME\.config"` | Where: the `.config` folder inside your user folder (`$HOME` = `C:\Users\<you>`). This is written without `-Path` because the first value is treated as the path |

**2. Create the file, only if it doesn't exist yet:**

```powershell
if (!(Test-Path "$HOME\.config\starship.toml")) { New-Item -ItemType File -Path "$HOME\.config\starship.toml" }
```

- Same pattern as the profile: "if the file does **not** exist, create an empty **file** at this path". There's no `-Force` here on purpose (see the caution below).

> [!CAUTION]
> Never run `New-Item -ItemType File -Force` on an existing `starship.toml`. On a **file**, `-Force` replaces it with an **empty** file and your theme is gone. That's why the command above checks with `Test-Path` first.

**3. Open it:**

```powershell
notepad "$HOME\.config\starship.toml"
```

**4. Paste [the theme](#the_theme) and save.** No restart needed: Starship re-reads the file every time it draws the prompt.

<a id="win_step_6_check_it_works"></a>

### Step 6 - Check It Works

Go into any Git repo and press Enter:

```powershell
cd C:\path\to\any\git\repo
```

```text
…\any\git\repo 🌿 main ?
❯
```

| Command | What it tells you |
|---|---|
| `starship explain` | What each part of the prompt means |
| `starship timings` | How long each part took (use when the prompt feels slow) |
| `starship print-config` | The final config Starship is using (your file + defaults) |

<a id="win_vs_code_terminal"></a>

### Using Starship in the VS Code Terminal

VS Code's built-in terminal runs the same PowerShell and profile, so Starship works there too. Two VS Code-specific things to know:

**1. Restart VS Code fully after installing Starship.** VS Code passes its own copy of `PATH` to every terminal it opens. If VS Code was open during the install, use **File → Exit** (all windows) and start it again.

**2. VS Code uses its own font, not the Windows Terminal font.**

**How to check which font VS Code uses:**

1. Press `Ctrl + ,` to open **Settings**.
2. Search for **`terminal font family`**, then look at **Terminal › Integrated: Font Family**.
   - **Empty** = the terminal uses the editor font.
3. Search for **`editor font family`**, then look at **Editor: Font Family**.
   - The Windows default is `Consolas, 'Courier New', monospace`. Those aren't Nerd Fonts, so icons show as boxes `□`.

> [!TIP]
> Font lists like `'A', 'B', monospace` are **fallbacks**: VS Code uses the first font that's installed.

**How to set the terminal font:**

1. Press `Ctrl + Shift + P` → **Preferences: Open User Settings (JSON)**.
2. Add this line inside the outer `{ }` (keep a comma between settings):

```jsonc
"terminal.integrated.fontFamily": "'JetBrainsMono Nerd Font Mono', 'JetBrainsMono NFM', monospace",
```

3. Save. Open a new terminal to see the change.

| Part | Meaning |
|---|---|
| `terminal.integrated.fontFamily` | The font for the terminal panel only (the editor keeps its own font) |
| `'JetBrainsMono Nerd Font Mono'` | The full font name. **Mono** = every icon is one character wide, so the prompt stays aligned |
| `'JetBrainsMono NFM'` | The same font's short Windows name, used if the full name isn't found |
| `monospace` | Last fallback: any fixed-width font |

> [!NOTE]
> **Not sure of your font's exact name?** Open **Windows Settings → Personalization → Fonts**, search `Nerd`, and click the font to see its family name.

---

<a id="linux_setup"></a>

## 🐧 Linux Setup

> [!TIP]
> Commands below use **bash** (the default on Ubuntu, Debian, Fedora, Mint). Using **zsh** or **fish**? Each step also lists their commands.

<a id="linux_step_1_install_starship"></a>

### Step 1 - Install Starship

**Option 1: official install script (any distro)**

```sh
curl -sS https://starship.rs/install.sh | sh
```

| Part | Meaning |
|---|---|
| `curl` | Downloads a file from a web address |
| `-s` (`--silent`) | Hide the progress bar |
| `-S` (`--show-error`) | …but still show an error message if the download fails |
| `https://starship.rs/install.sh` | The official install script |
| `\| sh` | **Pipe**: hand the downloaded script straight to `sh` (the shell) to run it |

- It asks for confirmation, then your `sudo` password (it installs to `/usr/local/bin`).
- No `sudo` rights? Install into your home folder instead:

```sh
mkdir -p ~/.local/bin
```

- `mkdir` = make directory. `-p` (`--parents`) = also create missing parent folders, and don't complain if it already exists. `~` = your home folder.

```sh
curl -sS https://starship.rs/install.sh | sh -s -- -b ~/.local/bin
```

| Part | Meaning |
|---|---|
| `sh -s` | Read the script from the pipe (`-s` = "from standard input") **and** accept extra arguments |
| `--` | "Everything after this goes to the **script**, not to `sh`" |
| `-b ~/.local/bin` (`--bin-dir`) | The script's option: install into this folder (yours, so no `sudo` needed) |

**Option 2: your package manager**

| Distro | Command |
|---|---|
| Ubuntu 25.04+ / Debian 13+ | `sudo apt install starship` |
| Arch / Manjaro | `sudo pacman -S starship` |
| Fedora 40+ | `sudo dnf copr enable atim/starship` then `sudo dnf install starship` |
| openSUSE | `sudo zypper in starship` |
| Homebrew on Linux | `brew install starship` |

- `sudo` = run as administrator (asks for your password). `install` / `-S` (pacman's "sync", meaning install) / `in` (zypper's short form of `install`) all mean "install this package". `copr enable` adds the community repo that provides Starship on Fedora.

**Check it:**

```sh
starship --version
```

> [!NOTE]
> `command not found` after using `-b ~/.local/bin`? Add that folder to your `PATH`, then open a new terminal:
>
> ```sh
> echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
> ```
>
> - `echo '...'` prints the text. `>>` **appends** it to the end of `~/.bashrc` (a single `>` would **overwrite** the whole file, so be careful).
> - The added line puts `~/.local/bin` in front of the folders your shell searches for programs.

<a id="linux_step_2_install_a_nerd_font"></a>

### Step 2 - Install a Nerd Font

**1. Download & install JetBrainsMono Nerd Font for your user:**

```sh
mkdir -p ~/.local/share/fonts/JetBrainsMonoNerd
```

```sh
curl -fsSL https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz | tar -xJ -C ~/.local/share/fonts/JetBrainsMonoNerd
```

| Part | Meaning |
|---|---|
| `curl -f` (`--fail`) | If the server returns an error page, stop instead of passing garbage on |
| `-s` / `-S` | Silent, but still show errors (same as above) |
| `-L` (`--location`) | **Follow redirects**: GitHub's "latest" link forwards to the real file |
| `\| tar` | Pipe the download straight into `tar` (no ZIP file left behind) |
| `-x` | e**X**tract the archive |
| `-J` | It's compressed with **xz** (`.tar.xz`) |
| `-C <folder>` | Extract into this folder |

**2. Refresh the font cache and check it's there:**

```sh
fc-cache -f
```

```sh
fc-list | grep -i "JetBrainsMono Nerd"
```

| Part | Meaning |
|---|---|
| `fc-cache -f` | Rebuild the font list so apps see the new font. `-f` (`--force`) = rebuild even if it looks up to date |
| `fc-list` | List all installed fonts |
| `\| grep -i "..."` | Keep only lines containing that text. `-i` = ignore upper/lower case |

✅ You should see a list of font files.

**3. Select the font in your terminal**, for example in **GNOME Terminal**: ☰ → **Preferences** → your profile → **Text** → tick **Custom font** → `JetBrainsMono Nerd Font`.

> [!NOTE]
> `tar` complains about `xz`? Install it first: `sudo apt install xz-utils` (Debian/Ubuntu).

<a id="linux_step_3_back_up_your_shell_config"></a>

### Step 3 - Back Up Your Shell Config

```sh
[ -f ~/.bashrc ] && cp ~/.bashrc ~/.bashrc.before-starship.bak && echo "Backup created"
```

| Part | Meaning |
|---|---|
| `[ -f ~/.bashrc ]` | Test: "does this **f**ile exist?" |
| `&&` | "…and **only if** that worked, then do the next thing" |
| `cp <from> <to>` | Copy a file |
| `echo "Backup created"` | Print a confirmation. No message = there was no file to back up |

| Shell | Config file | Backup command |
|---|---|---|
| bash | `~/.bashrc` | `cp ~/.bashrc ~/.bashrc.before-starship.bak` |
| zsh | `~/.zshrc` | `cp ~/.zshrc ~/.zshrc.before-starship.bak` |
| fish | `~/.config/fish/config.fish` | `cp ~/.config/fish/config.fish ~/.config/fish/config.fish.before-starship.bak` |

> [!TIP]
> Not sure which shell you use? Run `echo $SHELL`.

<a id="linux_step_4_turn_starship_on"></a>

### Step 4 - Turn Starship On

Add the Starship line to the **end** of your shell config. These commands only add it if it isn't there yet, so running them twice is safe.

**bash**

```sh
grep -qsxF 'eval "$(starship init bash)"' ~/.bashrc || echo 'eval "$(starship init bash)"' >> ~/.bashrc
```

| Part | Meaning |
|---|---|
| `grep '<text>' <file>` | Search the file for that text |
| `-q` (`--quiet`) | Don't print matches, just report found / not found |
| `-s` (`--no-messages`) | Stay silent if the file doesn't exist yet |
| `-x` (`--line-regexp`) | The **whole line** must match, not just part of it |
| `-F` (`--fixed-strings`) | Treat `$`, `(`, `"` as normal characters, not search patterns |
| `\|\|` | "…**only if** that failed (line not found), then do the next thing" |
| `echo '...' >> ~/.bashrc` | **Append** the line to the end of the file |
| `'...'` (single quotes) | Keep the text exactly as written, so `$(...)` is saved, not run now |
| `eval "$(starship init bash)"` | The line itself: when bash starts, run Starship's setup code ([explained here](#command_explainer)) |

**zsh**

```sh
grep -qsxF 'eval "$(starship init zsh)"' ~/.zshrc || echo 'eval "$(starship init zsh)"' >> ~/.zshrc
```

**fish**

```sh
mkdir -p ~/.config/fish && grep -qsxF 'starship init fish | source' ~/.config/fish/config.fish || echo 'starship init fish | source' >> ~/.config/fish/config.fish
```

- zsh and fish use the same flags as bash. fish first makes sure its config folder exists (`mkdir -p`), and its line uses `| source` (fish's way of running Starship's setup code) instead of `eval`.

**Open a new terminal.** ✅ Starship now loads automatically.

> [!WARNING]
> Using **Oh My Zsh** themes or **Oh My Posh**? Set `ZSH_THEME=""` in `~/.zshrc`, or remove the Oh My Posh line, so they don't fight with Starship.

<a id="linux_step_5_create_starship_toml"></a>

### Step 5 - Create starship.toml

```sh
mkdir -p ~/.config && touch ~/.config/starship.toml
```

- `mkdir -p` creates `~/.config` if needed (no error if it exists). `&&` runs the next part only if that worked.
- `touch` creates the file if it's missing and **never** empties an existing one.

```sh
nano ~/.config/starship.toml
```

- `nano` is a simple text editor that runs inside the terminal.

Paste [the theme](#the_theme), then save with `Ctrl + O` → `Enter` and exit with `Ctrl + X`.

<a id="linux_step_6_check_it_works"></a>

### Step 6 - Check It Works

```sh
cd ~/path/to/any/git/repo
```

```text
~/path/to/any/git/repo 🌿 main ?
❯
```

The same helpers work on Linux: `starship explain`, `starship timings`, `starship print-config`.

---

<a id="the_theme"></a>

## 🎨 The Theme (starship.toml)

The same file works on **Windows and Linux**. Paste it into `starship.toml`:

```toml
# ==========================================
# HARI'S STARSHIP CONFIGURATION
# ==========================================

# Add a blank line before the prompt
add_newline = true

# Prompt layout (order of the pieces)
format = """
$directory\
$git_branch\
$git_status\
$python\
$nodejs\
$rust\
$cmd_duration\
$line_break\
$character"""

# ------------------------------------------
# Directory
# ------------------------------------------
[directory]
style = "bold cyan"
truncation_length = 3
truncation_symbol = "…/"

# ------------------------------------------
# Git Branch
# ------------------------------------------
[git_branch]
symbol = "🌿 "
style = "bold purple"
format = "[$symbol$branch]($style) "

# ------------------------------------------
# Git Status
# ------------------------------------------
[git_status]
style = "bold yellow"
format = '([$all_status$ahead_behind]($style) )'

# ------------------------------------------
# Python
# ------------------------------------------
[python]
symbol = "🐍 "
style = "bold green"
format = '[$symbol$version( \($virtualenv\))]($style) '

# ------------------------------------------
# Node.js
# ------------------------------------------
[nodejs]
symbol = "⬢ "
style = "bold green"
format = '[$symbol$version]($style) '

# ------------------------------------------
# Rust
# ------------------------------------------
[rust]
symbol = "🦀 "
style = "bold red"
format = '[$symbol$version]($style) '

# ------------------------------------------
# Command Duration
# ------------------------------------------
[cmd_duration]
min_time = 2000
format = "⏱ [$duration]($style) "

# ------------------------------------------
# Prompt Character
# ------------------------------------------
[character]
success_symbol = "[❯](bold green)"
error_symbol = "[❯](bold red)"
```

**How to read it:**

| Syntax | Meaning |
|---|---|
| `format = """ ... """` | Order of the pieces. `$name` = a module. A `\` at the end of a line = "no line break here" |
| `[section]` | Settings for one module, for example `[directory]` |
| `[text](style)` | Show `text` in that colour/style, for example `[❯](bold green)` |
| `( ... )` | Optional group: hidden when the values inside are empty |

<a id="what_each_module_shows"></a>

### What Each Module Shows

| Module | Shows | Appears when… |
|---|---|---|
| `$directory` | Current folder | Always |
| `$git_branch` | Git branch | Inside a Git repo |
| `$git_status` | Git changes (`?` untracked, `!` modified, `+` staged, `⇡` ahead) | The repo has changes |
| `$python` | Python version (+ virtualenv) | Folder has `.py`, `requirements.txt`, `pyproject.toml`… |
| `$nodejs` | Node.js version | Folder has `package.json` / JS files |
| `$rust` | Rust version | Folder has `Cargo.toml` / `.rs` files |
| `$cmd_duration` | How long the last command took | Command ran longer than 2 s (`min_time = 2000` ms) |
| `$character` | Prompt symbol | Always: green `❯` = last command OK, red `❯` = it failed |

---

<a id="level_up"></a>

## 🟢 Level Up: Hacker Theme & Random Greeting

Two optional extras, both stored in this folder:

| File | What it does |
|---|---|
| [`starship_hacker.toml`](./starship_hacker.toml) | Matrix-green, Kali-Linux-style two-line prompt |
| [`Joker_StarShip.toml`](./Joker_StarShip.toml) | Same layout in Joker colours: neon green + neon purple + cyan |
| [`greeting.ps1`](./greeting.ps1) | Windows: random ASCII banner + quote in every new terminal |
| [`greeting.sh`](./greeting.sh) | Linux (bash/zsh): the same greeting |

**What a new terminal looks like:**

```text
 _  _   _   ___ _  __  _____ _  _ ___   ___ _      _   _  _ ___ _____
| || | /_\ / __| |/ / |_   _| || | __| | _ \ |    /_\ | \| | __|_   _|
| __ |/ _ \ (__| ' <    | | | __ | _|  |  _/ |__ / _ \| .` | _|  | |
|_||_/_/ \_\___|_|\_\   |_| |_||_|___| |_| |____/_/ \_\_|\_|___| |_|
  [+] gojo@MY-PC   [+] Mon 28 Dec 2026  01:44
  > Wake up, Neo...

┌──(gojo@MY-PC)-[~\Projects\my-app] main [?] v3.12.0 took 3s [01:44:09]
└─❯
```

*(In a real terminal the branch and Python version also get Nerd Font icons, and everything is coloured.)*

- **Every new terminal** picks a random banner (5), colour (4) and quote (8).
- The prompt shows **user@pc**, folder, Git branch/status, language versions, slow-command time and the clock.
- The arrow turns into a red `✗` when the last command failed.

<a id="level_up_windows"></a>

### Install on Windows

Open PowerShell **inside your `Dot_Files` repo folder**, then:

**1. Back up your current theme:**

```powershell
Copy-Item "$HOME\.config\starship.toml" "$HOME\.config\starship.toml.before-hacker.bak"
```

**2. Copy the hacker theme and the greeting into place:**

```powershell
Copy-Item ".\StarShip*\starship_hacker.toml" "$HOME\.config\starship.toml"
```

```powershell
Copy-Item ".\StarShip*\greeting.ps1" "$HOME\.config\greeting.ps1"
```

- `StarShip*` = a **wildcard**: "the folder whose name starts with `StarShip`", so you don't have to type the 🦀.

**3. Load the greeting from your profile.** Paste this into the **PowerShell terminal** (not into the profile file) and press Enter. It adds the line to your profile for you, only once:

```powershell
if (!(Select-String -Path $PROFILE -SimpleMatch 'greeting.ps1' -Quiet)) { Add-Content $PROFILE 'if (Test-Path "$HOME\.config\greeting.ps1") { . "$HOME\.config\greeting.ps1" }' }
```

| Part | Meaning |
|---|---|
| `Select-String -Path $PROFILE` | Search inside the profile file |
| `-SimpleMatch 'greeting.ps1'` | Look for this exact text (no pattern rules) |
| `-Quiet` | Just answer `True` / `False` instead of printing the matching lines |
| `Add-Content $PROFILE '...'` | Add the line to the **end** of the profile |
| `'...'` (single quotes) | Save the text exactly as written. `$HOME` is filled in later, when the profile runs |
| `if (Test-Path ...) { . "..." }` | The saved line: "if the greeting file exists, run it". So no error if you delete it later |
| `. "<file>"` | **Dot-sourcing**: run a script inside the current session |

Check it with `Get-Content $PROFILE`. You should see your Starship line plus:

```powershell
if (Test-Path "$HOME\.config\greeting.ps1") { . "$HOME\.config\greeting.ps1" }
```

> [!TIP]
> **Prefer doing it by hand?** Run `notepad $PROFILE`, paste **only** the line above at the end, and save.

**4. Open a new terminal.** 🟢

<a id="level_up_linux"></a>

### Install on Linux

In a terminal **inside your `Dot_Files` repo folder**:

```sh
cp ~/.config/starship.toml ~/.config/starship.toml.before-hacker.bak
```

```sh
cp StarShip*/starship_hacker.toml ~/.config/starship.toml && cp StarShip*/greeting.sh ~/.config/greeting.sh
```

Load the greeting from your shell config by **running this in the terminal** (bash shown, use `~/.zshrc` for zsh):

```sh
grep -qsF 'greeting.sh' ~/.bashrc || echo '[ -f ~/.config/greeting.sh ] && . ~/.config/greeting.sh' >> ~/.bashrc
```

- Same "add once" pattern as [Linux Step 4](#linux_step_4_turn_starship_on). The saved line means "if the greeting file exists (`-f`), run it (`.`)".

Open a new terminal. 🟢

<a id="level_up_joker"></a>

### 🃏 Prefer Purple? The Joker Theme

[`Joker_StarShip.toml`](./Joker_StarShip.toml) has the same layout with a different palette: neon green frame, neon purple host and Git branch, and neon cyan `@` and folder names.

Pick **one** way:

- **Copy the file** (from the repo folder, after the backup in step 1):

  ```powershell
  Copy-Item ".\StarShip*\Joker_StarShip.toml" "$HOME\.config\starship.toml"
  ```

  Linux: `cp StarShip*/Joker_StarShip.toml ~/.config/starship.toml`

- **Or copy & paste:** open `Joker_StarShip.toml`, select everything (`Ctrl + A`, `Ctrl + C`), open your config (`notepad $HOME\.config\starship.toml`), replace all its text with it (`Ctrl + A`, `Ctrl + V`) and save.

Open a new terminal. The greeting works with either theme. To undo, use [Undo the Hacker Look](#level_up_revert) (same backup).

<a id="level_up_customise"></a>

### Make It Your Own

| Want to… | Edit |
|---|---|
| Change colours | The `[palettes.matrix]` (hacker) or `[palettes.joker]` block in `starship.toml` (any `#RRGGBB` hex colour) |
| Hide the clock | `[time]` → `disabled = true` |
| Hide `user@pc` | Remove `$username` and `$hostname` from the `format` line |
| Add your own banner | Add a block to `$banners` in `greeting.ps1`. In `greeting.sh`, add a `case` entry **and** raise the number in `$((RANDOM % 5))` |
| Make a banner from text | Use an online "text to ASCII art" generator (for example with the *Small* font) |
| Add quotes | Add lines to `$quotes` in `greeting.ps1`. In `greeting.sh`, add a `case` entry **and** raise `$((RANDOM % 8))` |

<a id="level_up_revert"></a>

### Undo the Hacker Look

**Windows:**

```powershell
Copy-Item "$HOME\.config\starship.toml.before-hacker.bak" "$HOME\.config\starship.toml" -Force
```

```powershell
(Get-Content $PROFILE) | Where-Object { $_ -notmatch 'greeting\.ps1' } | Set-Content $PROFILE -Encoding utf8
```

```powershell
Remove-Item "$HOME\.config\greeting.ps1"
```

- The first line restores your old theme. The second removes the greeting line from your profile (`\.` = a real dot in the pattern). The third deletes the greeting file.

**Linux:**

```sh
cp ~/.config/starship.toml.before-hacker.bak ~/.config/starship.toml && sed -i '/greeting\.sh/d' ~/.bashrc && rm ~/.config/greeting.sh
```

Open a new terminal → back to the previous look.

---

<a id="revert_windows"></a>

## 🧹 Remove Starship & Revert - Windows

```mermaid
flowchart TD
    Q{"What do you want?"} -->|"Old prompt back,<br/>keep Starship for later"| A["Option A<br/>restore / edit $PROFILE"]
    Q -->|"Remove everything"| B["Option B<br/>Option A + uninstall + delete files"]
    A --> R["Close & reopen the terminal"]
    B --> R
```

<a id="revert_windows_option_a"></a>

### Option A - Turn Starship Off (Keep Installed)

Pick the case that matches what you saw in [Step 3](#win_step_3_back_up_your_profile):

**Case 1: you saw "Backup created"** → restore the original profile:

```powershell
Copy-Item "$PROFILE.before-starship.bak" $PROFILE -Force
```

- Copies the backup over the current profile. `-Force` = **overwrite** the existing file without complaining.

**Case 2: you saw "No profile yet"** → delete the profile you created:

```powershell
Remove-Item $PROFILE
```

- `Remove-Item` deletes the file at that path.

**Case 3: not sure / added other things since** → remove only the Starship line (backs up first):

```powershell
Copy-Item $PROFILE "$PROFILE.bak"
```

```powershell
(Get-Content $PROFILE) | Where-Object { $_ -notmatch 'starship init' } | Set-Content $PROFILE -Encoding utf8
```

| Part | Meaning |
|---|---|
| `(Get-Content $PROFILE)` | Read the file line by line. The `( )` reads the **whole** file first, so it's safe to write back to the same file |
| `\|` | Pass each line to the next command |
| `Where-Object { ... }` | Keep only the lines where the check is true |
| `$_` | "The current line" |
| `-notmatch 'starship init'` | True when the line does **not** contain `starship init` |
| `Set-Content $PROFILE` | Write the kept lines back to the profile |
| `-Encoding utf8` | Save as UTF-8 text, so special characters stay intact |

**Close and reopen the terminal** → the default `PS C:\...>` prompt is back. Your `starship.toml` is kept for later.

<a id="revert_windows_option_b"></a>

### Option B - Full Uninstall

Do **Option A first**, then:

**1. Uninstall Starship:**

```powershell
winget uninstall --id Starship.Starship -e
```

- `uninstall` = remove the program. `--id` and `-e` work exactly as in [Step 1](#win_step_1_install_starship).

**2. Back up, then delete the theme file** (skip to keep it):

```powershell
Copy-Item "$HOME\.config\starship.toml" "$HOME\starship.toml.bak"
```

```powershell
Remove-Item "$HOME\.config\starship.toml"
```

> [!CAUTION]
> Don't delete the whole `.config` folder. Other tools keep their settings there too.

**3. Delete Starship's log folder** (if it exists):

```powershell
if (Test-Path "$HOME\.cache\starship") { Remove-Item "$HOME\.cache\starship" -Recurse }
```

- `-Recurse` = also delete everything **inside** the folder (without it, PowerShell asks before deleting a non-empty folder).

**4. Reset the terminal font:** in the **Terminal app**: `Ctrl + ,` → **Profiles → Windows PowerShell** → **Appearance** → **Font face** → `Cascadia Mono` (the default) → **Save**.

**5. Remove the Nerd Font (optional):**

```powershell
winget uninstall --id DEVCOM.JetBrainsMonoNerdFont -e
```

Installed by hand instead? **Windows Settings → Personalization → Fonts** → select the font → **Uninstall**.

**6. Reset the execution policy** (only if you changed it in [Step 4](#win_step_4_turn_starship_on)):

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Undefined
```

- `-ExecutionPolicy Undefined` = remove your personal rule, so Windows goes back to the PC's default. `-Scope CurrentUser` = only your user.

---

<a id="revert_linux"></a>

## 🧹 Remove Starship & Revert - Linux

<a id="revert_linux_option_a"></a>

### Option A - Turn Starship Off (Keep Installed)

**If you made the backup** → restore it (bash shown; use `~/.zshrc` or `~/.config/fish/config.fish` for zsh/fish):

```sh
cp ~/.bashrc.before-starship.bak ~/.bashrc
```

**No backup?** → remove only the Starship line (backs up first):

```sh
cp ~/.bashrc ~/.bashrc.bak && sed -i '/starship init/d' ~/.bashrc
```

| Part | Meaning |
|---|---|
| `cp ~/.bashrc ~/.bashrc.bak` | Safety copy first |
| `&&` | Only continue if the copy worked |
| `sed` | **S**tream **ed**itor: edits text with short commands |
| `-i` | Edit the file **in place** (save changes into the same file) |
| `'/starship init/d'` | "Find lines containing `starship init` and **d**elete them" |

**Open a new terminal** → your old prompt is back.

> [!NOTE]
> Running `source ~/.bashrc` is **not enough**: Starship is already loaded in the current terminal. Always open a new one.

<a id="revert_linux_option_b"></a>

### Option B - Full Uninstall

Do **Option A first**, then:

**1. Remove the Starship program**, using the method you installed it with:

| Installed with | Uninstall command |
|---|---|
| Install script (default `/usr/local/bin`) | `sudo rm "$(command -v starship)"` |
| Install script with `-b ~/.local/bin` | `rm ~/.local/bin/starship` |
| apt | `sudo apt remove starship` |
| pacman | `sudo pacman -R starship` |
| dnf | `sudo dnf remove starship` |
| zypper | `sudo zypper rm starship` |
| Homebrew | `brew uninstall starship` |

- `command -v starship` prints **where** the program is installed (for example `/usr/local/bin/starship`). `"$( ... )"` drops that path into the `rm` command. `sudo` is needed because `/usr/local/bin` belongs to the system.
- `remove` / `-R` (pacman) / `rm` (zypper) / `uninstall` all mean "remove this package".

**2. Back up, then delete the theme file** (skip to keep it):

```sh
cp ~/.config/starship.toml ~/starship.toml.bak && rm ~/.config/starship.toml
```

**3. Delete Starship's log folder:**

```sh
rm -rf ~/.cache/starship
```

- `rm` = remove. `-r` (recursive) = the folder **and everything inside**. `-f` (force) = no questions, no error if it's already gone.

> [!CAUTION]
> `rm -rf` deletes immediately, with no recycle bin. Always double-check the path before pressing Enter.

**4. Remove the Nerd Font (optional):**

```sh
rm -rf ~/.local/share/fonts/JetBrainsMonoNerd && fc-cache -f
```

Then set your terminal font back to the default (GNOME Terminal: untick **Custom font**).

---

<a id="revert_checklist"></a>

## ✅ Revert Checklist

- [ ] Starship line removed from **every** shell config (PowerShell 5.1 **and** 7 / bash **and** zsh)
- [ ] Greeting line removed and greeting file deleted, if you [added it](#level_up_revert)
- [ ] Terminal closed & reopened: default prompt visible
- [ ] *(Full uninstall)* `starship --version` now fails with "not recognized" / "command not found"
- [ ] *(Full uninstall)* `starship.toml` backed up / deleted, log folder removed
- [ ] Terminal font set back to default
- [ ] *(Windows)* Execution policy reset, if you changed it

---

<a id="troubleshooting"></a>

## 🛠️ Troubleshooting

| Problem | Cause | Fix |
|---|---|---|
| `starship` is not recognized / `command not found` | Terminal opened before install updated `PATH` | Close **all** terminal windows and open a new one |
| Same error, but only in the **VS Code** terminal | VS Code was already running during the install and passes its old `PATH` to every new terminal | Fully quit VS Code (**File → Exit**, all windows) and start it again. Opening a new terminal tab is not enough |
| Icons are boxes `□` only in the **VS Code** terminal | VS Code ignores the Windows Terminal font | Set `terminal.integrated.fontFamily` ([how](#win_vs_code_terminal)) |
| Icons show as boxes `□` | Terminal font isn't a Nerd Font | Redo Step 2 ([Windows](#win_step_2_install_a_nerd_font) / [Linux](#linux_step_2_install_a_nerd_font)) |
| Prompt changes in one window only | Line was run, not saved in the config | Do Step 4 ([Windows](#win_step_4_turn_starship_on) / [Linux](#linux_step_4_turn_starship_on)) |
| Works in `pwsh` but not `powershell` (or reverse) | They use different profile files | Add the line to `$PROFILE` in **each** shell |
| "running scripts is disabled on this system" | Execution policy blocks the profile | `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned` |
| Weird or doubled prompt | Oh My Posh / Oh My Zsh theme **and** Starship both loaded | Keep only Starship's init line |
| Prompt feels slow | One module is slow (often Git in huge repos) | Run `starship timings`, then disable that module in the TOML |
| Warning above the prompt after editing the TOML | Typo in `starship.toml` | Fix the line Starship names, save, press Enter |

---

<a id="command_explainer"></a>

## 📖 Command Explainer

<details>
<summary><b>What does <code>Invoke-Expression (&amp;starship init powershell)</code> do?</b></summary>

Read it **inside-out**:

```text
 ①  &starship init powershell    run starship.exe → it PRINTS PowerShell code (text)
 ②  ( ... )                      run the inside first, pass the result outward
 ③  Invoke-Expression <text>     run that text as PowerShell code
 ─────────────────────────────────────────────────────────────────────────
 Result: PowerShell's "prompt" function is replaced by Starship's version
```

| Piece | Meaning |
|---|---|
| `&` | **Call operator**: "run this program" |
| `starship init powershell` | "Give me the setup code for PowerShell" (prints code, changes nothing) |
| `( )` | Run this first, use the result |
| `Invoke-Expression` (alias `iex`) | Run a string as if you typed it |

On Linux, `eval "$(starship init bash)"` is exactly the same idea: `$( )` runs the command and `eval` executes its output.

</details>

<details>
<summary><b>Why is <code>-Force</code> safe on folders but dangerous on files?</b></summary>

| Item already exists? | Without `-Force` | With `-Force` |
|---|---|---|
| **Folder** | ❌ Error: "already exists" | ✅ Returns the existing folder, contents kept |
| **File** | ❌ Error: "already exists" | ⚠️ File is **replaced with an empty one** |

</details>

<details>
<summary><b>All commands used in this guide</b></summary>

| Command | What it does |
|---|---|
| `winget install --id <ID> -e` | Installs the package with exactly this ID (`-e` = exact match) |
| `winget uninstall --id <ID> -e` | Uninstalls it again |
| `$PROFILE` | Path of your PowerShell profile (current user, current shell) |
| `$HOME` / `~` | Your user folder |
| `Test-Path <path>` | `True` if the file/folder exists |
| `!` (same as `-not`) | Flips `True` ↔ `False` |
| `Copy-Item A B` / `cp A B` | Copies A to B (used for backups) |
| `Remove-Item` / `rm` | Deletes a file (`-Recurse` / `-rf` for folders) |
| `Get-ExecutionPolicy` | Shows if PowerShell may run scripts like your profile |
| `grep -qsxF 'line' file \|\| echo 'line' >> file` | Adds a line only if it's not already in the file |
| `sed -i '/starship init/d' file` | Deletes every line containing `starship init` |
| `mkdir -p` | Creates a folder (and parents), no error if it exists |
| `touch file` | Creates an empty file if missing, never empties an existing one |
| `fc-cache -f` / `fc-list` | Rebuilds / lists the Linux font cache |
| `starship explain` / `timings` / `print-config` | Explain the prompt / time each module / show final config |

</details>

---

<a id="reference_links"></a>

## 🔗 Reference Links

- [Starship: official site](https://starship.rs/) · [Configuration docs](https://starship.rs/config/) · [FAQ (incl. uninstall)](https://starship.rs/faq/)
- [starship/starship on GitHub](https://github.com/starship/starship)
- [Nerd Fonts downloads](https://www.nerdfonts.com/font-downloads)
- [about_Profiles (Microsoft Learn)](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_profiles)
- [about_Execution_Policies (Microsoft Learn)](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_execution_policies)
- [winget uninstall (Microsoft Learn)](https://learn.microsoft.com/windows/package-manager/winget/uninstall)
