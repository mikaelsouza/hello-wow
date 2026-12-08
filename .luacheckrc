std = "lua51"
max_line_length = 120

not_globals = {
    "io",
    "os",
    "package",
    "require",
    "dofile",
    "loadfile",
    "module",
    "debug",
}

globals = {
    "SlashCmdList",
    "SLASH_HELLOWOW1",
    "SLASH_HELLOWOW2",
}

read_globals = {
    -- WoW Lua 5.1 extensions and helpers
    "bit",
    "wipe",
    "tinsert",
    "tremove",
    "strsplit",
    "strtrim",
    "strjoin",
    "strconcat",
    "format",
    "strmatch",
    "strfind",
    "strgsub",
    "strsub",
    "strlower",
    "strupper",
    "strlen",
    "date",
    "time",
    "difftime",
    "Mixin",
    "CreateFromMixins",
    "CopyTable",
    "DevTools_Dump",

    -- Core frames, combat lockdown, hooking, and modern namespaces
    "CreateFrame",
    "UIParent",
    "DEFAULT_CHAT_FRAME",
    "InCombatLockdown",
    "hooksecurefunc",
    "securecall",
    "securecallfunction",
    "issecure",
    "issecurevariable",
    "geterrorhandler",
    "GetTime",
    "GetBuildInfo",
    "C_AddOns",
    "C_Timer",
    "C_CVar",
    "Enum",

    -- Secret Values helpers (Midnight 12.0+ / Forever)
    "issecretvalue",
    "issecrettable",
    "canaccessvalue",
    "canaccesstable",
    "canaccesssecrets",
    "scrubsecretvalues",
}
