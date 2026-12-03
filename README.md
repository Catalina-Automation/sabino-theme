# Sabino Theme

A quiet Sonoran color scheme for terminals and text UI, by [Catalina Automation](https://usecatalina.ai).
Two variants, **Sabino Day** (canyon sand) and **Sabino Night** (canyon green), sharing
the same sixteen ANSI slots, so a shell, an editor, and a log tail read the same way
in either light.

**[Browse and download at usecatalina.ai/sabino](https://usecatalina.ai/sabino)**

![Sabino Theme](preview.png)

    background   #FBF6EC / #14201A
    foreground   #0F1612 / #F1EADB
    accent       #B85A3E / #D4A24C
    cursor       #B58235 / #D4A24C

Green means it worked, clay means it stopped, gold means look at this. Nothing else
gets to be loud. Dusk navy carries paths and identifiers.

## Warp

    mkdir -p ~/.warp/themes
    cp warp/sabino_*.yaml ~/.warp/themes/

Then Settings › Appearance › Themes. Restart Warp if the two don't appear.
Windows: `%APPDATA%\warp\Warp\data\themes`. Linux: `~/.local/share/warp-terminal/themes`.

## VS Code

Download the packaged extension from [usecatalina.ai/sabino](https://usecatalina.ai/sabino)
and install it:

    code --install-extension sabino-theme-1.2.0.vsix

Or install this folder as a local extension:

    cp -r vscode ~/.vscode/extensions/catalina-automation.sabino-theme-1.2.0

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

## Rex

`rex/` holds a Lua script per variant that sets Sabino as the default colors of every
open terminal, then of each new one. Rex scripts can listen for events and the config
file can't, so run it once each time the Rex server starts:

    rex do --all rex/sabino-night.lua

Use `rex/sabino-day.lua` for Day. Rex doesn't tell scripts the system appearance, so
the script pins one variant; run the other to switch. Rex can also import the
`ghostty/` or `iterm2/` files under Settings › Themes, if you'd rather pick Sabino there.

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

## Raycast

One click, [Sabino Day](https://themes.ray.so/?version=1&name=Sabino+Day&author=Colton+Marshall&authorUsername=cdmarshall&colors=%23fbf6ec%2C%23fbf6ec%2C%230f1612%2C%23b85a3e%2C%23b58235%2C%23a8492c%2C%239b5626%2C%238f6320%2C%232f4a3a%2C%232f4459%2C%23756b81%2C%237c4e5e&appearance=light&addToRaycast=)
or [Sabino Night](https://themes.ray.so/?version=1&name=Sabino+Night&author=Colton+Marshall&authorUsername=cdmarshall&colors=%2314201a%2C%2314201a%2C%23f1eadb%2C%23d4a24c%2C%23d4a24c%2C%23d88068%2C%23de9459%2C%23d4a24c%2C%236b8772%2C%2393aac0%2C%23a99cae%2C%23c08f9b&appearance=dark&addToRaycast=).
Each opens Theme Explorer; press Add to Raycast. Custom themes need Raycast Pro.

The same two themes are in `raycast/` as JSON, which is what Raycast's right-click
"Copy as JSON" produces, for keeping them under version control or hand-editing.

Set one per mode under Settings › General › Appearance, so Raycast moves between
Day and Night with the system.

## Notes

ANSI needs magenta and cyan, which the brand palette does not carry. Both are mixed
from clay and dusk, and from saguaro and dusk, so they stay in the same dusty family.
Obsidian additionally needs an orange, for callouts and canvas; it is mixed from clay
and gold the same way. Raycast needs a purple on top of that, one part clay to two
parts dusk, which lands it cooler than the magenta without leaving the family.

Every normal slot clears 4.5:1 against its own background; bright slots clear 3:1 for
large glyphs and box drawing. In Obsidian, where links are running body text rather
than chrome, they take the normal clay instead of the brighter accent so they clear
4.5:1 too. The accent still fills buttons, badges, and the marker on the active note.

## License

GPL-3.0-or-later. See [LICENSE](LICENSE).

"Sabino" and "Catalina Automation" are trademarks of Catalina Automation LLC and
aren't covered by the GPL: modified versions need a different name. See
[NOTICE](NOTICE).
