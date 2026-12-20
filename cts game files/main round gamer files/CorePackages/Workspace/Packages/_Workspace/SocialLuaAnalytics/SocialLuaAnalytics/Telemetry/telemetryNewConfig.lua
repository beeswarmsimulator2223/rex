-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Telemetry.telemetryNewConfig
-- Decompile time: 2.36 ms

local SocialLuaAnalytics = script:FindFirstAncestor("SocialLuaAnalytics")
local Parent = SocialLuaAnalytics.Parent
local Cryo = require(Parent.Cryo)

require(SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends)

local formatEventStreamFields = require(SocialLuaAnalytics.Telemetry.formatEventStreamFields)
require(SocialLuaAnalytics.Analytics.Enums.Contexts)

return function(a1) -- Line: 25; upvalues: Cryo (val), formatEventStreamFields (val); types: a1: table
    return {
        name = a1.name,
        description = a1.description,
        eventStreamCtx = a1.eventStreamCtx,
        lastUpdated = a1.lastUpdated,
        backendsList = Cryo.List.map(
            a1.backendsList,
            function(a1) -- Line: 31; upvalues: formatEventStreamFields (upval), Cryo (upval)
                if a1.type == "EventIngest" then
                    return Cryo.Dictionary.join(
                        a1,
                        {
                            format = function(...) -- Line: 34; upvalues: a1 (val), formatEventStreamFields (upval)
                                return formatEventStreamFields((a1.format(...)))
                            end,
                        }
                    )
                end

                return a1
            end
        ),
        throttlingThousandths = a1.throttlingThousandths,
    }
end