-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.LoginByUsernameSSOErrorsTelemetry
-- Decompile time: 0.57 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)

game:DefineFastInt("LoginByUsernameSSOErrorsThrottleHundrethsPercent", 0)

return {
    eventName = "LoginByUsernameSSOErrors",
    description = "Report LoginByUsernameSSO Error codes to Points with document name \"loginbyusernamessoerrors\"",
    backends = {LoggingProtocol.TelemetryBackends.Points},
    throttlingPercentage = game:GetFastInt("LoginByUsernameSSOErrorsThrottleHundrethsPercent"),
    lastUpdated = {24, 5, 3},
}