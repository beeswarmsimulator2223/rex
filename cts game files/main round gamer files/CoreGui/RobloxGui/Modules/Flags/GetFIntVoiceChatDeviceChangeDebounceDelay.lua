-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFIntVoiceChatDeviceChangeDebounceDelay
-- Decompile time: 0.25 ms

game:DefineFastInt("VoiceChatDeviceChangeDebounceDelay", 0.5)
return function() -- Line: 2
    return game:GetFastInt("VoiceChatDeviceChangeDebounceDelay")
end