-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFIntPlayerViewRemoteEventTimeout
-- Decompile time: 0.28 ms

game:DefineFastInt("PlayerViewRemoteEventTimeout", 5)
return function() -- Line: 3
    return game:GetFastInt("PlayerViewRemoteEventTimeout")
end