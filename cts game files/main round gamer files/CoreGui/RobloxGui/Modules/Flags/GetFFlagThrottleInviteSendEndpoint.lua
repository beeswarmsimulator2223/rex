-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagThrottleInviteSendEndpoint
-- Decompile time: 0.23 ms

game:DefineFastFlag("LuaAppThrottleInviteSendEndpoint", false)
return function() -- Line: 3
    return game:GetFastFlag("LuaAppThrottleInviteSendEndpoint")
end