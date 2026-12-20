-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.fireInExperienceDetailsPromptOpenedEvent
-- Decompile time: 1.30 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagLuaAppIedpSendPoints = require(Parent.SharedFlags).FFlagLuaAppIedpSendPoints
local v1 = game:DefineFastInt("InExperienceDetailsPromptOpenedHundredthsPercent", 0)
local u31 = t.strictInterface({targetUniverseId = t.string})
local u32 = {
    eventName = "inExperienceDetailsPromptOpened",
    description = "Fires when the in-experience details prompt is opened",
    backends = if not FFlagLuaAppIedpSendPoints then {"EventIngest"} else {"EventIngest", "Points"},
    throttlingPercentage = v1,
}
u32.lastUpdated = if not FFlagLuaAppIedpSendPoints then {25, 11, 11} else {25, 11, 19}

return function(a1)
    -- Line: 24
    -- upvalues: u31 (val), DiscoveryEventErrorLogger (val), TelemetryService (val), u32 (val)
    local v1, v2 = u31(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("InExperienceDetailsPromptOpenedInvalidInterface", v2)
    end

    TelemetryService:LogEvent(
        u32,
        {
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddUniverseId,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
            customFields = a1,
        }
    )
end