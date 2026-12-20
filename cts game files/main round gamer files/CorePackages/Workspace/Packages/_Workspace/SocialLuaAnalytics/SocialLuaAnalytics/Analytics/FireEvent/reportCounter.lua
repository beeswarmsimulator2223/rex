-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.FireEvent.reportCounter
-- Decompile time: 2.22 ms

require(script.Parent.Parent.Types)
return function(a1) -- Line: 3; types: a1: table
    return function(a1_2) -- Line: 4; upvalues: a1 (val)
        a1:reportCounter(a1_2.name, a1_2.count or 1)
        return a1_2
    end
end