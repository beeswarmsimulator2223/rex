-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.Release.ThrottleUserId
-- Decompile time: 0.96 ms

return function(a1, a2) -- Line: 2
    assert(type(a1) == "number", "throttle must be a number")
    assert(type(a2) == "number", "userId must be a number")

    return a2 % 100 + 1 <= a1
end