-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.GetFFlagVoiceDebugConsoleV2
-- Decompile time: 0.53 ms

local VoiceDebugConsoleV2TestOverride = require(script.Parent.VoiceDebugConsoleV2TestOverride)
local Constants = require(script.Parent.Parent.Parent.Constants)

return function() -- Line: 8; upvalues: VoiceDebugConsoleV2TestOverride (val), Constants (val)
    local v1 = VoiceDebugConsoleV2TestOverride.get()

    if v1 ~= nil then
        return v1
    end

    return game:GetEngineFeature(Constants.EngineFeature.VoiceChatDevConsoleTab2)
end