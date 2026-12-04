# KOReader Auto-Copy Selection Patch

A KOReader user patch (`2-auto-copy-selection.lua`) that automatically copies any selected text to the clipboard as soon as you finish selecting it.

## Features

- **Automatic copy on selection:** Copies selected text immediately when the selection is completed (via `ReaderHighlight:onShowHighlightMenu` / `ReaderHighlight:onHoldRelease`).
- **Text cleanup:** Uses KOReader's built-in `util.cleanupSelectedText` before copying.
- **Linux clipboard support:**
  - Uses KOReader's `Device.input.setClipboardText` (SDL2 / native clipboard).
  - Also pipes the text to `wl-copy` (Wayland, when `WAYLAND_DISPLAY` is set) or `xclip` / `xsel` (X11, when `DISPLAY` is set) if available, so the clipboard works reliably across Wayland, XWayland, and non-SDL builds and persists after KOReader exits.
- **Toggleable:** Adds an **Auto-copy selected text** checkbox under **Highlights** in the reader top menu (enabled by default, persisted in `G_reader_settings` as `auto_copy_selected_text`).

## Requirements

- KOReader (Linux desktop/AppImage/Flatpak, or any KOReader build with `ReaderHighlight`).
- Optional on Linux for system clipboard persistence/Wayland/X11 integration:
  - Wayland: `wl-copy` (`wl-clipboard`)
  - X11: `xclip` or `xsel`

## Installation

1. Locate your KOReader configuration/data directory (commonly `~/.config/koreader/` on Linux).
2. Create the `patches` directory if it does not exist:
   ```bash
   mkdir -p ~/.config/koreader/patches
   ```
3. Copy `2-auto-copy-selection.lua` into `patches/`:
   ```bash
   cp 2-auto-copy-selection.lua ~/.config/koreader/patches/
   ```
4. Restart KOReader.

## Usage

- **Copy text:** Select any text in a book—it is copied to your clipboard automatically.
- **Toggle on/off:** Open the reader top menu -> **Highlights** -> **Auto-copy selected text**.
