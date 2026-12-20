-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.RoduxAnalytics.Selectors.getSessionIdByKey
-- Decompile time: 0.85 ms

local Parent_4 = script.Parent.Parent.Parent.Parent
local Parent_6 = script.Parent.Parent

require(Parent_6.AnalyticsTypes)

local getDeepValue = require(Parent_4.Utils.getDeepValue)

return function(a1) -- Line: 7; upvalues: getDeepValue (val)
    local keyPath = a1.keyPath
    return function(a1) -- Line: 9; upvalues: getDeepValue (upval), keyPath (val)
        return function(a1_2) -- Line: 10; upvalues: getDeepValue (upval), a1 (val), keyPath (upval)
            return getDeepValue(a1, string.format("%s.bySessionKey.%s", keyPath, a1_2))
        end
    end
end