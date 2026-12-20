-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredTilesTelemetry.SponsoredTilesTelemetry.Events.adClickout
-- Decompile time: 2.00 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("SponsoredTilesTelemetry").Parent
local getPlatformTarget = require(Parent.Analytics).getPlatformTarget
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local u28 = {
    eventName = "adClickout",
    description = "Fires when the user activates a sponsored ad clickout CTA",
    links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/ads/ads_clickout_event.proto",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("LuaAppAdClickoutEventThrottlingHundredthsPercent", 10000),
}
u28.lastUpdated = {26, 10, 19}
local u40 = t.strictInterface({encryptedTrackingData = t.string, tileType = t.string, clickoutUrl = t.string})

return function(a1, a2, a3)
    -- Line: 27
    -- upvalues: u40 (val), DiscoveryEventErrorLogger (val), TelemetryService (val), u28 (val), getPlatformTarget (val)
    -- types: a1: string, a2: string, a3: string
    local v1 = {encryptedTrackingData = a1, tileType = a2, clickoutUrl = a3}
    local v2, v3 = u40(v1)

    if not v2 then
        DiscoveryEventErrorLogger.reportError("AdClickoutInvalidInterface", v3)
    end

    TelemetryService:LogEvent(
        u28,
        {
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddSessionInfo,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
            customFields = v1,
            legacyOverrideTargetForEventIngest = getPlatformTarget(),
        }
    )
end