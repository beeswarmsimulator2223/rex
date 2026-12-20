-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.GetFFlagDevConsoleVoiceDebugRoleSwitcher
-- Decompile time: 0.46 ms

local GetFFlagVoiceDebugConsoleV2 = require(script.Parent.VoiceDebug.GetFFlagVoiceDebugConsoleV2)
game:DefineFastFlag("DevConsoleVoiceDebugRoleSwitcher", false)

return function() -- Line: 5; upvalues: GetFFlagVoiceDebugConsoleV2 (val)
    return game:GetFastFlag("DevConsoleVoiceDebugRoleSwitcher") and GetFFlagVoiceDebugConsoleV2()
end