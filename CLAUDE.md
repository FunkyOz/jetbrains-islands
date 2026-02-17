# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

A Zed editor theme and icon extension package — a port of the JetBrains Islands theme. Contains two independent components: a color theme and an icon theme, each with Dark and Light variants. There is no build system, no dependencies, and no tests. All assets are static JSON config and SVG files.

## Installation

Run `./install.sh` to copy the theme and icon extension into `~/.config/zed/`. The script copies the color theme to `~/.config/zed/themes/` and the icon extension to `~/.config/zed/dev-extensions/jetbrains-islands-icons/`.

## Architecture

### Color Theme (`theme/jetbrains-islands.json`)
- Follows Zed theme schema v0.2.0 (`https://zed.dev/schema/themes/v0.2.0.json`)
- Single file containing both Dark and Light variants in the `themes` array
- Defines UI colors, syntax highlighting, terminal ANSI colors, and git status colors

### Icon Extension (`icon-extension/`)
- Follows Zed icon theme schema v0.3.0 (`https://zed.dev/schema/icon_themes/v0.3.0.json`)
- `extension.toml` — extension manifest (id: `jetbrains-islands-icons`, v1.0.0)
- `icon_themes/jetbrains-islands-icons.json` — icon mapping config with Dark and Light themes
- `icons/` — SVG assets organized into:
  - `chevrons/` — tree expand/collapse indicators (right.svg, down.svg)
  - `dark/` — dark-theme folder icons (folder.svg, folder_open.svg)
  - `light/` — light-theme folder icons (folder.svg, folder_open.svg)
- The extension provides only directory and chevron icons — no file-type icons

## Working with This Repo

- **Modifying folder icons**: Replace the SVGs in `icon-extension/icons/dark/` and `icon-extension/icons/light/`. Each theme needs `folder.svg` (collapsed) and `folder_open.svg` (expanded).
- **Modifying chevron icons**: Replace `icon-extension/icons/chevrons/right.svg` (collapsed) and `down.svg` (expanded).
- **Modifying colors**: Edit `theme/jetbrains-islands.json`. Both Dark and Light variants must be updated independently — they are separate objects in the `themes` array.
- **Both theme sections must stay in sync**: Any structural change to the icon theme JSON must be applied to both the Dark and Light theme objects.
