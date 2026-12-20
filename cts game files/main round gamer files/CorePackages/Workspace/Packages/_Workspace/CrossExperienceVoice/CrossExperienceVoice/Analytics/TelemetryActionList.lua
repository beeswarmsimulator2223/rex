-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Analytics.TelemetryActionList
-- Decompile time: 3.64 ms

local Parent = (script:FindFirstAncestor("CrossExperienceVoice")).Parent
local SupportedTelemetryBackends = require(Parent.SocialLuaAnalytics).Analytics.Enums.SupportedTelemetryBackends
local EventNames = require(script.Parent.EventNames)
local v1 = {
    defaults = {
        links = "",
        throttlingThousandths = game:DefineFastInt("PartyVoiceTelemetryThrottlingThousandths", 1000),
    },
}
v1[EventNames.PartyVoiceStateChanged] = {
    description = "Event when a user transitions state during a party voice session",
    lastUpdated = {24, 12, 8},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                status = function(a1) -- Line: 21
                    return a1
                end,
                previousStatus = function(a1) -- Line: 24
                    return a1
                end,
                detail = function(a1) -- Line: 27
                    return a1
                end,
                activeDm = function(a1) -- Line: 30
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.PartyVoiceConnectedParticipantsOnJoin] = {
    description = "Event when a user successfully connects to a party voice channel",
    lastUpdated = {24, 11, 30},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                numberActive = function(a1) -- Line: 44
                    return a1
                end,
                activeDm = function(a1) -- Line: 47
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.PartyVoiceJoinFailure] = {
    description = "Event when a user attempts to connect to party voice and results in failure",
    lastUpdated = {25, 3, 12},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                errorMessage = function(a1) -- Line: 61
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.PartyVoiceJoinAttempt] = {
    description = "Event when a user attempts to connect to party voice",
    lastUpdated = {24, 12, 8},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                activeDm = function(a1) -- Line: 75
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.PartyVoiceUnmuteParticipant] = {
    description = "Event when a user unmutes a participant in party voice",
    lastUpdated = {25, 3, 30},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.PartyVoiceMuteParticipant] = {
    description = "Event when a user mutes a participant in party voice",
    lastUpdated = {25, 3, 30},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.PartyVoiceBlockParticipant] = {
    description = "Event when a user blocks a participant in party voice",
    lastUpdated = {25, 3, 30},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.PartyVoiceUnblockParticipant] = {
    description = "Event when a user unblocks a participant in party voice",
    lastUpdated = {25, 3, 30},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}

return v1