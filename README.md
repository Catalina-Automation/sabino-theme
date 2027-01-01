# Sabino Theme

A Sonoran color scheme for terminals and text UI, by [Catalina Automation](https://usecatalina.ai).
Two variants, **Sabino Day** (canyon sand) and **Sabino Night** (canyon twilight), sharing
the same sixteen ANSI slots, so a shell, an editor, and a log tail read the same way
in either light.

**[Browse and download at usecatalina.ai/sabino](https://usecatalina.ai/sabino)**

![Sabino Theme](preview.png)

    background   #FBF6EC / #1C0C1C
    foreground   #0F1612 / #F1EADB
    accent       #8E2152 / #D99CAC
    cursor       #8E2152 / #D99CAC

Green means it worked, terracotta means it stopped, gold means look at this. The
accent is prickly pear by day and cactus bloom by night: the cursor, links, the active
tab. Dusk blue carries paths and identifiers, turquoise carries strings.

Coming from 1.x? The [changelog](CHANGELOG.md) covers what changed and why.

## Warp

    mkdir -p ~/.warp/themes
    cp warp/sabino_*.yaml ~/.warp/themes/

Then Settings › Appearance › Themes. Restart Warp if the two don't appear.
Windows: `%APPDATA%\warp\Warp\data\themes`. Linux: `~/.local/share/warp-terminal/themes`.

## VS Code

Download the packaged extension from [usecatalina.ai/sabino](https://usecatalina.ai/sabino)
and install it:

    code --install-extension sabino-theme-2.2.0.vsix

Or install this folder as a local extension:

    cp -r vscode ~/.vscode/extensions/catalina-automation.sabino-theme-2.2.0

Reload the window, then Preferences › Color Theme › Sabino Day / Sabino Night.
To build the `.vsix` yourself, run `npx @vscode/vsce package` inside `vscode/`.

## Sublime Text

    cp sublime/Sabino*.sublime-color-scheme "$HOME/Library/Application Support/Sublime Text/Packages/User/"

Then Preferences › Select Color Scheme. On Linux the path is
`~/.config/sublime-text/Packages/User/`; on Windows `%APPDATA%\Sublime Text\Packages\User\`.

## Obsidian

    mkdir -p /path/to/vault/.obsidian/themes/Sabino
    cp obsidian/manifest.json obsidian/theme.css /path/to/vault/.obsidian/themes/Sabino/

Then Settings › Appearance › Themes › Sabino. Obsidian carries both variants in
one theme: Appearance › Base color scheme picks Day or Night, and "Adapt to
system" moves between them with the OS.

## iTerm2

Settings › Profiles › Colors › Color Presets › Import, pick both `.itermcolors`
files, then select the preset you want.

## Ghostty

    mkdir -p ~/.config/ghostty/themes
    cp ghostty/Sabino* ~/.config/ghostty/themes/

Then in `~/.config/ghostty/config`:

    theme = light:Sabino Day,dark:Sabino Night

Ghostty follows the system between the two. Use `theme = Sabino Night` to pin one.

## Orca

`orca/` is an Orca plugin (Orca 1.4.246 or later) carrying both app themes, with
code colors for the editor, and both terminal palettes. To load it from a checkout:
Settings › Plugins › Turn on plugins, then Development folders… and add the `orca/`
folder. From a terminal:

    orca plugin dev load orca

Then Settings › Appearance: pick Sabino Day as the Light theme and Sabino Night as
the Dark theme, so Orca moves between them with the system. The terminal palettes
are listed separately, under the same names.

## Terminal

Open both `.terminal` files in `terminal/`; each opens a window and adds itself
to Settings › Profiles. Select one there and press Default to keep it.

## Grok Build

There's nothing to copy: Grok Build doesn't load custom themes, but its `terminal` theme
draws with your terminal's own colors. Set your terminal to Sabino using its section
above, then in `~/.grok/config.toml`:

    [ui]
    theme = "terminal"

Restart Grok. It shows Day or Night, whichever your terminal is using. If it stays on
Grok's default colors, the theme hasn't reached your account yet; turn it on in the same
file:

    [features]
    terminal_theme = true

Code blocks use the sixteen terminal colors, so they're simpler than in the editors.

## Raycast

One click, [Sabino Day](https://themes.ray.so/?version=1&name=Sabino+Day&author=Catalina+Automation&authorUsername=catalina-automation&colors=%23fbf6ec%2C%23fbf6ec%2C%230f1612%2C%238e2152%2C%238e2152%2C%23a8492c%2C%239b5626%2C%238c601f%2C%232f4a3a%2C%232f4459%2C%23756b81%2C%237c4e5e&appearance=light&addToRaycast=)
or [Sabino Night](https://themes.ray.so/?version=1&name=Sabino+Night&author=Catalina+Automation&authorUsername=catalina-automation&colors=%231c0c1c%2C%231c0c1c%2C%23f1eadb%2C%23d99cac%2C%23d99cac%2C%23e88064%2C%23eda36c%2C%23e5be77%2C%238ec39f%2C%2398b9eb%2C%23c4a8ec%2C%23e694bb&appearance=dark&addToRaycast=).
Each opens Theme Explorer; press Add to Raycast. Custom themes need Raycast Pro.

The same two themes are in `raycast/` as JSON, which is what Raycast's right-click
"Copy as JSON" produces, for keeping them under version control or hand-editing.

Set one per mode under Settings › General › Appearance, so Raycast moves between
Day and Night with the system.

## Linear

Copy the contents of `linear/sabino-day.json` or `linear/sabino-night.json`. In
Linear, open Settings › Preferences, choose Custom under Interface theme, then press
Import theme under Sharing and paste.

Linear takes three colors and works out the rest: the background, the accent, and a
separate background for the sidebar. They're written as LCH, which is what Linear
reads, and match the hex values above.

## Notes

Magenta is a dusty rose by day and sits beside cactus bloom by night. Cyan is
turquoise in both. Obsidian additionally needs an orange, for callouts and canvas; it
is mixed from terracotta and gold. Raycast needs a purple on top of that: a dusty
mauve by day, desert lavender by night.

Every normal color clears 4.5:1 against its own background; bright colors clear 3:1
for large glyphs and box drawing. Black on Night and white on Day are the exceptions,
as in most schemes: they're there for fills. The accent clears 4.5:1 as text too, so
links, buttons and badges all share it.

## License

GPL-3.0-or-later. See [LICENSE](LICENSE).

"Sabino" and "Catalina Automation" are trademarks of Catalina Automation LLC and
aren't covered by the GPL: modified versions need a different name. See
[NOTICE](NOTICE).
