-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.RoduxAnalytics.Reducers
-- Decompile time: 1.05 ms

local Parent_3 = script.Parent.Parent.Parent
local Rodux = (require(Parent_3.dependencies)).Rodux

require(script.Parent.AnalyticsTypes)

local bySessionKey = require(script.bySessionKey)

return function(a1) -- Line: 8; upvalues: Rodux (val), bySessionKey (val)
    return Rodux.combineReducers({bySessionKey = bySessionKey(a1)})
end