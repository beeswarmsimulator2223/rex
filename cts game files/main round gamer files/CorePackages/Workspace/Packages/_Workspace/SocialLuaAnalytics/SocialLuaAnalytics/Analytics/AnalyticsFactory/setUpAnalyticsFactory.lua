-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.AnalyticsFactory.setUpAnalyticsFactory
-- Decompile time: 3.39 ms

local Parent = (script:FindFirstAncestor("SocialLuaAnalytics")).Parent
local Cryo = require(Parent.Cryo)
local AnalyticsFactory = require(script.Parent.AnalyticsFactory)

require(script.Parent.Parent.Types)

return function(a1) -- Line: 29; upvalues: Cryo (val), AnalyticsFactory (val); types: a1: table
    return function(a1_2)
        -- Line: 30
        -- upvalues: Cryo (upval), a1 (val), AnalyticsFactory (upval)
        -- types: a1_2: table?
        return AnalyticsFactory(
            Cryo.Dictionary.join(
                a1,
                {
                    infoForAllEvents = Cryo.Dictionary.join(
                        a1.staticInfoForAllEvents or {},
                        a1_2 and a1_2.infoForAllEvents or {}
                    ),
                }
            )
        )
    end
end