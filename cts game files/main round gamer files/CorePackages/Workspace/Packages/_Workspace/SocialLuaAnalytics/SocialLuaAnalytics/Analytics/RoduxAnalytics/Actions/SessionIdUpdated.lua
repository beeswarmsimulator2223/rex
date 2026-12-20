-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.RoduxAnalytics.Actions.SessionIdUpdated
-- Decompile time: 0.72 ms

local Parent_4 = script.Parent.Parent.Parent.Parent
local dependencies = require(Parent_4.dependencies)

require(script.Parent.Parent.AnalyticsTypes)

return dependencies.Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 7
        return {payload = a1}
    end
)