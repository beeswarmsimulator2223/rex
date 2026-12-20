-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AggregatedData
-- Decompile time: 0.85 ms

local u0 = {}
u0.__index = u0

function u0.new() -- Line: 4; upvalues: u0 (val)
    local v1 = {}
    setmetatable(v1, u0)

    return v1
end

local function isRbxAssetId(a1) -- Line: 10; types: a1: string
    return a1:find("rbxassetid://")
end

function u0.addPlay(a1, a2, a3, a4) -- Line: 14; types: a1: table, a2: string, a3: number, a4: number
    if not a2:find("rbxassetid://") then
        return
    end

    local v1 = a2:sub(14)

    if a1[v1] == nil then
        a1[v1] = {playtime = a3, loopcount = a4}
        return
    end

    local v2 = a1[v1]
    v2.playtime = v2.playtime + a3
    v2 = a1[v1]
    v2.loopcount = v2.loopcount + a4
end

return u0