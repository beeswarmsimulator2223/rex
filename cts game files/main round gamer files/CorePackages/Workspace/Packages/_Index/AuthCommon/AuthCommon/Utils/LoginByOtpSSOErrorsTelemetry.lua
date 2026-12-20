-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.LoginByOtpSSOErrorsTelemetry
-- Decompile time: 0.56 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)

game:DefineFastInt("LoginByOtpSSOErrorsThrottleHundrethsPercent", 0)

return {
    eventName = "LoginByOtpSSOErrors",
    description = "Report LoginByOtp SSO error codes to Points with document name \"loginbyotpssoerrors\"",
    backends = {LoggingProtocol.TelemetryBackends.Points},
    throttlingPercentage = game:GetFastInt("LoginByOtpSSOErrorsThrottleHundrethsPercent"),
    lastUpdated = {26, 10, 20},
}