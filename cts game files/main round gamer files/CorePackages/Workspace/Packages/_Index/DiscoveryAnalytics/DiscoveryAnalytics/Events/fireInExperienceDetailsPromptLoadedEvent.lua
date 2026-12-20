-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.fireInExperienceDetailsPromptLoadedEvent
-- Decompile time: 1.10 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagLuaAppIedpSendPoints = require(Parent.SharedFlags).FFlagLuaAppIedpSendPoints
local v1 = game:DefineFastInt("InExperienceDetailsPromptLoadedHundredthsPercent", 0)
local u45 = t.strictInterface({
    targetUniverseId = t.string,
    gameInfoRetrievalStatus = t.string,
    playabilityRetrievalStatus = t.string,
    targetRootPlaceId = t.optional(t.number),
    isPlayable = t.optional(t.boolean),
    playabilityStatus = t.optional(t.string),
    gameInfoErrorType = t.optional(t.string),
})
local u46 = {
    eventName = "inExperienceDetailsPromptLoaded",
    description = "Fires when the in-experience details prompt gameInfo and playability are loaded",
    backends = if not FFlagLuaAppIedpSendPoints then {"EventIngest"} else {"EventIngest", "Points"},
    throttlingPercentage = v1,
}
u46.lastUpdated = if not FFlagLuaAppIedpSendPoints then {25, 11, 11} else {25, 11, 19}

return function(a1)
    -- Line: 30
    -- upvalues: u45 (val), DiscoveryEventErrorLogger (val), TelemetryService (val), u46 (val)
    local v1, v2 = u45(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("InExperienceDetailsPromptLoadedInvalidInterface", v2)
    end

    TelemetryService:LogEvent(
        u46,
        {
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddUniverseId,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
            customFields = a1,
        }
    )
end