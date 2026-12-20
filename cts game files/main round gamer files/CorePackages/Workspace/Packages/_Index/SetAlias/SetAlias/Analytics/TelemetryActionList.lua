-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SetAlias.SetAlias.Analytics.TelemetryActionList
-- Decompile time: 0.91 ms

local SetAlias = script:FindFirstAncestor("SetAlias")
local EventNames = require(script.Parent.Enums.EventNames)
local Parent = SetAlias.Parent
local SupportedTelemetryBackends = (require(Parent.SocialLuaAnalytics)).Analytics.Enums.SupportedTelemetryBackends
local v1 = {
    defaults = {
        links = "",
        throttlingThousandths = game:DefineFastInt("SetAliasAnalyticsThrottlingThousandths", 1000),
    },
}
v1[EventNames.CustomizeNameLoadingStage] = {
    description = "Set Alias View Opened",
    lastUpdated = {24, 6, 10},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryStat,
            dynamicCustomFields = {
                status = function(a1) -- Line: 20
                    return a1
                end,
            },
        },
    },
}

return v1