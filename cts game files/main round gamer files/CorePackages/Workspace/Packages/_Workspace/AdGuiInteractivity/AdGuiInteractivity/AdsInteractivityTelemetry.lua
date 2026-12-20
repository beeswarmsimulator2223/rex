-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdGuiInteractivity.AdGuiInteractivity.AdsInteractivityTelemetry
-- Decompile time: 3.25 ms

local Parent = script.Parent.Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local default = LoggingProtocol.default
local u7 = {
    eventName = "AdMenuEvent",
    description = "        This event is fired when a user interacts with the ad menu.\n    ",
    links = "https://roblox.atlassian.net/browse/ADS-6383",
}
u7.backends = {LoggingProtocol.TelemetryBackends.Counter}
u7.lastUpdated = {24, 10, 29}
local u15 = {
    eventName = "WhyThisAdEvent",
    description = "        This event is fired when a user interacts with the \"Why this ad?\" button.\n    ",
    links = "https://roblox.atlassian.net/browse/ADS-6383",
}
u15.backends = {LoggingProtocol.TelemetryBackends.Counter}
u15.lastUpdated = {24, 10, 29}
local u23 = {
    eventName = "ReportAdEvent",
    description = "        This event is fired when a user interacts with the \"Report this ad\" button.\n    ",
    links = "https://roblox.atlassian.net/browse/ADS-6383",
}
u23.backends = {LoggingProtocol.TelemetryBackends.Counter}
u23.lastUpdated = {24, 10, 29}
local u31 = {
    eventName = "ImmersiveBrandedAdButtonClickEvent",
    description = "This event is fired when a user clicks one of the immersive branded ad buttons (disclosure, \"Why this ad?\", or \"Report this ad\").",
    links = "",
}
u31.backends = {LoggingProtocol.TelemetryBackends.Counter}
u31.lastUpdated = {26, 3, 11}
local u39 = {
    eventName = "ImmersiveBrandedAdLinkingFailedEvent",
    description = "This event is fired when a user tries to click one of the immersive branded ad menu/dialog links, but LinkingProtocol fails.",
    links = "",
}
u39.backends = {LoggingProtocol.TelemetryBackends.Counter}
u39.lastUpdated = {26, 3, 24}

return {
    logAdMenuEvent = function(a1) -- Line: 72; upvalues: default (val), u7 (val); types: a1: string
        default:logRobloxTelemetryCounter(
            u7,
            1,
            {state = a1}
        )
    end,
    logWhyThisAdEvent = function() -- Line: 78; upvalues: default (val), u15 (val)
        default:logRobloxTelemetryCounter(u15, 1)
    end,
    logReportAdEvent = function(a1) -- Line: 88; upvalues: default (val), u23 (val); types: a1: string
        default:logRobloxTelemetryCounter(
            u23,
            1,
            {state = a1}
        )
    end,
    logImmersiveBrandedAdButtonClickCounter = function(a1) -- Line: 94; upvalues: default (val), u31 (val); types: a1: string
        default:logRobloxTelemetryCounter(
            u31,
            1,
            {buttonName = a1}
        )
    end,
    logImmersiveBrandedAdLinkingFailedCounter = function(a1) -- Line: 102; upvalues: default (val), u39 (val); types: a1: string
        default:logRobloxTelemetryCounter(
            u39,
            1,
            {linkName = a1}
        )
    end,
}