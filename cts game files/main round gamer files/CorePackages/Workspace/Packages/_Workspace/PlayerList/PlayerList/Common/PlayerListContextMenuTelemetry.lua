-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.PlayerListContextMenuTelemetry
-- Decompile time: 2.13 ms

local TelemetryService = game:GetService("TelemetryService")
local v1 = game:DefineFastInt("PlayerListContextMenuTelemetryThrottleHundredthsPercent", 10000)

require(script.Parent.PlayerListContextMenuTelemetryAction)

local v2 = {2026, 8, 4}
local u20 = {
    eventName = "coreui_playerlist_context_menu_action",
    description = "Fired when the PlayerList contextual menu is opened, closed, or an action row is activated.",
    backends = {"EventIngest"},
    throttlingPercentage = v1,
    lastUpdated = v2,
}
local u23 = {
    eventName = "coreui_playerlist_context_menu_action",
    description = "Counter for PlayerList contextual menu open / close / action activations.",
    backends = {"RobloxTelemetryCounter"},
    throttlingPercentage = v1,
    lastUpdated = v2,
}

return {
    logAction = function(a1, a2) -- Line: 43; upvalues: TelemetryService (ref), u20 (val), u23 (val); types: a2: table?
        local v1 = {
            Enum.TelemetryStandardizedField.AddPlaceId,
            Enum.TelemetryStandardizedField.AddUniverseId,
            Enum.TelemetryStandardizedField.AddSessionInfo,
            Enum.TelemetryStandardizedField.AddPlaySessionId,
        }
        local v2 = {action = a1}

        if a2 ~= nil then
            if a2.isSelf ~= nil then
                v2.is_self = tostring(a2.isSelf)
            end

            if a2.friendStatus ~= nil then
                v2.friend_status = a2.friendStatus
            end
        end

        local v3 = {standardizedFields = v1, customFields = v2}
        TelemetryService:LogEvent(u20, v3)
        TelemetryService:LogCounter(u23, v3, 1)
    end,
    _setServicesForTesting = function(a1) -- Line: 70; upvalues: TelemetryService (ref)
        TelemetryService = a1
    end,
}