-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InteractionFeedback.InteractionFeedback.sendHapticAnalytics
-- Decompile time: 1.75 ms

local TelemetryService = game:GetService("TelemetryService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Parent = script:FindFirstAncestor("InteractionFeedback").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local u29 = game:DefineFastInt("HapticTriggerAttemptThrottleHundredthsPercent", 0)
local u35 = t.interface({hapticType = t.string, contextKey = t.string, interactionType = t.string})

return function(a1, a2)
    -- Line: 20
    -- upvalues: DiscoveryEventErrorLogger (val), u35 (val), u29 (val), UserGameSettings (val), TelemetryService (val)
    -- types: a2: string
    if not a2 then
        DiscoveryEventErrorLogger.reportError("HapticTriggerAttemptInvalidInterface", "event is missing context")
    end

    local v1, v2 = u35(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("HapticTriggerAttemptInvalidInterface", v2)
    end

    local v3 = {
        Enum.TelemetryStandardizedField.AddOsInfo,
        Enum.TelemetryStandardizedField.AddSessionInfo,
    }
    local HapticStrength = UserGameSettings.HapticStrength
    a1.hapticEnabledByUser = HapticStrength > 0
    a1.hapticStrength = HapticStrength

    TelemetryService:LogEvent(
        {
            eventName = "hapticTriggerAttempt",
            description = "User has taken an action that may have triggered haptic feedback",
            backends = {"EventIngest"},
            throttlingPercentage = u29,
            lastUpdated = {25, 10, 21},
        },
        {eventContext = a2, standardizedFields = v3, customFields = a1}
    )
end