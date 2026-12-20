-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Telemetry.createTelemetryEmitter
-- Decompile time: 0.94 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local LoggingProtocol = require(Parent.LoggingProtocol)
local Logger = require(script.Parent.Logger)

return function(a1)
    -- Line: 8
    -- upvalues: SocialLuaAnalytics (val), LoggingProtocol (val), Logger (val)
    -- types: a1: function
    return SocialLuaAnalytics.Telemetry.createEmitter({
        shouldUseTelemetryService = true,
        telemetryImpl = LoggingProtocol.default,
        loggerImpl = Logger,
        defaultTelemetryConfig = {throttlingThousandths = 10000, links = "example.com"},
        getSharedInfo = a1,
    })
end