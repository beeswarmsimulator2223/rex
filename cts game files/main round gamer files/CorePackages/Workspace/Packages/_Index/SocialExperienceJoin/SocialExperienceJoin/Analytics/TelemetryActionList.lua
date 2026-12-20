-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialExperienceJoin.SocialExperienceJoin.Analytics.TelemetryActionList
-- Decompile time: 4.09 ms

local Parent = script:FindFirstAncestor("SocialExperienceJoin").Parent
local SupportedTelemetryBackends = require(Parent.SocialLuaAnalytics).Analytics.Enums.SupportedTelemetryBackends
local FFlagJoinabilityCTARefactor = (require(Parent.SharedFlags)).FFlagJoinabilityCTARefactor
local EventNames = require(script.Parent.EventNames)
local v1 = {
    defaults = {
        links = "",
        throttlingThousandths = game:DefineFastInt("SocialExperienceJoinAnalyticsThrottlingThousandths", 1000),
    },
}
local JoinExperience = EventNames.JoinExperience
v1[JoinExperience] = {
    description = "Experience launch attempt from another user's presence; followUser differentiates Join from Play.",
    lastUpdated = {26, 10, 5},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                status = function(a1) -- Line: 21
                    return a1
                end,
                followUser = if not FFlagJoinabilityCTARefactor then
                    nil
                else
                    function(a1) -- Line: 25
                        return a1
                    end,
            },
        },
    },
}
v1[EventNames.PurchaseExperienceAttempt] = {
    description = "Purchase Experience Attempt Status after requesting",
    lastUpdated = {24, 7, 17},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                status = function(a1) -- Line: 40
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.PurchaseExperience] = {
    description = "Purchase Experience Button click",
    lastUpdated = {24, 7, 17},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.CancelPurchaseExperience] = {
    description = "Cancel Purchase Experience Attempt from other user",
    lastUpdated = {24, 7, 17},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.UnableToJoinViewDetails] = {
    description = "Unable to Join Experience View Details",
    lastUpdated = {24, 7, 17},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.UnableToJoinCancel] = {
    description = "Unable to Join Experience Cancel",
    lastUpdated = {24, 7, 17},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}

return v1