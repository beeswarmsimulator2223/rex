-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Store.LastDeferredSingleItemStore
-- Decompile time: 0.50 ms

local u0 = nil
return {
    setSnapshot = function(a1) -- Line: 10; upvalues: u0 (ref); types: a1: table
        u0 = a1
    end,
    getSnapshot = function() -- Line: 14; upvalues: u0 (ref)
        return u0
    end,
    clearSnapshot = function() -- Line: 18; upvalues: u0 (ref)
        u0 = nil
    end,
}