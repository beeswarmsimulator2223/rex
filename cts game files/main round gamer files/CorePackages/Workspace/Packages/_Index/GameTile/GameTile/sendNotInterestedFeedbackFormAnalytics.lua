-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.sendNotInterestedFeedbackFormAnalytics
-- Decompile time: 1.86 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("GameTile").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local v1 = game:DefineFastInt("NotInterestedFeedbackFormActionThrottleHundredthsPercent", 0)
local u31 = t.strictInterface({
    universeId = t.string,
    sortId = t.optional(t.string),
    actionType = t.string,
})
local u32 = {
    eventName = "notInterestedFeedbackFormAction",
    description = "User has taken an action with the Not Interested Feedback Form",
    backends = {"EventIngest"},
    throttlingPercentage = v1,
}
u32.lastUpdated = {25, 10, 22}

return function(a1, a2)
    -- Line: 27
    -- upvalues: DiscoveryEventErrorLogger (val), u31 (val), TelemetryService (val), u32 (val)
    -- types: a2: string
    if not a2 then
        DiscoveryEventErrorLogger.reportError("NotInterestedFeedbackFormActionInvalidInterface", "event is missing context")
    end

    local v1, v2 = u31(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("NotInterestedFeedbackFormActionInvalidInterface", v2)
    end

    TelemetryService:LogEvent(
        u32,
        {
            eventContext = a2,
            standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
            customFields = a1,
        }
    )
end