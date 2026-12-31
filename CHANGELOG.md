# Changelog

## Unreleased

The README covers using Sabino in Grok Build, through its `terminal` theme. No theme files
have changed, so there's nothing to update.

## 2.2.0

Adds Sabino Day and Sabino Night for Linear, in `linear/`. Nothing else has changed, so
there's no need to update the other apps.

## 2.1.1

The Raycast themes list Catalina Automation as the author, like every other format.
Colors haven't changed, so there's no need to update.

## 2.1.0

Sabino Night gets a softer accent, and Sabino Day gets a truer turquoise.

- **Cactus bloom is a dusty rose.** The cursor, links, active tab and badges go from a
  bright pink, `#F08EB4`, to `#D99CAC`.
- **Second-level headings in Obsidian are canyon light**, a soft peach, `#EFAE7C`. They
  were gold, which is also the warning color.
- **Turquoise by day is lighter.** Cyan goes from `#02646D` to `#107C80`, so strings and types
  look turquoise instead of dark teal. Bright cyan goes from `#2A7C83` to `#2A9A98`.
- Every other terminal and syntax color is the same as in 2.0.

## 2.0.0

Sabino's first palette change. Theme names and file names are the same, so replacing
the old files is the whole upgrade.

### What changed

- **Sabino Night is canyon twilight.** The background goes from dark green `#14201A` to a
  deep, red-leaning purple, `#1C0C1C`, and panels, borders and selections follow.
- **The accent is a cactus, not clay or gold.** The cursor, links, active tab and badges are
  prickly pear `#8E2152` by day (were clay and gold) and cactus bloom `#F08EB4` by night
  (was gold).
- **Cyan is turquoise**, `#02646D` by day and `#84C9C8` by night. Strings and types use it
  in the editors.
- **Night's other colors are brighter**, so they read clearly on the new background. Green
  moves the most, from `#6B8772` to `#8EC39F`.
- **Sabino Day keeps its paper, ink, green, red and blue.** Yellow is a touch darker.

### Why

- **Clay had two jobs.** The accent and the error red were nearly the same color, so a
  link could pass for a failure. Now terracotta only ever means something stopped.
- **Green on green was hard to read.** "It worked" was a muted green on a green
  background. Now success, warnings and errors all stand apart from the ground.
- **Gold had two jobs as well.** At night it was both the accent and the warning. Now gold
  only means look at this.
- **Red-leaning, because dark purple usually leans blue.** Most purple-heavy themes do,
  and an early draft of 2.0 did too. It looked cold next to Day. Canyon twilight leans red
  instead, toward Day's prickly pear, so the two modes look like the same place at
  different hours.
- **It looks more like the desert it's named for:** prickly pear, canyon shade at dusk and
  turquoise, rather than the usual terracotta on cream.

### Upgrading

Copy the new files over the old ones, as in the [README](README.md). iTerm2 and Terminal
keep their own copy of a theme, so import the files again and select the new preset or
profile. In Raycast, add both themes again from the README's links.

To stay on the old colors, use [v1.2.0](https://github.com/Catalina-Automation/sabino-theme/releases/tag/v1.2.0).

## 1.2.0

Adds the Orca plugin. No color changes.

## 1.1.0

Adds a trademark notice (see NOTICE). No color changes.
