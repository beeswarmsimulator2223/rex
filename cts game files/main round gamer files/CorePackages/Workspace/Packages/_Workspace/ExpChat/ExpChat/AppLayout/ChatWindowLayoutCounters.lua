-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.AppLayout.ChatWindowLayoutCounters
-- Decompile time: 2.13 ms

local TelemetryService = game:GetService("TelemetryService")
local u5 = {
    eventName = "ExpChatWindowLayoutApplied",
    description = "The chat window layout was picked, once on join and then each time a different rule is picked. customFields: layout (the rule name, or none).",
    links = "",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {2026, 11, 20},
}
local u12 = {
    eventName = "ExpChatWindowLayoutFailed",
    description = "Part of a layout rule threw: a matcher or isActive (the rule was skipped) or applyLayout (the chat fell back to the defaults), once per rule and stage per session. customFields: layout (the rule name), stage (match/isActive/applyLayout).",
    links = "",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {2026, 11, 20},
}

local function logCounter(a1, a2) -- Line: 29; upvalues: TelemetryService (val); types: a1: table, a2: table
    TelemetryService:LogCounter(
        a1,
        {customFields = a2},
        1
    )
end

return {
    reportApplied = function(a1) -- Line: 35; upvalues: u5 (val), TelemetryService (val); types: a1: string
        TelemetryService:LogCounter(
            u5,
            {customFields = {layout = a1}},
            1
        )
    end,
    reportFailed = function(a1, a2) -- Line: 39; upvalues: u12 (val), TelemetryService (val); types: a1: string, a2: string
        TelemetryService:LogCounter(
            u12,
            {customFields = {layout = a1, stage = a2}},
            1
        )
    end,
}