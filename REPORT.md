# All Hallow's Eve — Reverse Engineering Report

**Target:** `https://flasharch.com/en/archive/play/b779e1e3d845e9861db8d3be73499c4f`
**SWF MD5:** `b779e1e3d845e9861db8d3be73499c4f` (matches archive ID exactly)
**Author:** Skip Ernst / Seawana, 2004 · **Format:** Flash 7, AVM1 (ActionScript 1), 30 fps, 175 frames, 520×400 stage, all-vector art + MP3 audio.

---

## 1. How it was taken apart

| Step | Tool |
|---|---|
| Located SWF URL inside page JSON → `cdn.flasharch.com/uploads/archived/2021/06/30/1778ada21638ea2dd32033d48e58dac1_20210630194607.swf` | urllib |
| Decompressed `CWS` (zlib) → raw 842,219-byte `FWS` | Python |
| Parsed tag stream (18 tag types) | Python |
| Decompiled **512 scripts** (frame code, sprite code, button handlers, clip events) | JPEXS FFDec 22.0.2 CLI + Temurin JRE 21 |
| Exported assets: 327 SVG shapes, 2,643 PNG sprite frames, 74 MP3, 15 FLV | FFDec |

Everything lives in `rev_allhallows/`:
- `allhallows.swf` (original), `allhallows_raw.swf` (decompressed)
- `export_scripts/scripts/` — decompiled ActionScript, organized by frame / symbol
- `export_assets/` — all graphics & audio
- `_tools/` — FFDec + JRE (portable, no install)

## 2. Program structure — a single-timeline state machine

Main timeline frame labels (`frame_map.py` output):

| Frame | Label | Role |
|---|---|---|
| 2 | `preloader_loop` | loader bar (`getBytesLoaded/Total`) |
| 137 | `title_loop` | title screen, globals initialized (`frame_80`) |
| 141 | `game_start` | `level_setup()` fires on frame 139 |
| 152 | `game_loop` | gameplay loop (frames 140–153) |
| 166 | `upkeep_loop` | shop between waves (frame 165) |
| 168 | `game_over` | death screen |
| 174 | `game_win` | victory screen |

Game states are driven by the `gbl_game_mode` string (`"title" / "game" / "upkeep" / "game_over"`) and `gbl_game_over` flag. Zombie sprites are self-contained actors: the `enemy_container` template (sprite 583) is `duplicateMovieClip`'d once per spawn and runs its own frame loop until death or state change.

## 3. Global data tables (defined every frame 139 entry)

```actionscript
// weapons: [name, cost, clip_size, reload_frames, damage]
"B.B. Gun"    0    900   30  100     ".22 Pistol"  1  900   60  100
"Colt 45"     1    900   90  100     "9mm Beretta" 1  900  120  100
"Shotgun"     1    900  150  100     "Sniper Rifle"1  900  180  100
"Uzi Carbine" 1   9000  120  100     "Molotov C.T."1  900  180  100
"Frag. Grenade" 1  900  150  100

// defenses: [name, cost, power]
"House" 0 100000   "Boards" 1 10000   "Sand Bags" 1 10000   "Barricade" 1 10000
"Barbed Wire" 1 10000  "Razor Wire" 1 10000  "Iron Gate" 1 10000
"Bed of Nails" 1 10000  "Land Mines" 1 10   "Auto Repair" 1 0

// enemies: [points, hp_and_base_money, defense_damage, speed, size]
10,3,0.3,0.8,1.5   15,5,0.4,0.9,2    25,8,0.5,1,1.9    40,12,0.6,1.1,2.2
50,18,0.7,1.2,2.3  75,24,0.8,1.3,2.2 150,32,0.9,1.4,2.3 250,40,1,1.5,2.4
400,50,1.1,1.6,2.4
```

### Player save array (`ar_player`, 27 slots)
```
[0] ppts points        [1] pmon money
[2] pwp1 main weapon   [3] prw1 main reload timer
[4] pwp2 alt weapon    [5] prw2 alt reload timer
[6] pgkl game kills    [7] plkl level kills
[8..16] pw0+i ammo of weapon i
[17..25] pd0+i defense i power (-1 = not owned, 0 = destroyed)
[26] pdar auto-repair rate
```
Saved via `SharedObject.getLocal("all_hallows_eve_save_game")` (button 778 save, button 141 load).

## 4. Core systems

**Spawning** (`create_new_enemy`, frame 140):
```actionscript
birth_timer = max(5 - difficulty, 40 - level*difficulty + round(random*(90 - 2*level)))  // frames between zombies
enemy_type  = ceil(random * type_limit) - 1
type_limit  = min(ceil(level / (5 - difficulty)), 9)   // new zombie types unlock over time
```

**Wave timer:** `level_timer = 1000 + level * 20*difficulty` frames; win the wave when timer hits 0 **and** all spawned zombies are dead (`gbl_enemy_total <= ar_player[plkl]`).

