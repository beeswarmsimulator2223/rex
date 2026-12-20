-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.VoiceDebugConsoleV2TestOverride
-- Decompile time: 0.30 ms

local u0 = nil
return {
    get = function() -- Line: 9; upvalues: u0 (ref)
        return u0
    end,
    setForTesting = function(a1) -- Line: 13; upvalues: u0 (ref); types: a1: boolean?
        local v1 = u0
        u0 = a1

        return v1
    end,
}