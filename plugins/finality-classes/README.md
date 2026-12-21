# finality-classes (SpearMace SMP classes plugin)

The full plugin, kept here so it can be edited and rebuilt from anywhere.
This folder is the **SpearMace build** (and any non-Diamond server). Diamond SMP runs the separate
`finality-classes-diamond` build in `../finality-classes-diamond/` (same plugin with every mace feature removed).
A change meant for both servers has to be made in both folders.

## Layout
| Path | What |
|---|---|
| `src/` | Every class as **Krakatau assembly** (`.j`), one file per class. Edit these. |
| `resources/` | `plugin.yml`, the default configs (`config.yml`, `classes.yml`, `abilities.yml`, `items.yml`, `menus.yml`, `messages.yml`) and the manifest. |
| `build.sh` | Assembles `src/` + `resources/` into `dist/finality-classes-<version>.jar`. |

The original Java source was lost (it only lived in Claude's workspace), so the code is stored as
Krakatau assembly taken from the released jar. It rebuilds **exactly**: all 69 classes match the released
1.26.4 jar after assembling (checked by disassembling both and comparing).

## Build
```
# once: build Krakatau v2 (https://github.com/Storyyeller/Krakatau, branch v2)
cargo build --release          # -> target/release/krak2
# then
KRAK2=/path/to/krak2 bash build.sh
```
Bump `version:` in `resources/plugin.yml` before building a new release.

## History
- **1.26.4** (21 Dec 2026) - Knight back to `SWORD_DAMAGE:15%`, and weapon-type class bonuses no longer
  multiply Strength potion damage (`AbilityService.strengthCut`). Same patch as the Diamond build.
- **1.26.2** - ShieldStunGuard: fully shield-blocked hits snap to exactly 0 damage so axe shield stuns work
  with class damage bonuses.
- Earlier history: see `claude/classes-builds.md` in the Finality SMP Claude project.

## Note
Diamond's 1.26.3 menu-text fix (`ClassRegistry.load` root) is **not** in this build. SpearMace's Berserker
cap is 15, which matches the built-in fallback, so its menu shows the right number anyway.
