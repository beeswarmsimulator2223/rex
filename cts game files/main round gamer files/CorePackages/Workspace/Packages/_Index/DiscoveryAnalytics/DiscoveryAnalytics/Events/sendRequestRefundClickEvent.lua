-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.sendRequestRefundClickEvent
-- Decompile time: 2.31 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local v1 = game:DefineFastInt("RequestRefundClickThrottleHundredthsPercent", 0)
local u27 = t.strictInterface({placeId = t.string})
local u28 = {eventName = "requestRefundClick", backends = {"EventIngest"}, throttlingPercentage = v1}
u28.lastUpdated = {26, 4, 24}

return function(a1, a2)
    -- Line: 23
    -- upvalues: DiscoveryEventErrorLogger (val), u27 (val), TelemetryService (val), u28 (val)
    if type(a2) ~= "string" or a2 == "" then
        DiscoveryEventErrorLogger.reportError("RequestRefundClickInvalidInterface", (("string eventContext expected, got %* with value %*"):format(type(a2), (tostring(a2)))))
    end

    local v1, v2 = u27(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("RequestRefundClickInvalidInterface", v2)
    end

    TelemetryService:LogEvent(
        u28,
        {
            eventContext = a2,
            standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
            customFields = a1,
        }
    )
end