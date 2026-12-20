-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.FireEvent.optionallyLog
-- Decompile time: 1.27 ms

require(script.Parent.Parent.Types)
return function(a1, a2) -- Line: 3; types: a2: function
    return function(a1_2) -- Line: 4; upvalues: a1 (val), a2 (val); types: a1_2: userdata
        if a1 then
            a1:info((a2(a1_2)))
        end

        return a1_2
    end
end