-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFIntThrottleInviteSendEndpointDelay
-- Decompile time: 0.22 ms

game:DefineFastInt("LuaAppThrottleInviteSendEndpointDelay", 0.5)
return function() -- Line: 3
    return game:GetFastInt("LuaAppThrottleInviteSendEndpointDelay")
end