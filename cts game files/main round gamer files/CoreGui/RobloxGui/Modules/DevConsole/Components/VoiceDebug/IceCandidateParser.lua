-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.IceCandidateParser
-- Decompile time: 1.08 ms

local u0 = {}
return function(a1) -- Line: 10; upvalues: u0 (val); types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        local v1 = {}

        for i in string.gmatch(a1, "%S+") do
            table.insert(v1, i)
        end

        local v2 = nil

        for j, k in v1 do
            if k == "typ" then
                v2 = v1[j + 1]
                break
            end
        end

        if v2 == nil then
            return u0
        end

        return {candidateType = v2, protocol = v1[3], priority = v1[4], component = v1[2]}
    end

    return u0
end