-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.RoduxAnalytics.Selectors
-- Decompile time: 0.86 ms

require(script.Parent.AnalyticsTypes)

local getSessionIdByKey = require(script.getSessionIdByKey)

return function(a1) -- Line: 4; upvalues: getSessionIdByKey (val)
    return {getSessionIdByKey = getSessionIdByKey(a1)}
end