-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.LuauHeap.requestLuauHeapSnapshot
-- Decompile time: 0.63 ms

local HeapProfilerService = game:GetService("HeapProfilerService")
local Players = game:GetService("Players")

return function(a1) -- Line: 5; upvalues: HeapProfilerService (val), Players (val); types: a1: boolean
    if a1 then
        return HeapProfilerService:ClientRequestDataAsync(Players.LocalPlayer)
    end

    return HeapProfilerService:ServerRequestDataAsync()
end