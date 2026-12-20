-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.LoginByEmailSSOErrorsTelemetry
-- Decompile time: 0.54 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)

game:DefineFastInt("LoginByEmailSSOErrorsThrottleHundrethsPercent", 0)

return {
    eventName = "LoginByEmailSSOErrors",
    description = "Report LoginByEmail SSO error codes to Points with document name \"loginbyemailssoerrors\"",
    backends = {LoggingProtocol.TelemetryBackends.Points},
    throttlingPercentage = game:GetFastInt("LoginByEmailSSOErrorsThrottleHundrethsPercent"),
    lastUpdated = {26, 10, 5},
}