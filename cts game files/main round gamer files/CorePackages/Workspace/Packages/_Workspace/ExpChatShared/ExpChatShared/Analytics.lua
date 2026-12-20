-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Analytics
-- Decompile time: 14.18 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local TelemetryService = game:GetService("TelemetryService")
local TextChatService = game:GetService("TextChatService")
local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Parent = ExpChatShared.Parent
local Dictionary = require(Parent.llama).Dictionary
local u34 = (require(ExpChatShared.Logger)):new("ExpChat/" .. script.Name)
local u35 = {}
local u36 = RbxAnalyticsService

local function withDefaultArgs(a1) -- Line: 17; upvalues: Dictionary (val)
    return Dictionary.join(
        a1,
        {gameId = tostring(game.GameId), placeId = tostring(game.PlaceId)}
    )
end

local function setRbxEventStream(a1, a2, a3, a4)
    -- Line: 24
    -- upvalues: u36 (ref), u34 (val), withDefaultArgs (val)
    -- types: a1: string, a2: string, a3: string
    if u36 then
        u34:debug("Event: {}", a3)

        u36:SetRBXEventStream(
            a1,
            a2,
            a3,
            (withDefaultArgs(
                a4 or {}
            ))
        )
    end
end

local function sendEventDeferred(a1, a2, a3, a4)
    -- Line: 31
    -- upvalues: u36 (ref), u34 (val), withDefaultArgs (val)
    -- types: a1: string, a2: string, a3: string
    if u36 then
        u34:debug("SendEventDeferred: {}", a3)

        u36:SendEventDeferred(
            a1,
            a2,
            a3,
            (withDefaultArgs(
                a4 or {}
            ))
        )
    end
end

function u35.with(a1) -- Line: 38; upvalues: u36 (ref), RbxAnalyticsService (val)
    u36 = a1 or RbxAnalyticsService
end

function u35.FireRccAnalyticsWithEventName(a1, a2) -- Line: 42; upvalues: setRbxEventStream (val); types: a1: string
    setRbxEventStream("rcc", "experienceChat", a1, a2)
end

function u35.FireClientAnalyticsWithEventName(a1, a2)
    -- Line: 46
    -- upvalues: setRbxEventStream (val)
    -- types: a1: string
    setRbxEventStream("client", "experienceChat", a1, a2)
end

function u35.reportHistoryReplayed(a1, a2, a3)
    -- Line: 50
    -- upvalues: u35 (val)
    -- types: a1: number, a2: number, a3: number
    u35.FireClientAnalyticsWithEventName(
        "HistoryReplayed",
        {receivedCount = a1, keptCount = a2, latencyMs = a3}
    )
end

function u35.reportCounter(a1, a2) -- Line: 58; upvalues: u36 (ref), u34 (val); types: a1: string, a2: number?
    if u36 then
        u34:debug("Counter: {}", a1)
        u36:ReportCounter(a1, a2 or 1)
    end
end

u35.ExpChatChatEnabledUserCountFetchConfig = {
    eventName = "ExpChatChatEnabledUserCountFetch",
    description = "Counts successful and failed attempts to fetch the local chat-enabled system message user count.",
    links = "",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {2026, 7, 22},
}

function u35.reportChatEnabledUserCountFetchResult(a1)
    -- Line: 73
    -- upvalues: TelemetryService (val), u35 (val)
    -- types: a1: boolean
    TelemetryService:LogCounter(
        u35.ExpChatChatEnabledUserCountFetchConfig,
        {customFields = {result = if not a1 then "failure" else "success"}},
        1
    )
end

function u35.FireRccAnalyticsDeferred(a1, a2) -- Line: 81; upvalues: sendEventDeferred (val); types: a1: string
    sendEventDeferred("RCC", "experienceChat", a1, a2)
end

function u35.TelemetryLogEvent(a1, a2, a3, a4)
    -- Line: 85
    -- upvalues: TelemetryService (val)
    -- types: a1: table, a2: table, a3: table?, a4: table?
    TelemetryService:LogEvent(
        a2,
        {customFields = a3, standardizedFields = a4}
    )
end

u35.DefaultStandardizedFields = {
    Enum.TelemetryStandardizedField.AddOsInfo,
    Enum.TelemetryStandardizedField.AddSessionInfo,
    Enum.TelemetryStandardizedField.AddUniverseId,
    Enum.TelemetryStandardizedField.AddPlaceId,
}

function u35.reportTextChatCommandClientSent(a1, a2)
    -- Line: 100
    -- upvalues: TextChatService (val)
    -- types: a1: table, a2: string
    TextChatService:SendTextChatCommandClientSent(a2)

    a1.FireClientAnalyticsWithEventName(
        "CommandSent",
        {commandName = a2}
    )
end

u35.RewriteDropdownToggledConfig = {
    eventName = "RewriteDropdownToggled",
    description = "When a user activates the AI rewrite dropdown toggle on a rewritten chat message.",
    links = "",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("ExpChatRewriteDropdownToggledThrottlePerMyriad", 10000),
    lastUpdated = {26, 4, 21},
}
u35.ExpChatGlobalChatTabClickedConfig = {
    eventName = "ExpChatGlobalChatTabClicked",
    description = "When a user selects the Global channel tab in the experience chat channel bar.",
    links = "",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("ExpChatGlobalChatTabClickedThrottlePerMyriad", 0),
    lastUpdated = {26, 5, 13},
}
u35.ExpChatTabClickedConfig = {
    eventName = "ExpChatTabClicked",
    description = "When a user clicks any tab in the experience chat channel bar.",
    links = "https://roblox.atlassian.net/wiki/spaces/SOCIAL/pages/4777640083/Friends+Chat+In+Exp+Tech+Spec#Experience-Chat-Tab-Events-Proposal",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("ExpChatTabClickedThrottlePerMyriad", 10000),
    lastUpdated = {26, 8, 12},
}
u35.ExpChatTabImpressionConfig = {
    eventName = "ExpChatTabImpression",
    description = "When an experience chat tab is rendered or a tracked field (index, overflow, visibility, badge count) changes.",
    links = "https://roblox.atlassian.net/wiki/spaces/SOCIAL/pages/4777640083/Friends+Chat+In+Exp+Tech+Spec#Experience-Chat-Tab-Events-Proposal",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("ExpChatTabImpressionThrottlePerMyriad", 10000),
    lastUpdated = {26, 7, 27},
}
u35.ExpChatPresetActionConfig = {
    eventName = "ExpChatPresetAction",
    description = "When a user interacts with the preset chat UI.",
    links = "https://roblox.atlassian.net/browse/EXPCHAT-1243",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("ExpChatPresetActionThrottlePerMyriad", 10000),
    lastUpdated = {26, 6, 1},
}
u35.ExpChatTabStabilizedConfig = {
    eventName = "ExpChatTabStabilized",
    description = "Once per play session, when the selected chat tab stabilizes after join or the sticky tab time limit runs out. Logs the intended tab and the stabilized tab.",
    links = "https://docs.google.com/document/d/1cme2Fmmf7CM1A8MuOnsnsErn_MSlWCuGy8-1RgZYmds/edit?tab=t.ctakky1uch8n#heading=h.lkwbj74uj15v",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("ExpChatTabStabilizedThrottlePerMyriad", 10000),
    lastUpdated = {26, 11, 13},
}

return u35