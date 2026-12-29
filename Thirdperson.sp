#include <sdktools>
#include <clientprefs>

bool g_bThirdPerson[MAXPLAYERS + 1];
Handle g_hCookieTP;

#define PLUGIN_NAME        "Thirdperson Control"
#define PLUGIN_AUTHOR      "Delfite, Kometa"
#define PLUGIN_VERSION     "2.1.0"
#define PLUGIN_URL         "https://github.com/Delfite/Thirdperson-Control"
#define PLUGIN_DESCRIPTION "Allows clients to toggle thirdperson without requiring the use of sv_cheats."

public Plugin myinfo =
{
	name        = PLUGIN_NAME,
	author      = PLUGIN_AUTHOR,
	description = PLUGIN_DESCRIPTION,
	version     = PLUGIN_VERSION,
	url         = PLUGIN_URL
};

public void OnPluginStart()
{
    RegConsoleCmd("sm_tp", Command_TP);
    RegConsoleCmd("sm_thirdperson", Command_TP);
    RegConsoleCmd("sm_fp", Command_TP);
    RegConsoleCmd("sm_firstperson", Command_TP);

    HookEvent("player_spawn", Event_PlayerSpawn, EventHookMode_Post);

    LoadTranslations("thirdperson.phrases");

    g_hCookieTP = RegClientCookie("tp_toggle", "Thirdperson toggle state", CookieAccess_Protected);

    for (int i = 1; i <= MaxClients; i++)
    {
        if (IsClientInGame(i) && AreClientCookiesCached(i) && !IsFakeClient(i))
            OnClientCookiesCached(i);
    }
}

public void OnClientCookiesCached(int client)
{
    // PrintToServer("%s", "Client Cookies Cached.");
    g_bThirdPerson[client] = false;
    LoadThirdPersonState(client);
}

void LoadThirdPersonState(int client)
{
    char sValue[4];
    GetClientCookie(client, g_hCookieTP, sValue, sizeof(sValue));

    if (!StrEqual(sValue, "1"))
        g_bThirdPerson[client] = false;
    else
        g_bThirdPerson[client] = true;

    ApplyView(client);
}

Action Command_TP(int client, int args)
{
    if (client == 0)
        return Plugin_Handled;

    if (g_bThirdPerson[client] == true)
    {
        g_bThirdPerson[client] = false;
        SetClientCookie(client, g_hCookieTP, "0");
        PrintToChat(client, "%t", "ThirdpersonDisabled");
    }
    else
    {
        g_bThirdPerson[client] = true;
        SetClientCookie(client, g_hCookieTP, "1");
        PrintToChat(client, "%t", "ThirdpersonEnabled");
    }

    ApplyView(client);
    return Plugin_Handled;
}

void ApplyView(int client)
{
    if (!IsClientInGame(client))
        return;

    SetEntProp(client, Prop_Send, "m_nForceTauntCam", g_bThirdPerson[client] ? 1 : 0);
    // PrintToServer("%s", "View applied.");
}

void NextFrame_ApplyView(int userid)
{
    int client = GetClientOfUserId(userid);
    if (client == 0)
        return;

    if (!IsClientInGame(client))
        return;

    SetEntProp(client, Prop_Send, "m_nForceTauntCam", g_bThirdPerson[client] ? 1 : 0);
    // PrintToServer("%s", "NextFrame View applied.");
}

public void Event_PlayerSpawn(Event event, const char[] name, bool dontBroadcast)
{
    // PrintToServer("%s", "Player spawned.");
    int userid = GetEventInt(event, "userid");
    RequestFrame(NextFrame_ApplyView, userid);
}