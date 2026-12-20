-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialBlockingModal.SocialBlockingModal.Analytics.TelemetryActionList
-- Decompile time: 2.57 ms

local Parent = (script:FindFirstAncestor("SocialBlockingModal")).Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local SupportedTelemetryBackends = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends
local EventTypes = SocialLuaAnalytics.Analytics.Enums.EventTypes
local Contexts = SocialLuaAnalytics.Analytics.Enums.Contexts
local EventNames = require(script.Parent.EventNames)
local v1 = {
    defaults = {
        links = "",
        throttlingThousandths = game:DefineFastInt("SocialBlockingModalAnalyticsThrottlingThousandths", 10000),
    },
}
v1[EventNames.SocialBlockingModalSeen] = {
    description = "Social blocking modal mounted",
    lastUpdated = {25, 6, 25},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 22; upvalues: EventTypes (val)
                return EventTypes.UserSeen
            end,
            staticCustomFields = {eventContext = Contexts.SocialBlockingModal},
        },
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
    },
}
v1[EventNames.SocialBlockingModalBlockPressed] = {
    description = "Social blocking modal block button pressed",
    lastUpdated = {25, 6, 25},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 40; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {btn = "Block", eventContext = Contexts.SocialBlockingModal},
        },
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
    },
}
v1[EventNames.SocialBlockingModalBlockAndReportPressed] = {
    description = "Social blocking modal block and report button pressed",
    lastUpdated = {25, 6, 25},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 59; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {btn = "BlockAndReport", eventContext = Contexts.SocialBlockingModal},
        },
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
    },
}
v1[EventNames.SocialBlockingModalCancelPressed] = {
    description = "Social blocking modal cancel button pressed",
    lastUpdated = {25, 6, 25},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 78; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {btn = "Cancel", eventContext = Contexts.SocialBlockingModal},
        },
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
    },
}

return v1