**Zombie AI** (sprite 583, frame 4 loop): spawns at bottom (`_Y=430`, random X 20–480), walks up at `ya = 0.4 + speed*rand`, scales down with perspective, drifts toward house center. Crossing `top_y` (185–230 depending on active defenses) → attacks the **outermost intact defense**, dealing `enemy[2]` damage/frame. House at 0 HP → `gbl_game_over = 1`. Fogs thickens +1 alpha per level (`fog._alpha = gbl_level*5`).

**Shooting is click-on-target, not projectile collision:** each zombie carries invisible button hotzones (DefineButton2_329) over 7 body parts, each with its own damage multiplier set via `on(construct)`:

| Part | multiplier |
|---|---|
| head | **1.5** |
| body | 1.0 |
| legs ×2 | 0.75 |
| arms ×2 | 0.4 |
| tail | 0.3 |

`on(release)` → `health -= weapon_damage * damage_percent`, advances a wound-overlay clip; half-dead → second overlay; 0 → death anim, then fade-out pays out `points`, `money * (4 - difficulty)`, `kills++`. The tracer/fire visuals are cosmetic (`show_shot`).

**Area weapons:** Molotov spawns fire in `fire_container` (36 dmg/frame at 30% chance while overlapping); Frag/landmines spawn `explosion_container` children (15 dmg/frame); land mines (defense 8) trigger 30 dmg + 90% chance on contact; Iron Gate (defense 6) blocks zombies entirely at y=230 (defense_damage 0 there); Bed of Nails (7) does 1 dmg at 5% per frame while biting.

**Reload:** empty clip → reload counter ticks to `weapon[3]`, then refills to `weapon[2]`. Alt weapon = hold **Ctrl or Space** (`Key.isDown(17) || Key.isDown(32)`).

**Economy:** shop (upkeep, frame 165) sells weapons for `weapons[i][1]`, defenses for `defenses[i][1]`, repairs for `ceil((max-power)/2)` — partial repair if you can't afford it. Auto Repair adds `pdar/20` HP/frame to the outermost damaged defense.

**Win / lose:** `gbl_level_win = 35`; campaign ends at `35 - 5*difficulty` levels → **Easy 30, Normal 25, Hard 20**. Lose when House HP hits 0 (or the easter egg below).

## 5. Easter egg

`DefineButton2_310` — an invisible hotzone on the player character: click it while holding a gun and
```actionscript
if(current_weapon < 7) { gbl_suicide = 1; gbl_game_over = 1; }
```
→ death screen text changes to *"Your self inflicted wound incapacitates you. You are eaten alive."* (sprite 852).

## 6. Hack analysis (important finding)

FlashArch tags this entry as a **hacked version** — and the decompiled constants prove it. The values are internally inconsistent with the original 2004 balance and match the advertised hack exactly:

| Hack claim | Evidence in this SWF |
|---|---|
| One-shot kill | every weapon `damage = 100` vs zombie HP 3–50 |
| Unlimited ammo | every clip `= 900` (Uzi 9000); BB gun "clip" of 900 is absurd |
| Indestructible defenses | House 100000, others 10000 HP vs 0.3–1.1 dmg/hit |
| Unlock everything after level 1 | weapon/defense costs reduced to `$1` (BB gun free) |

The enemy table's untouched `points` column (10…400) almost certainly mirrors the **original weapon damage curve** (B.B. Gun 10 → Frag 400), which is how the original difficulty was tuned. The author also left debug-era code paths (unused `ar_player[pdar]` edge cases, `saved_game` flag) intact.

## 7. Asset inventory

- **74 MP3** tracks (title/`upkeep`/`game_start`/`game_over` music cues via `music.gotoAndPlay(label)`, per-zombie `enemy_0..8` groans, `gun_fire`/`gun_reload` frame-animated SFX, `enemy_hit`)
- **327 vector shapes** (SVG) — all art is vector; zombies are 7-part rigs (`head/body/arm_left/arm_right/leg_left/leg_right/tail`) with 9 `gotoAndStop(enemy_type+1)` skins
- **2,643 PNG** frames from 200 sprites (walk cycles, blood, fire, explosions)
- **15 FLV** (bitmap sequences for detailed background mode; `opt_detail` toggles vector/simple vs FLV/complex backgrounds)
- Custom cursor via `Mouse.hide()` + drag-follow clip; moon/cloud parallax in `background_image`

## 8. Notable code quirks

- Mixed paradigms: Flash-4-style `tellTarget()` alongside Flash 5+ dot syntax and `onClipEvent` — typical 2004 authoring.
- `gun_fire`/`gun_reload` clips encode all 9 weapon sounds as frame ranges (`frame = weapon*2 + 2`).
- Quality is forced `_quality = "HIGH"` during shops, user's `opt_quality` during play.
- Fog alpha doubles as a difficulty ramp (1% per level, capped by stage).
