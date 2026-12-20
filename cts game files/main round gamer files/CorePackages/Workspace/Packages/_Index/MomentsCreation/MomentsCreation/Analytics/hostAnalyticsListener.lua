-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Analytics.hostAnalyticsListener
-- Decompile time: 0.53 ms

local u0 = nil
return {
    register = function(a1) -- Line: 11; upvalues: u0 (ref); types: a1: function
        u0 = a1
        return function() -- Line: 13; upvalues: u0 (upval), a1 (val)
            if u0 == a1 then
                u0 = nil
            end
        end
    end,
    get = function() -- Line: 20; upvalues: u0 (ref)
        return u0
    end,
}