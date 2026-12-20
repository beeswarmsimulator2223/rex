-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.StickyTabs.StickyTabCounters
-- Decompile time: 3.17 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local TelemetryService = game:GetService("TelemetryService")
local FriendsChatTabName = require(Parent.FriendsChat.FriendsChatTabName)
local u15 = {
    eventName = "ExpChatStickyTabStarted",
    description = "The sticky tab observer started, once per join. customFields: tab (the saved tab's category, or none), has_restorable_tab.",
    links = "",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {2026, 11, 12},
}
local u22 = {
    eventName = "ExpChatStickyTabRestored",
    description = "The pending sticky tab was resolved. customFields: tab, outcome (switched/already_on_tab/other_tab_pinned/too_late/developer_default/tab_removed).",
    links = "",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {2026, 11, 12},
}

local function logCounter(a1, a2) -- Line: 59; upvalues: TelemetryService (val); types: a1: table, a2: table
    TelemetryService:LogCounter(
        a1,
        {customFields = a2},
        1
    )
end

return {
    getTabCategory = function(a1) -- Line: 41; upvalues: FriendsChatTabName (val); types: a1: string
        if a1 == "RBXGeneral" then
            return "general"
        end

        if a1 == "RBXGlobal" then
            return "global"
        end

        if a1 == FriendsChatTabName then
            return "friends"
        end

        if string.sub(a1, 1, 7) == "RBXTeam" then
            return "team"
        end

        if string.sub(a1, 1, 11) == "RBXWhisper:" then
            return "whisper"
        end

        if string.sub(a1, 1, 3) == "RBX" then
            return "other"
        end

        return "developer"
    end,
    reportStarted = function(a1, a2)
        -- Line: 67
        -- upvalues: u15 (val), FriendsChatTabName (val), TelemetryService (val)
        -- types: a1: string?, a2: boolean
        TelemetryService:LogCounter(
            u15,
            {
                customFields = {
                    tab = if not a1 then
                        "none"
                    else
                        if a1 ~= "RBXGeneral" then
                            if a1 ~= "RBXGlobal" then
                                if a1 ~= FriendsChatTabName then
                                    if string.sub(a1, 1, 7) ~= "RBXTeam" then
                                        if string.sub(a1, 1, 11) ~= "RBXWhisper:" then
                                            if string.sub(a1, 1, 3) ~= "RBX" then "developer" else "other"
                                        else
                                            "whisper"
                                    else
                                        "team"
                                else
                                    "friends"
                            else
                                "global"
                        else
                            "general",
                    has_restorable_tab = tostring(a2),
                },
            },
            1
        )
    end,
    reportRestored = function(a1, a2)
        -- Line: 74
        -- upvalues: u22 (val), FriendsChatTabName (val), TelemetryService (val)
        -- types: a1: string, a2: string
        TelemetryService:LogCounter(
            u22,
            {
                customFields = {
                    tab = if a1 ~= "RBXGeneral" then
                        if a1 ~= "RBXGlobal" then
                            if a1 ~= FriendsChatTabName then
                                if string.sub(a1, 1, 7) ~= "RBXTeam" then
                                    if string.sub(a1, 1, 11) ~= "RBXWhisper:" then
                                        if string.sub(a1, 1, 3) ~= "RBX" then "developer" else "other"
                                    else
                                        "whisper"
                                else
                                    "team"
                            else
                                "friends"
                        else
                            "global"
                    else
                        "general",
                    outcome = a2,
                },
            },
            1
        )
    end,
}