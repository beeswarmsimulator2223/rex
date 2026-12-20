-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Util.extractShareInfoByMomentId
-- Decompile time: 1.51 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
require(DataHydration.Moments.MomentsStoreTypes)

local function extractShareInfo(a1) -- Line: 13
    local stats = a1.stats

    if stats ~= nil and type(stats.shareCount) == "number" then
        return {hasShared = false, shareCount = math.max(stats.shareCount, 0)}
    end

    return nil
end

return function(a1) -- Line: 25; types: a1: table?
    local entityId, stats, v1
    local v2 = {}

    if a1 == nil then
        return v2
    end

    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        entityId = j.entityId or j.id

        if entityId ~= nil then
            stats = j.stats
            v1 = if stats == nil then
                nil
            else
                if type(stats.shareCount) == "number" then
                    {hasShared = false, shareCount = math.max(stats.shareCount, 0)}
                else
                    nil

            if v1 ~= nil then
                v2[entityId] = v1
            end
        end
    end

    return v2
end