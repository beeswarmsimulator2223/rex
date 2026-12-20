-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.GetFFlagDevConsoleVoiceDebugPlayerVisible
-- Decompile time: 0.42 ms

local GetFFlagVoiceDebugConsoleV2 = require(script.Parent.VoiceDebug.GetFFlagVoiceDebugConsoleV2)
game:DefineFastFlag("DevConsoleVoiceDebugPlayerVisible", false)

return function() -- Line: 5; upvalues: GetFFlagVoiceDebugConsoleV2 (val)
    return game:GetFastFlag("DevConsoleVoiceDebugPlayerVisible") and GetFFlagVoiceDebugConsoleV2()
end