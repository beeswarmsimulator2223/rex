-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.InputDebug.InputDebugApi
-- Decompile time: 0.91 ms

require(script.Parent.InputDebugUtils)

local InputDebugService = game:GetService("InputDebugService")

return {
    setMonitoringEnabled = function(a1) -- Line: 27; upvalues: InputDebugService (val); types: a1: boolean
        InputDebugService:SetDeviceMonitoringEnabled(a1)
    end,
    getDevices = function() -- Line: 31; upvalues: InputDebugService (val)
        return InputDebugService:GetDevices()
    end,
    getStates = function() -- Line: 35; upvalues: InputDebugService (val)
        return InputDebugService:GetDeviceStates()
    end,
}