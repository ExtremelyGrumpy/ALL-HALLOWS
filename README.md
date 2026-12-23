# All Hallow's Eve — Reverse Engineered

Reverse-engineering teardown of the 2004 Flash zombie-defense game
**"All Hallow's Eve"** by Skip Ernst / Seawana, from the archived copy hosted at
[FlashArch](https://flasharch.com/en/archive/play/b779e1e3d845e9861db8d3be73499c4f).

> **Note:** This is the *hacked* archive copy (one-shot kills, 900-round clips, $1 shop prices).
> The analysis covers the file as distributed; see [Hack analysis](#6-hack-analysis-important-finding)
> in the report for the evidence. Game concept and art © 2004 Skip Ernst / Seawana —
> preserved here for research/archival purposes.

## Contents

| Path | What it is |
|---|---|
| `REPORT.md` | Full reverse-engineering write-up |
| `allhallows.swf` | Original compressed SWF as downloaded (686 KB, CWS/Flash 7) |
| `allhallows_raw.swf` | Decompressed SWF (842 KB, FWS) |
| `export_scripts/scripts/` | All **512 decompiled ActionScript** files (frame code, sprite code, button handlers, clip events) |
| `export_assets/` | 327 vector shapes (SVG), 2,643 sprite frames (PNG), 74 MP3s, 15 FLVs |
| `tools/` | Helper scripts used during the teardown |
| `TOOLS_SETUP.md` | How the decompilation toolchain was built (portable JRE + FFDec) |

## Quick facts

- Flash 7 / AVM1 (ActionScript 1) · 30 fps · 175 frames · 520×400 · all-vector art + MP3 audio
- Single-timeline state machine: `preloader → title → game_loop → upkeep_loop (shop) → game_over / game_win`
- Each zombie is a `duplicateMovieClip` clone of a template sprite running its own AI loop
- **Shooting = click-on-target**: 7 invisible button hotzones per zombie (head ×1.5, body ×1.0,
  legs ×0.75, arms ×0.4, tail ×0.3); tracers are cosmetic
- Saves via `SharedObject` `"all_hallows_eve_save_game"`
- Hidden easter egg: an invisible hotzone on your own character lets you shoot yourself

## Reproducing the teardown

```powershell
python tools/get_tools.py          # fetches portable Temurin JRE 21 + JPEXS FFDec into _tools/
python tools/unzip_swf.py          # decompress CWS -> FWS, walk tag stream
python tools/frame_map.py          # dump main-timeline frame labels
& _tools\jre\...\bin\java.exe -jar _tools\ffdec\ffdec.jar -export script export_scripts allhallows.swf
& _tools\jre\...\bin\java.exe -jar _tools\ffdec\ffdec.jar -export shape,sound,sprite export_assets allhallows.swf
```

## License / credit

- Game: **All Hallow's Eve** © 2004 Skip Ernst / Seawana
- Hacked distribution copy: FlashArch archive
- Decompilation tooling: [JPEXS FFDec](https://github.com/jindrapetrik/jpexs-decompiler)
