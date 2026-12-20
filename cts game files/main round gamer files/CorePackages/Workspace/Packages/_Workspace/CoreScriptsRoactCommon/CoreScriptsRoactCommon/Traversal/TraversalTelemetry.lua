-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon.Traversal.TraversalTelemetry
-- Decompile time: 4.08 ms

local TelemetryService = game:GetService("TelemetryService")
local v1 = game:DefineFastInt("TraversalTelemetryThrottleHundrethsPercent", 0)
local u11 = {
    BackButtonActions = {
        eventName = "coreui_inexp_back_button_actions",
        description = "Event fired every time the User engages with Traversal Back Button",
        links = "https://github.rbx.com/Roblox/proto-schemas/pull/8339",
        backends = {"EventIngest"},
        throttlingPercentage = v1,
        lastUpdated = {22, 10, 25},
    },
}
u11.HistoryMenuButtonActions = {
    eventName = "coreui_inexp_history_chevron_clicks",
    description = "Event fired every time the User engages with Traversal History Menu Button",
    links = "https://github.rbx.com/Roblox/proto-schemas/pull/8339",
    backends = {"EventIngest"},
    throttlingPercentage = v1,
    lastUpdated = {22, 10, 25},
}
u11.HistoryMenuItemClick = {
    eventName = "coreui_inexp_history_dropdown_clicks",
    description = "Event fired every time the User engages with Traversal History Menu Items",
    links = "https://github.rbx.com/Roblox/proto-schemas/pull/8339",
    backends = {"EventIngest"},
    throttlingPercentage = v1,
    lastUpdated = {22, 10, 25},
}
u11.HistoryMenuHistoryClick = {
    eventName = "coreui_inexp_history_landing_entrypoint_clicks",
    description = "Event fired every time the User engages with Traversal History Menu's History Item",
    links = "https://github.rbx.com/Roblox/proto-schemas/pull/8339",
    backends = {"EventIngest"},
    throttlingPercentage = v1,
    lastUpdated = {22, 10, 25},
}
u11.HistoryPageBackButtonClick = {
    eventName = "coreui_inexp_history_back_clicks",
    description = "Event fired every time the User engages with Traversal History Page's Back Button",
    links = "https://github.rbx.com/Roblox/proto-schemas/pull/8339",
    backends = {"EventIngest"},
    throttlingPercentage = v1,
    lastUpdated = {22, 10, 25},
}
u11.HistoryPageExperienceTileClick = {
    eventName = "coreui_inexp_history_landing_tiles_clicks",
    description = "Event fired every time the User engages with Traversal History Page Tiles",
    links = "https://github.rbx.com/Roblox/proto-schemas/pull/8339",
    backends = {"EventIngest"},
    throttlingPercentage = v1,
    lastUpdated = {22, 10, 25},
}
u11.TeleportConfirmationActions = {
    eventName = "coreui_inexp_history_leave_page_actions",
    description = "Event fired every time the User engages with Traversal History Leave Confirmation",
    links = "https://github.rbx.com/Roblox/proto-schemas/pull/8339",
    backends = {"EventIngest"},
    throttlingPercentage = v1,
    lastUpdated = {22, 10, 25},
}
local u61 = {
    Enum.TelemetryStandardizedField.AddPlaceId,
    Enum.TelemetryStandardizedField.AddUniverseId,
    Enum.TelemetryStandardizedField.AddPlaySessionId,
}
local v2 = {}
v2.__index = v2

function v2.sendBackButtonActionEvent(a1)
    -- Line: 140
    -- upvalues: TelemetryService (val), u11 (val), u61 (val)
    -- types: a1: table
    TelemetryService:LogEvent(
        u11.BackButtonActions,
        {standardizedFields = u61, customFields = a1}
    )
end

function v2.sendHistoryMenuButtonActionEvent(a1)
    -- Line: 147
    -- upvalues: TelemetryService (val), u11 (val), u61 (val)
    -- types: a1: table
    TelemetryService:LogEvent(
        u11.HistoryMenuButtonActions,
        {standardizedFields = u61, customFields = a1}
    )
end

function v2.sendHistoryMenuItemClick(a1)
    -- Line: 154
    -- upvalues: TelemetryService (val), u11 (val), u61 (val)
    -- types: a1: table
    TelemetryService:LogEvent(
        u11.HistoryMenuItemClick,
        {standardizedFields = u61, customFields = a1}
    )
end

function v2.sendHistoryMenuHistoryClick(a1)
    -- Line: 161
    -- upvalues: TelemetryService (val), u11 (val), u61 (val)
    -- types: a1: table
    TelemetryService:LogEvent(
        u11.HistoryMenuHistoryClick,
        {standardizedFields = u61, customFields = a1}
    )
end

function v2.sendHistoryPageBackButtonClick(a1)
    -- Line: 168
    -- upvalues: TelemetryService (val), u11 (val), u61 (val)
    -- types: a1: table
    TelemetryService:LogEvent(
        u11.HistoryPageBackButtonClick,
        {standardizedFields = u61, customFields = a1}
    )
end

function v2.sendHistoryPageExperienceTileClick(a1)
    -- Line: 175
    -- upvalues: TelemetryService (val), u11 (val), u61 (val)
    -- types: a1: table
    TelemetryService:LogEvent(
        u11.HistoryPageExperienceTileClick,
        {standardizedFields = u61, customFields = a1}
    )
end

function v2.sendTeleportConfirmationActions(a1)
    -- Line: 182
    -- upvalues: TelemetryService (val), u11 (val), u61 (val)
    -- types: a1: table
    TelemetryService:LogEvent(
        u11.TeleportConfirmationActions,
        {standardizedFields = u61, customFields = a1}
    )
end

return v2