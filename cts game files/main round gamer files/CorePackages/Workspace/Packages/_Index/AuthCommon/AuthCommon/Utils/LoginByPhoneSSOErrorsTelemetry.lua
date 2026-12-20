-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.LoginByPhoneSSOErrorsTelemetry
-- Decompile time: 0.84 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)

game:DefineFastInt("LoginByPhoneSSOErrorsThrottleHundrethsPercent", 0)

return {
    eventName = "LoginByPhoneSSOErrors",
    description = "Report LoginByPhoneSSO Error codes to Points with document name \"loginbyphonessoerrors\"",
    backends = {LoggingProtocol.TelemetryBackends.Points},
    throttlingPercentage = game:GetFastInt("LoginByPhoneSSOErrorsThrottleHundrethsPercent"),
    lastUpdated = {26, 10, 5},
}