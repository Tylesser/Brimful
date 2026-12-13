# Tylesser - Brimful

A World of Warcraft addon for **WoW Forever**: a **liquid experience bar**. Experience sloshes in as you earn it,
with waves, bubbles and sparkles; completed quests wait ahead of the fill; a level up pours to the end and flashes.
It is also a module of [Tylesser - Codex](https://tylesser.com/codex/) (Codex's Experience bar).

## Features

- **The liquid**: the fill springs to its new place and settles, its surface waves, bubbles rise and sparkles
  twinkle in it. A level up pours to the end of the bar, flashes and starts again.
- **Realistic liquids** in a glass tube with a housing: Mana, Quicksilver, Molten Gold, Lava, Healing Draught,
  Arcane Plasma, Fel Ooze, Starlight, Amber Honey, Frost Slush, Shadow Smoke, Hourglass Sand, Spirit and Standing
  Colours. Each moves its own way (caustic light, bubbles, floating ice, specks in honey) and sloshes at its own pace.
- **Show all liquids** (on the settings page, or `/brimful liquids`): every liquid filling side by side.
- **Completed quests** wait as an orange striped part ahead of the fill (all of them, or only the tracked ones), so
  you see where turning them in takes you.
- **Rested experience** shows as a pale band after that.
- **Reputation**: the bar can follow your watched faction in its standing's colour, always or only at max level. A
  new standing pours and flashes too. At max level it can also show your time played, or hide.
- **This session** in its tooltip: experience per hour, time to the next level, time at this level and in total
  (after you type /played: Brimful never asks the game itself, so nothing new appears in chat).
- **Texts** on the left, middle and right: level, numbers, percentage, to level, rested, quests, per hour or time to
  level.
- **Its own bar**, moved in Edit Mode (each layout keeps its own place) with any width and height, or laid over the
  game's experience bar.
- 20 segments, glass shine, gains floating up over the bar, and a choice of colours:
  your theme, the game's purple, your class, your faction, arcane, frost, ember, fel, tidal, void, holy or nature.
- **While nothing changes** it can stay, fade or hide after 3 to 60 seconds, and it can hide in combat. A real change
  (experience, quests, rested, a level or standing) or pointing at its place brings it back.

## Usage

`/brimful` opens the options. `/brimful reset` puts the bar back in its place, `/brimful status` says what it shows.
Hover the bar for the session's numbers.

## Look

Brimful's options page uses the shared Tylesser look; the **Theme** button in the settings window's title bar
changes it for every Tylesser addon. The "theme" liquid follows its colour.

## Feedback

Found a bug or have an idea? Type `/brimful feedback` in game to get the link, or go straight to
[tylesser.com/feedback](https://tylesser.com/feedback/#brimful).

No GitHub account? Join the [Tylesser Discord](https://discord.gg/n2rEB6mRxF) and post in #bug-reports or #ideas with the addon's tag; each post is copied to GitHub and the bot answers with the link.

Like the addons? You can support them on [GitHub Sponsors](https://github.com/sponsors/Tylesser) or [Buy Me a Coffee](https://buymeacoffee.com/tylesser). They stay free either way: supporting doesn't unlock anything in the game.

## Installation

Install from CurseForge or Wago, or download the latest zip from [Releases](https://github.com/Tylesser/Brimful/releases) and extract it to `Interface/AddOns`. The folder must be named `Brimful`.

## Releasing (maintainers)

Releases are built by [BigWigsMods/packager](https://github.com/BigWigsMods/packager). Push a version tag to publish to GitHub Releases, CurseForge and Wago Addons:

```
git tag v1.0.0
git push origin v1.0.0
```

## License

[MIT](LICENSE)
