-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CollectibleItem.createCollectibleItemStore
-- Decompile time: 4.20 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)
local createDataCache = require(DataHydration.createDataCache)

require(DataHydration.DataHydrationTypes)
require(script.Parent.CollectibleItemStoreTypes)

local createDataResolver = require(DataHydration.createDataResolver)

local function normalizeCreator(a1) -- Line: 28
    local v1 = {id = a1.id, name = a1.name, type = a1.type}
    local targetId = if a1.targetId == nil then a1.target_id else a1.targetId
    v1.targetId = targetId
    local hasVerifiedBadge = if a1.hasVerifiedBadge == nil then
        a1.has_verified_badge
    else
        a1.hasVerifiedBadge
    v1.hasVerifiedBadge = hasVerifiedBadge

    return v1
end

local function normalizeExperiences(a1) -- Line: 40; types: a1: table?
    local detailPageLink, v1

    if not a1 then
        return nil
    end

    local v2 = table.create(#a1)
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = {id = j.id, name = j.name}
        detailPageLink = if j.detailPageLink == nil then
            j.detail_page_link
        else
            j.detailPageLink
        v1.detailPageLink = detailPageLink

        table.insert(v2, v1)
    end

    return v2
end

local function normalizeCollectibleItem(a1) -- Line: 59; upvalues: normalizeCreator (val), normalizeExperiences (val)
    if not a1.creator and not a1.experiences then
        return a1
    end

    local v1 = table.clone(a1)

    if a1.creator then
        v1.creator = normalizeCreator(a1.creator)
    end

    if a1.experiences then
        v1.experiences = normalizeExperiences(a1.experiences)
    end

    return v1
end

return function()
    -- Line: 73
    -- upvalues: createDataCache (val), createDataResolver (val), Promise (val), normalizeCreator (val)
    -- upvalues: normalizeExperiences (val)
    local v1 = createDataCache()
    local u5 = createDataResolver({
        cache = v1,
        fetchFn = function(a1) -- Line: 77; upvalues: Promise (upval); types: a1: table
            return Promise.resolve({})
        end,
    })

    return {
        getCollectibleItemInfo = u5.getCachedItem,
        getCollectibleItemInfos = u5.getCachedItems,
        getNormalizedCollectibleItemInfo = function(a1)
            -- Line: 85
            -- upvalues: u5 (val), normalizeCreator (upval), normalizeExperiences (upval)
            -- types: a1: string
            local u4 = u5.getCachedItem(a1)
            return {
                data = function(a1) -- Line: 88; upvalues: u4 (val), normalizeCreator (upval), normalizeExperiences (upval)
                    local v1 = u4.data(a1)

                    if not v1 then
                        return nil
                    end

                    if not v1.creator and not v1.experiences then
                        return v1
                    end

                    local v2 = table.clone(v1)

                    if v1.creator then
                        v2.creator = normalizeCreator(v1.creator)
                    end

                    if v1.experiences then
                        v2.experiences = normalizeExperiences(v1.experiences)
                    end

                    return v2
                end,
                status = u4.status,
            }
        end,
        updateCollectibleItemInfo = v1.updateItem,
        updateCollectibleItemInfos = v1.updateItems,
        clear = v1.clear,
        dispose = v1.dispose,
    }
end