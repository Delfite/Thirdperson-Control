# Thirdperson Control Plugin for SourceMod (TF2)
A plugin written in Sourcepawn for the game Team Fortress 2. Allows players to swap between first and thirdperson during gameplay through the use of chat commands.

# Features
*User Commands*: Players can toggle views with commands like !tp, !thirdperson, !fp, and !firstperson.

*No Cheats Required*: Players can toggle perspectives regardless of if `sv_cheats` is set to 1 or 0.

*Persistent Preferences*: Utilizes clientprefs to remember each player's preferred view mode across sessions.

*Automatic View Application*: Applies the chosen view mode upon player spawn and when they join the server.

*Viewmodel Management*: Disables the viewmodel in third-person mode for a cleaner visual experience.

*Chat Integration*: Supports both chat and console command inputs for toggling views.

*Localization Support*: Includes multilingual support through thirdperson.phrases.

## Added Since 1.0.0
*Improved Ease Of Use*: Players only need to use one of the available commands to swap perspectives, rather than needing to use !tp and !fp separately. Eg: Using !tp or !fp twice functions the same as if you had used one and then the other.

*Accounts For Toggle Binds*: Players who use custom toggle keybinds to manage swapping between third/firstperson on a single key are automatically accounted for, meaning no matter what command their client remembers last on their keybind order, the plugin will toggle their view regardless.

# Dependencies
- `clientprefs.smx` - Included with SourceMod itself, enabled by default.

# Installation
1. Download the latest version from the [Releases](https://github.com/Delfite/Thirdperson-Control/releases) section.
2. Extract the provided archive.
3. Place `thirdperson.smx` into your server's `..\addons\sourcemod\plugins` directory.
4. Place `thirdperson.phrases.txt` into your server's `..\addons\sourcemod\translations` directory.
5. Restart your server, or run `sm plugins reload thirdperson` in your server's console to load the plugin.
6. If you've done everything correctly, your server's console should say: `[SM] Plugin Thirdperson Control reloaded successfully.`

# Credits
Maintainers: [Delfite](https://github.com/Delfite)

Creator: [HimeKometa](https://github.com/HimeKometa)