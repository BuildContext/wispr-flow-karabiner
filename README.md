# wispr-flow-karabiner

Karabiner-Elements preset for [Wispr Flow](https://wisprflow.ai) on macOS: silent toggle on **Hold F4** (auto-close window & restore focus) and single-key **Tap/Hold** dictation on **F5**.

## Overview

Wispr Flow is an Electron app: launching it pops up a main window that steals focus, and its default dictation shortcuts are rigid (double-tap for hands-free). This preset fixes both:

- Launch/quit Wispr Flow silently with one key, without losing your place.
- Use a single key for both push-to-talk and hands-free dictation.

## What it does

| Key | Action |
| --- | --- |
| **Hold `F4`** (500 ms) | Silently toggles Wispr Flow on/off, automatically closes its main window (`AXCloseButton`), and restores focus to the previously active app. |
| **Tap `F4`** (< 500 ms) | Passes through as a regular `F4`, so the key keeps its normal function. |
| **Tap `F5`** (< 250 ms) | Toggles **Hands-free** mode (sends `⌃⌥F19`). |
| **Hold `F5`** (≥ 250 ms) | **Push-to-talk** (sends `Right Control` while held). |

Only plain `F4` / `F5` are remapped: combinations with modifiers (e.g. `⌘F4`, `⇧F5`) are left untouched.

## Installation

**One-liner:**

```sh
mkdir -p ~/.config/karabiner/assets/complex_modifications && \
curl -fsSL https://raw.githubusercontent.com/BuildContext/wispr-flow-karabiner/main/wispr-flow.json \
  -o ~/.config/karabiner/assets/complex_modifications/wispr-flow.json
```

**Or clone & run the installer:**

```sh
git clone https://github.com/BuildContext/wispr-flow-karabiner.git
cd wispr-flow-karabiner
./install.sh
```

Then enable **both** rules in **Karabiner-Elements → Complex Modifications → Add predefined rule**.

## Updating

Karabiner-Elements copies a rule into its own config when you enable it, so replacing `wispr-flow.json` does not change rules that are already enabled. After updating the file (re-run the one-liner or `git pull && ./install.sh`):

1. Open **Karabiner-Elements → Complex Modifications** and **Remove** both existing Wispr Flow rules.
2. Click **Add predefined rule** and enable both Wispr Flow rules again.

### Check for old F4/F5 remaps

If you previously set up F4/F5 by hand, look for leftovers that conflict with this preset:

- **Complex Modifications**: remove any other rules for `f4` / `f5`.
- **Simple Modifications**: remove any `f4` / `f5` entries. They are applied *before* complex modifications, so the preset never sees the key.
- **Function Keys**: reset `f4` and `f5` to their defaults. These mappings are applied *after* complex modifications, so an old remap there (e.g. `f4 → f18`, `f5 → right_control`) changes what a tap of `F4` sends and what modifier combos like `⇧F5` become.

## Required Setup

### 1. Wispr Flow shortcuts

- Keep **Push to talk** as `Right Control`.
- Click **Hands-free mode** and tap `F5` once — it registers as `⌃⌥F19`.

### 2. macOS permissions

- **Privacy & Security → Accessibility**: add
  `/Applications/Karabiner-Elements.app/Contents/Helpers/Karabiner-Console-User-Server.app`
- **Privacy & Security → Automation**: allow `Karabiner-Console-User-Server` to control `System Events` (and `Wispr Flow` if prompted).
- **General → Login Items & Extensions**: make sure Karabiner background services are enabled.

### 3. Optional — Zero window flash

- Assign Wispr Flow to Desktop 2 (right-click its Dock icon → **Options → Desktop on Display / Desktop 2**).
- In **Mission Control** settings, disable *"Automatically rearrange Spaces based on most recent use"* and *"When switching to an application, switch to a Space with open windows for the application"*, then run:

  ```sh
  defaults write com.apple.dock workspaces-auto-swoosh -bool NO && killall Dock
  ```

### 4. Optional — Stealth mode

Hide Karabiner-Elements from the menu bar (**Karabiner-Elements → Settings → UI → Show icon in menu bar: OFF**) and close its settings window with `⌘Q` (do not quit via the menu bar, which stops the service).

## License

[MIT](LICENSE)
