-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.nextWrappedInteger
-- Decompile time: 0.78 ms

return function(a1) -- Line: 6; types: a1: number
    local v1 = a1 + 1

    if v1 >= 9007199254740992 then
        return 0
    end

    return v1
end