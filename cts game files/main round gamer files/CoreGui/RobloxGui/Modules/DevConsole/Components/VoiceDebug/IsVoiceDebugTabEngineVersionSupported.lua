-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.IsVoiceDebugTabEngineVersionSupported
-- Decompile time: 1.16 ms

local RunService = game:GetService("RunService")
local u10 = game:DefineFastInt("VoiceDebugTabMinEngineVersion", 0)

return {
    isEngineVersionAtLeast = function(a1, a2) -- Line: 5; types: a1: string, a2: number
        if a2 <= 0 then
            return true
        end

        local v1 = tonumber((string.match(a1, "%.(%d+)%.")))
        local v2 = false

        if v1 ~= nil then
            v2 = a2 <= v1
        end

        return v2
    end,
    get = function() -- Line: 15; upvalues: RunService (val), u10 (val)
        local RobloxVersion = RunService:GetRobloxVersion()

        if u10 <= 0 then
            return true
        end

        local v1 = tonumber((string.match(RobloxVersion, "%.(%d+)%.")))
        local v2 = false

        if v1 ~= nil then
            v2 = u10 <= v1
        end

        return v2
    end,
}