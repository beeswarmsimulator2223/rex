-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Mocks.MockAvatarChatService
-- Decompile time: 0.68 ms

local u0 = {}
u0.__index = u0

function u0.new(a1, a2, a3, a4) -- Line: 4; upvalues: u0 (val)
    return (setmetatable(
        {
            IsEnabled = a1,
            EnableVoice = a2,
            GetPropertyChangedSignal = a3,
            GetClientFeaturesAsync = a4,
        },
        u0
    ))
end

return u0