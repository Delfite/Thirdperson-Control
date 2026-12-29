# Thirdperson Control Plugin for SourceMod (TF2)
A plugin written in Sourcepawn for the game Team Fortress 2. Allows players to swap between first and thirdperson during gameplay through the use of chat commands.

# Features
*User Commands*: Players can toggle views with commands like !tp, !thirdperson, !fp, and !firstperson.

*No Hacks Required*: Players can toggle perspectives regardless of if `sv_cheats` is set to 1 or 0.

*Persistent Preferences*: Utilizes SourceMod's clientprefs system to remember each player's preferred view mode across sessions.

*Automatic View Application*: Applies the chosen view mode upon player spawn and when they join the server.

*Localization Support*: Includes multilingual support through `thirdperson.phrases.txt`.

## What This Fork Changes
*Improved Ease Of Use*: Players only need to use one of the available commands to swap perspectives, rather than needing to use !tp and !fp separately. Eg: Using !tp or !fp twice functions the same as if you had used one and then the other.

*Accounts For Toggle Binds*: Players who use custom toggle keybinds to manage swapping between third/firstperson on a single key are automatically accounted for, meaning no matter what command their client remembers last on their keybind order, the plugin will toggle their view regardless.

*Refactored Codebase*: Optimized to cut down on unnecessary code.

# Dependencies
- `clientprefs.smx` - Included with SourceMod itself, enabled by default.

# Installation
1. Download and extract the latest `Thirdperson-Control.zip` from the [Releases](https://github.com/Delfite/Thirdperson-Control/releases) section.
2. Place `thirdperson.smx` into your server's `..\addons\sourcemod\plugins` directory.
3. Place `thirdperson.phrases.txt` into your server's `..\addons\sourcemod\translations` directory.
4. Restart your server, or run `sm plugins load thirdperson` in your server's console to load the plugin.
5. If you've done everything correctly, your server's console should say: `[SM] Plugin Thirdperson Control loaded successfully.`

# Credits
Maintainers: [Delfite](https://github.com/Delfite)

Helpers: [Bradasparky](https://github.com/Bradasparky)

Creator: [HimeKometa](https://github.com/HimeKometa)