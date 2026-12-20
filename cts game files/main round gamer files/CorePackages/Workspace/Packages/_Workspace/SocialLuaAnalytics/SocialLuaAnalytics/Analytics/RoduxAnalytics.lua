-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.RoduxAnalytics
-- Decompile time: 0.87 ms

local Actions = require(script.Actions)
local Selectors = require(script.Selectors)
local Reducers = require(script.Reducers)

require(script.AnalyticsTypes)

return {
    config = function(a1) -- Line: 7; upvalues: Reducers (val), Actions (val), Selectors (val)
        return {
            installReducer = function() -- Line: 9; upvalues: Reducers (upval), a1 (val)
                return Reducers(a1)
            end,
            Actions = Actions(a1),
            Selectors = Selectors(a1),
        }
    end,
}