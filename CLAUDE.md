# Tylesser - Brimful

A liquid experience bar for WoW Forever (started 2026-12-13, the user's request to make Codex's Experience bar
module an addon of its own; the name was Claude's pick, the user's "go with your picks"). **WoW Forever only**
(Interface 16001), like Codex. Workspace conventions in `E:/Games/Wow/CLAUDE.md`.

- **XPBar.lua is Codex's `Modules/Bars/XPBar.lua` byte for byte, XPLocales.lua is Codex's `Locales/XPLocales.lua`**
  (`bf_test.lua` checks). Change one and copy it to the other. It reads its host from `ns.xpbar` (X): `MEDIA`,
  `FRAME` (the bar's global name: `BrimfulBar` here, `CodexXPBar` in Codex), `HINT` (the tooltip's last line),
  `HostDB(defaults)`, `Accent()`, `Line()`, `Font(fontString, size)`, optional `Restyle(fontString)`, `Changed()`,
  `OnEnabled()`. Here `Host.lua` (BrimfulDB.settings, Edit Mode places inside them; start at PLAYER_LOGIN); in Codex
  `Modules/Bars/XPHost.lua`. Design notes are in the file's header and in Codex's CLAUDE.md (Experience bar).
- Realistic looks (2026-12-13): Real.lua, Liquids.lua, XPGallery.lua (the liquids' gallery, `X.Gallery()`, window from Host.lua's `NewGalleryWindow` / `GalleryText`) are Codex's `Modules/Bars` files byte for byte too; their textures are in `Media/Real` (written by `tools/bars-gallery/export/write_bars.py`). See Codex's CLAUDE.md (Realistic looks).
- **One copy runs.** Codex's module has `standalone = "Brimful"`; if the player forces Codex's copy on,
  `TylesserCodex.XPBarModuleOn()` is true at PLAYER_LOGIN and Brimful stays idle.
- Played time only after the player's own /played (TIME_PLAYED_MSG); never RequestTimePlayed (it prints in chat).
- Media: `pat_stripes`, `pat_wave`, `spr_bubble`, `spr_meniscus`, `spr_spark` from Codex's `Modules/Bars/Media`
  (Codex's `branding/source/bar-art.py`), the shared Tylesser media and `Icon.tga`.
- Options.lua: the settings page (pickers with the game's MenuUtil, size steppers, effect switches), compartment,
  `/brimful`: options, `liquids` (the gallery), `reset`, `status`, `feedback`. Texts in Locales.lua (5 languages, Codex's wording).
- Icon: `branding/source/icons.js` (the Raid Ready script with a tile of its own: a round flask brimful of glowing
  violet liquid). Made like Spellweave's (stand-in renderer, Edge screenshot, Pillow) on 2026-12-13.
- Tests: `node run.js bf_test.lua E:/Games/Wow/Addons/Brimful` (this addon) and `codex_bars_test.lua` (the feature).
- Published 2026-12-13 (the user's "lets deploy all. you can create projects"): GitHub Tylesser/Brimful (public), CurseForge 1871301
  (awaits moderator approval at first), Wago x61xLQN1 (slug tylesser-brimful). 1.0.0 the same day.
