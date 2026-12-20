-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Analytics.TelemetryActionList
-- Decompile time: 1.69 ms

local EditProfileBackground = script:FindFirstAncestor("EditProfileBackground")
local EventNames = require(script.Parent.Enums.EventNames)
local Parent = EditProfileBackground.Parent
local SupportedTelemetryBackends = require(Parent.SocialLuaAnalytics).Analytics.Enums.SupportedTelemetryBackends
local v1 = {
    defaults = {
        links = "",
        throttlingThousandths = game:DefineFastInt("EditProfileBackgroundAnalyticsThrottlingThousandths", 1000),
    },
}
v1[EventNames.EditProfileBackgroundOpened] = {
    description = "Edit Profile Background Page Opened",
    lastUpdated = {25, 7, 30},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.EditProfileBackgroundLoadingStage] = {
    description = "Edit Profile Background Loading Stage",
    lastUpdated = {25, 7, 30},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryStat,
            dynamicCustomFields = {
                status = function(a1) -- Line: 29
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.BackgroundSelected] = {
    description = "Background Selected",
    lastUpdated = {25, 7, 30},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                backgroundId = function(a1) -- Line: 43
                    return a1
                end,
            },
        },
    },
}
v1[EventNames.EditProfileBackgroundFailure] = {
    description = "Edit Profile Background Failure",
    lastUpdated = {25, 8, 4},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {
                errorType = function(a1) -- Line: 57
                    return a1
                end,
                errorCode = function(a1) -- Line: 60
                    return a1
                end,
            },
        },
    },
}

return v1