-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Util.decodeMomentsUsage
-- Decompile time: 1.68 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
require(DataHydration.Moments.MomentsStoreTypes)

local function toNumber(a1, a2) -- Line: 16; types: a2: number
    if type(a1) == "number" then
        return a1
    end

    return a2
end

return function(a1) -- Line: 20
    local v1, v2
    local limitSeconds = (if type(a1) ~= "table" then {} else a1).limitSeconds
    local v3 = if type(limitSeconds) ~= "number" then -1 else limitSeconds
    local usedSeconds = v1.usedSeconds
    local v4 = if type(usedSeconds) ~= "number" then 0 else usedSeconds

    if not (v3 < 0) then
        local remainingSeconds = v1.remainingSeconds
        local v5 = math.max(0, v3 - v4)
        v2 = if type(remainingSeconds) ~= "number" then v5 else remainingSeconds
    else
        v2 = -1
    end

    return {
        limitSeconds = v3,
        usedSeconds = v4,
        remainingSeconds = v2,
        resetsAt = if type(v1.resetsAt) ~= "string" then nil else v1.resetsAt,
    }
end