-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Analytics.FireEvent.getEventInfo
-- Decompile time: 0.82 ms

require(script.Parent.Types)
return function(a1) -- Line: 4
    return function(a1_2) -- Line: 5; upvalues: a1 (val)
        local v1 = a1[a1_2]
        assert(v1, "Invalid eventName used: " .. (tostring(a1_2)) .. " called")

        return v1
    end
end