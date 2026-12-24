# Plasma Sensor Faces Custom

![KDE Plasma 6](https://img.shields.io/badge/KDE%20Plasma-6.x-1D99F3?logo=kde&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-Universal-FCC624?logo=linux&logoColor=black)
![License](https://img.shields.io/badge/License-LGPL--2.0--or--later-blue)

Custom **System Monitor** sensor faces for **KDE Plasma 6** that work across **any Linux distribution** — designed for clean desktop monitoring with bold aligned titles, compact spacing, dynamic health-colored bars, and a derived **GPU Free Memory** bar.

![Desktop Preview](assets/preview.png)

## Features

- **Universal Linux Support (KDE Plasma 6):** Installs purely in user space (`${XDG_DATA_HOME:-~/.local/share}/ksysguard/sensorfaces`). Works out-of-the-box on Arch, Fedora, Ubuntu/Kubuntu, openSUSE, Debian, EndeavourOS, CachyOS, Bazzite, and other atomic/immutable distros without `sudo` or modifying `/usr`.
- **Bold Aligned Titles & Divider Line:** Left-aligned or right-aligned bold titles (`QQC2.Label` with `Font.Bold`) paired with a clean `Kirigami.Separator` directly beneath the heading.
- **Compact Layout:** Removes excess top whitespace so metrics hug the title separator, with tightened vertical row spacing for dense, readable desktop sidebars.
- **Dynamic Status Colors (Smooth Transitions):**
  - 🟢 **Green (`#66BB6A`):** `< 75%` used (`> 25%` free)
  - 🟡 **Yellow (`#FFCA28`):** `75% – 85%` used (`15% – 25%` free)
  - 🔴 **Red (`#EF5350`):** `> 85%` used (`< 15%` free)
  - Automatically inverts the ratio for `/free` and `/freepercent` sensors (so low free space turns yellow/red, while plenty of free space stays green).
- **Derived GPU Free Memory Bar:** KDE `ksystemstats` exposes `usedVram` and `totalVram` without a built-in `freeVram` sensor. The `horizontalbars.right` face automatically computes `total VRAM - used VRAM` in real time for any GPU reporting `usedVram` with a maximum (AMD, NVIDIA, Intel).

## Included Sensor Faces

| Face ID | Display Name | Base Style | Highlights |
|---|---|---|---|
| `org.kde.ksysguard.horizontalbars.left` | Horizontal Bars (Title Left) | Horizontal Bars | Left-aligned bold title, separator, compact spacing, dynamic bar colors |
| `org.kde.ksysguard.horizontalbars.right` | Horizontal Bars (Title Right) | Horizontal Bars | Right-aligned bold title, separator, compact spacing, dynamic bar colors, derived **GPU Free Memory** |
| `org.kde.ksysguard.textonly.right` | Text Only (Title Right) | Text Only | Right-aligned bold title, separator, compact row spacing |

## Quick Start

### 1. Clone & Install

```bash
git clone https://github.com/adjieputnug/plasma-sensorfaces-custom.git
cd plasma-sensorfaces-custom
./install.sh --restart
```

> `./install.sh --restart` detects `systemctl --user` (`plasma-plasmashell.service`), `kquitapp6`/`kstart`, or `plasmashell --replace` automatically so it works across both systemd and non-systemd Linux distributions. Omit `--restart` if you prefer to log out and back in manually.

### 2. Apply to Your Desktop Widgets

1. Right-click a **System Monitor** desktop widget → **Configure System Monitor…**
2. Open the **Appearance** tab.
3. Under **Display Style**, select one of the custom faces:
   - **Horizontal Bars (Title Left)** — great for left-edge widgets (e.g., *Disks Usage*)
   - **Horizontal Bars (Title Right)** — great for right-edge widgets (e.g., *CPU, GPU, Memory Usage*)
   - **Text Only (Title Right)** — great for text-based info widgets (e.g., *Networks Information*)
4. Click **OK** to apply.

> **Tip for GPU Free Memory:** Add your GPU's **Used Video Memory** sensor (`gpu/all/usedVram` or `gpu/gpu0/usedVram`) in the **Sensors Details** tab while using **Horizontal Bars (Title Right)** — the **GPU Free Memory** bar appears automatically right below it.

## Customization

You can tweak the color thresholds or hex values in `Bar.qml` inside either horizontal bars face:

- `sensorfaces/org.kde.ksysguard.horizontalbars.left/contents/ui/Bar.qml`
- `sensorfaces/org.kde.ksysguard.horizontalbars.right/contents/ui/Bar.qml`

Look for the `dynamicColor` property (`0.75` and `0.85` thresholds, `#66BB6A`, `#FFCA28`, `#EF5350`), then re-run `./install.sh --restart`.

## Uninstall

```bash
./uninstall.sh --restart
```

Before or after uninstalling, switch any widgets using the custom faces back to a built-in Display Style (e.g., *Horizontal Bars* or *Text Only*).

## Attribution & License

Derived from the upstream KDE **libksysguard** sensor faces ([invent.kde.org/plasma/libksysguard](https://invent.kde.org/plasma/libksysguard)):

- Original authors: Marco Martin (`mart@kde.org`), David Edmundson (`davidedmundson@kde.org`), Arjen Hiemstra (`ahiemstra@heimr.nl`)
- Original SPDX headers and copyright notices are preserved in all source files.
- Licensed under **LGPL-2.0-or-later**.
