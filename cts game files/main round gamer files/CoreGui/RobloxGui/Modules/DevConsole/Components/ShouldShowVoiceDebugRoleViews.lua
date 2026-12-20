-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ShouldShowVoiceDebugRoleViews
-- Decompile time: 0.32 ms

local GetFFlagDevConsoleVoiceDebugPlayerVisible = require(script.Parent.GetFFlagDevConsoleVoiceDebugPlayerVisible)
local GetFFlagDevConsoleVoiceDebugRoleSwitcher = require(script.Parent.GetFFlagDevConsoleVoiceDebugRoleSwitcher)

return function()
    -- Line: 4
    -- upvalues: GetFFlagDevConsoleVoiceDebugPlayerVisible (val), GetFFlagDevConsoleVoiceDebugRoleSwitcher (val)
    return GetFFlagDevConsoleVoiceDebugPlayerVisible() or GetFFlagDevConsoleVoiceDebugRoleSwitcher()
end