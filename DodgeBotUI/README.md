# DodgeBot UI

A settings window for DodgeBot. **DodgeBot must also be enabled.** Each change sends the matching console command; this mod does not modify DodgeBot's code.

## Open it
- Press **HOME** (bound by the installer if the key was free), or
- Dev Lab > **MOD** > turn on **DodgeBot UI** (it works as a button and springs back to off), or
- type `dodgebotui` in the console.

To bind it yourself: `bind_US_standard "HOME" "dodgebotui" 0`. Press **ESC** or click Close to exit.

## Settings
| Section | Setting | Command |
|---|---|---|
| Targets and practice | Strafing targets (0-6), legend body, your legend | `dev_aimtrainer strafer_add` / `strafer_remove` |
| | God mode | `demigod 1` / `demigod 0` |
| | Target armor (white / blue / purple / red / random) | `dodgebot armor 1`-`4` / `10` |
| | Reload and ammo: reload on kill / on hit / on shot, infinite ammo (each toggles on its own) | `dodgebotui_ammo <4/1/2/8> <1/0>` |
| Dodging and speed | Difficulty (Off / Casual / Ranked / CC / Pro) | `dodgebot 0`-`4` |
| | Speed preset | `dodgebot speed off/unarmed/hipfire/ads` |
| | Custom speed (50-400) | `dodgebot speed <number>` |
| Respawn after a kill | 360 deg respawn | `dodgebot respawn on/off` |
| | Nearest / Farthest (3-60 m) | `dodgebot respawn <min> <max>` |
| Legend bots | Shoot back | `dodgebot fire on/off` |
| | ADS | `dodgebot ads off/auto/on` |
| | Aim (0-100) | `dodgebot aim <number>` |
| | Refill after killing you | `dodgebot killrefill on/off` |
| Real fight | On/off, cover, slide jump | `realfight on/off`, `realfight cover ...`, `realfight slide on/off` |

The button at the top right switches the window between Chinese and English (it also sends `dodgebot lang zh/en`). The first time it follows the game language, and the choice is saved in `platform/cfg/local_store`.

Bars can be dragged or stepped with < >. Values not in use are greyed out. The footer shows the last command sent. Reset all restores the defaults.

## How long settings last
- They survive map changes: changes you made in the window are resent about 3 s after loading in.
- They are kept across game restarts in `platform/cfg/local_store/dodgebot_settings.txt` and sent again after you load in. The target count is not kept.
- God mode, once set here, is sent again after every map load. The Lab god mode switch only flips the current state, so use one or the other. Reset all leaves it alone.
- The window does not see commands typed in the console, and its values overwrite them on the next load.
- The reload and ammo row is the exception: it uses the Lab's own reload settings and the firing range's infinite ammo, shows their current state each time the window opens, and the Lab keeps them.
