-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFIntLuaAppThrottleRefreshPlayabilityIntervalSeconds
-- Decompile time: 1.31 ms

game:DefineFastInt("LuaAppThrottleRefreshPlayabilityIntervalSeconds", 1800)
return function() -- Line: 3
    return game:GetFastInt("LuaAppThrottleRefreshPlayabilityIntervalSeconds")
end