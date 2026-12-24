# Plasma Sensor Faces Custom

Custom sensor faces for the KDE Plasma 6 **System Monitor** widget.

| Face ID | Based on | Purpose |
|---|---|---|
| `org.kde.ksysguard.horizontalbars.left` | Horizontal Bars | Title aligned left (e.g. Disks Usage) |
| `org.kde.ksysguard.horizontalbars.right` | Horizontal Bars | Title aligned right, plus derived **GPU Free Memory** bar |
| `org.kde.ksysguard.textonly.right` | Text Only | Title aligned right (e.g. Network Information) |

## Features
- Title alignment (left/right) with a separator line directly below the title.
- Compact layout: content hugs the separator, tight row spacing.
- Dynamic bar colors:
  - Green: below 75% used (more than 25% free)
  - Yellow: 75-85% used (15-25% free)
  - Red: above 85% used (less than 15% free)
  - Sensors ending in `/free` are inverted automatically.
- GPU Free Memory is derived as `total VRAM - used VRAM`.

## Install
```bash
./install.sh --restart   # --restart restarts plasmashell
```
Then in the widget settings (Appearance), choose the face labelled "(Title Left)" / "(Title Right)", or set `chartFace` accordingly.

## Uninstall
```bash
./uninstall.sh
```

## Attribution
Derived from the KDE `libksysguard` sensor faces (Horizontal Bars and Text Only),
licensed under LGPL-2.0-or-later. Original copyright headers are preserved in the sources.
