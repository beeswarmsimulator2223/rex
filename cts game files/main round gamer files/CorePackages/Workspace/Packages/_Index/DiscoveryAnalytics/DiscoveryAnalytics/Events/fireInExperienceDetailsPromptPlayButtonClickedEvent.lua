-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.fireInExperienceDetailsPromptPlayButtonClickedEvent
-- Decompile time: 1.84 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagLuaAppIedpSendPoints = require(Parent.SharedFlags).FFlagLuaAppIedpSendPoints
local v1 = game:DefineFastInt("InExperienceDetailsPromptPlayClickedHundredthsPercent", 0)
local u37 = t.strictInterface({
    targetUniverseId = t.string,
    targetRootPlaceId = t.optional(t.number),
    playabilityRetrievalStatus = t.optional(t.string),
})
local u38 = {
    eventName = "inExperienceDetailsPromptPlayButtonClicked",
    description = "Fires when the play button is clicked in the in-experience details prompt",
    backends = if not FFlagLuaAppIedpSendPoints then {"EventIngest"} else {"EventIngest", "Points"},
    throttlingPercentage = v1,
}
u38.lastUpdated = if not FFlagLuaAppIedpSendPoints then {25, 11, 11} else {25, 11, 19}

return function(a1)
    -- Line: 26
    -- upvalues: u37 (val), DiscoveryEventErrorLogger (val), TelemetryService (val), u38 (val)
    local v1, v2 = u37(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("InExperienceDetailsPromptPlayClickedInvalidInterface", v2)
    end

    TelemetryService:LogEvent(
        u38,
        {
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddUniverseId,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
            customFields = a1,
        }
    )
end