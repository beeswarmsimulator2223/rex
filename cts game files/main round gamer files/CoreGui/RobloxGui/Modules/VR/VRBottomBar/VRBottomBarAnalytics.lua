-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VR.VRBottomBar.VRBottomBarAnalytics
-- Decompile time: 0.97 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local TelemetryService = game:GetService("TelemetryService")
local EngineFeature = game:GetEngineFeature("TelemetryServicePlaySessionInfoEnabled")

return {
    sendEventToTelemetryV2 = function(a1)
        -- Line: 12
        -- upvalues: EngineFeature (val), RbxAnalyticsService (val), TelemetryService (val)
        -- types: a1: table
        local v1 = {
            eventName = "coreui_vr_bottom_bar_action",
            description = "Event fired from the client every time VRBottomBar buttons are clicked",
            links = "https://github.rbx.com/Roblox/proto-schemas/pull/5803",
            backends = {"EventIngest"},
            throttlingPercentage = game:DefineFastInt("VRBottomBarActionEventThrottleHunderedthsPercent", 0),
            lastUpdated = {2025, 5, 12},
        }
        local v2 = {
            Enum.TelemetryStandardizedField.AddPlaceId,
            Enum.TelemetryStandardizedField.AddUniverseId,
            Enum.TelemetryStandardizedField.AddSessionInfo,
        }
        local v3 = {
            integration_id = a1.integrationId,
            is_toggle_on = tostring(a1.isToggleOn),
            source = a1.source,
        }

        if not EngineFeature then
            v3.playsessionid = RbxAnalyticsService:GetPlaySessionId()
        else
            table.insert(v2, Enum.TelemetryStandardizedField.AddPlaySessionId)
        end

        TelemetryService:LogEvent(
            v1,
            {standardizedFields = v2, customFields = v3}
        )
    end,
}