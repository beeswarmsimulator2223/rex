-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserRelationshipModals.UserRelationshipModals.Analytics.TelemetryActionList
-- Decompile time: 6.38 ms

local Parent = (script:FindFirstAncestor("UserRelationshipModals")).Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local SupportedTelemetryBackends = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends
local EventTypes = SocialLuaAnalytics.Analytics.Enums.EventTypes
local Contexts = SocialLuaAnalytics.Analytics.Enums.Contexts
local EventNames = require(script.Parent.EventNames)
local v1 = {
    defaults = {
        links = "",
        throttlingThousandths = game:DefineFastInt("UserRelationshipModalsAnalyticsThrottlingThousandths", 10000),
    },
}
v1[EventNames.ModalSeen] = {
    description = "Userrelationshipsmodal was opened",
    lastUpdated = {26, 4, 16},
    backendsList = {
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 24; upvalues: EventTypes (val)
                return EventTypes.UserSeen
            end,
            staticCustomFields = {eventContext = Contexts.UserRelationshipModals, placeId = game.PlaceId},
        },
    },
}
v1[EventNames.ModalClosed] = {
    description = "User-relationship-modal was closed without changing the user relationship",
    lastUpdated = {26, 4, 16},
    backendsList = {
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 43; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                btn = "Close",
                eventContext = Contexts.UserRelationshipModals,
                placeId = game.PlaceId,
            },
        },
    },
}
v1[EventNames.CreateActionPressed] = {
    description = "User pressed on the create action button on a user-relationship-modal",
    lastUpdated = {26, 4, 16},
    backendsList = {
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 63; upvalues: EventTypes (val)
                return EventTypes.ButtonClick
            end,
            staticCustomFields = {
                btn = "Create",
                eventContext = Contexts.UserRelationshipModals,
                placeId = game.PlaceId,
            },
        },
    },
}

return v1