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
- **1.26.3** (20 Dec 2026) - Menu ability text reads the real config. Since the config split, the
  combined config held each file's sections by reference, so `classes.getRoot()` was just `classes.yml`
  (no `abilities` section) and every auto ability line fell back to built-in defaults
  (Berserker showed "max 15 hearts" while the real cap is `abilities.yml` `berserk.max-hearts: 13`).
  Fix: `ClassRegistry.load` stores `SeasonAbilitiesPlugin.getInstance().getConfig()` (the combined config)
  as `root`. Only change from 1.26.2.
- **1.26.2** - ShieldStunGuard: fully shield-blocked hits snap to exactly 0 damage so axe shield stuns work
  with class damage bonuses.
- Earlier history: see `claude/classes-builds.md` in the Finality SMP Claude project.

## Note
The SpearMace jar (`finality-classes`) has the same lore bug but is not fixed here (its cap is 15,
which matches the fallback, so it shows correctly by luck).
