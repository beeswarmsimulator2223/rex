-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.FireEvent.getEventInfo
-- Decompile time: 0.63 ms

require(script.Parent.Parent.Types)
return function(a1) -- Line: 3
    return function(a1_2, a2) -- Line: 4; upvalues: a1 (val)
        local v1 = a1[a1_2]
        assert(v1, "Invalid eventName used: " .. (tostring(a1_2)) .. " called")

        return v1, a2
    end
end