# DodgeBot

A training mod for the R5Flowstate (S30) Dev Lab. Targets strafe, bait, aim down sights and shoot back like human players. Includes a one-click installer and an in-game settings window.

## [Download DodgeBot 1.5.1](../../releases/latest/download/DodgeBot.zip)

All versions: [Releases](../../releases).

## Install
1. Quit the game completely.
2. **Extract the whole zip** and double-click `Install.bat`.
3. Host a local Dev Lab and press **HOME** to open the settings window.
4. Under **Targets and practice** at the top of the window, click `>` to add a legend target (up to 6). Or use the Lab Targets page: strafer body = legend, class/legend = same as me.

To update, quit the game and double-click `dodgebot update.bat` in the game folder (added by the installer from 1.4.7 on; from an older version, run the new `Install.bat` once). To remove, run `Uninstall.bat`.

The installer copies two folders into `mods`, adds two lines to `mods.vdf`, and binds HOME if it is free. Edited files get a `.bak_dodgebot` backup. It also puts `dodgebot update.bat` and `dodgebot_update.ps1` in the game folder. The scripts are plain text, so you can read `install.ps1` first. Windows may show "unknown publisher" because the scripts are not signed.

## Features
- **Dodging**: Casual, Ranked, CC and Pro, with reaction delay, long strafes and baits.
- **Legend bots that shoot back**: copy your legend, adjustable aim, hipfire within 10 m and ADS beyond.
- **Several targets**: add up to 6 legend targets from the settings window.
- **God mode switch**: a reliable on/off for Lab god mode, kept across map loads.
- **Target armor**: pick the armor tier of dummies and legend bots from the window.
- **Reload and ammo**: reload on kill, on hit, on shot and infinite ammo, one row in the window.
- **Both guns after a respawn**: the Lab gives back only one of your guns; DodgeBot returns the other.
- **360-degree respawn**: the next target appears 10-17 m away in any direction (3-60 m adjustable).
- **Real fight** (off by default): cover, reloading, peeking, slide-jump swings, pushing and backing off.

## Notes
- For local R5Flowstate S30 Dev Lab sessions only. Not for official Apex Legends.
- Settings and the language choice are kept across game restarts.
- Chinese / English: the button at the top right of the settings window. The first time it follows the game language.
- Commands: [DodgeBot/README.md](DodgeBot/README.md) and [DodgeBotUI/README.md](DodgeBotUI/README.md).
- Unofficial community mod, not affiliated with Respawn, EA or R5Flowstate.

## Changelog
- **1.5.1**: Downloads and updates now come from GitHub Releases. `dodgebot update.bat` downloads the latest Release and falls back to the old link if that fails. The mod itself is unchanged from 1.5.0.
- **1.5.0**: Real fight feels like before 1.4.3 again: bots fire in the air during slide-jump swings and keep spraying up close while their aim catches up, open fire without waiting for the crosshair to settle, and no longer stack a second movement lead on top of their late read. The on-target firing rules from 1.4.3 now apply only outside real fight.
- **1.4.9**: Fixes DodgeBot not loading after installing or updating to 1.4.7 or 1.4.8 (only DodgeBot UI showed in the mod list; the bots did not dodge). The updater kept a script file in the DodgeBot mod folder and the game skips such mods. It now lives in the game folder as `dodgebot_update.ps1`. To fix 1.4.7 or 1.4.8: quit the game and double-click `dodgebot update.bat`, or run the new `Install.bat`.
- **1.4.8**: Opening the settings window (HOME) outside the Dev Lab no longer causes a script error; the infinite ammo switch is only read where the firing range settings exist.
- **1.4.7**: One-click updates: the installer puts `dodgebot update.bat` in the game folder. Double-click it to check for a new version and install it; settings are kept.
- **1.4.6**: The settings window remembers your settings across game restarts (not the target count), and its bars can be dragged. Legend bots fire right after a gun swap: no bolt-pull draw, trigger held through the swap. Respawn distance works at long range: new targets placed too close are moved out, far targets hold their range, and the allowed height difference grows from 5 m (up to 20 m away) to 30 m (40 m and beyond).
- **1.4.5**: You keep both guns when you respawn in the Lab (it used to drop the second one). New switches in the settings window: reload on kill, on hit, on shot and infinite ammo in one row, and whether a bot that kills you refills its health and ammo (off by default).
- **1.4.4**: Legend bots tactical-reload with one round left (magazines of 3 or more) and fire again sooner after a reload: no new reaction if you are still in view.
- **1.4.3**: Legend bots aim better: they track your movement, settle on you before the first shot, and only fire while the crosshair is on you. Aim now defaults to 100 (no wander); lower it in the settings window.
- **1.4.2**: New CC difficulty between Ranked and Pro: Pro reactions and baits at the slower strafe rhythm (the old Pro). Pro is back to the quick rhythm from before 1.3.3. In the console, `dodgebot 3` is CC and `dodgebot 4` is Pro.
- **1.4.1**: Target armor now works under every Lab target preset, not only Custom.
- **1.4.0**: Target armor in the settings window (white, blue, purple, red, random), for dummies and legend bots, set again after every map load.
- **1.3.3**: Slower strafe rhythm: each strafe lasts about a third longer, so the bot changes direction at a human pace. Top speed is unchanged (the real player speed).
- **1.3.2**: A newly added target (not one respawning after a kill) that lands beyond the respawn range is moved next to you as well.
- **1.3.1**: God mode switch in the settings window: a plain on/off that is set again after every map load.
- **1.3.0**: Spawn up to 6 legend targets from the settings window. With several legend bots out, a killed one dies instead of being knocked down, and the next one spawns.
- **1.2.0**: Chinese / English switch in the settings window. The choice is remembered and also sets the language of on-screen messages.
- **1.1.5**: Real fight: better cover and reloading, shooting and swapping during slide jumps, air turns on a swap. Gun swapping in normal mode. A kill refills your health and shield.
- **1.1.4**: Real fight bots use both of your guns: they swap when one runs dry.
- **1.1.3**: Real fight bots no longer hold fire up close or stall after a reload.
- **1.1.2**: Legend bots now spawn at full health instead of copying yours.
- **1.1.1**: English text throughout.
- **1.1.0**: Real fight mode.
- **1.0.0**: Dodging, legend bodies, ADS, settings window, one-click installer.
