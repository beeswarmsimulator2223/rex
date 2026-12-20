-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.MarketplaceBundle.createMarketplaceBundleStore
-- Decompile time: 4.95 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)

require(Parent.Signals)

local createDataCache = require(DataHydration.createDataCache)
require(DataHydration.DataHydrationTypes)
require(script.Parent.MarketplaceBundleStoreTypes)

local createDataResolver = require(DataHydration.createDataResolver)

local function normalizeTaxonomy(a1) -- Line: 29; types: a1: table?
    local taxonomyId, taxonomyName, v1

    if not a1 then
        return nil
    end

    local v2 = table.create(#a1)
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = {}
        taxonomyId = if j.taxonomyId == nil then j.taxonomy_id else j.taxonomyId
        v1.taxonomyId = taxonomyId
        taxonomyName = if j.taxonomyName == nil then j.taxonomy_name else j.taxonomyName
        v1.taxonomyName = taxonomyName

        table.insert(v2, v1)
    end

    return v2
end

local function normalizeBundledItems(a1) -- Line: 43; types: a1: table?
    local assetType, v1

    if not a1 then
        return nil
    end

    local v2 = table.create(#a1)
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = {id = j.id}
        assetType = if j.assetType == nil then j.asset_type else j.assetType
        v1.assetType = assetType
        v1.type = j.type

        table.insert(v2, v1)
    end

    return v2
end

local function normalizeBundle(a1) -- Line: 62; upvalues: normalizeTaxonomy (val), normalizeBundledItems (val)
    if not a1.taxonomy and not a1.bundledItems then
        return a1
    end

    local v1 = table.clone(a1)

    if a1.taxonomy then
        v1.taxonomy = normalizeTaxonomy(a1.taxonomy)
    end

    if a1.bundledItems then
        v1.bundledItems = normalizeBundledItems(a1.bundledItems)
    end

    return v1
end

return function()
    -- Line: 76
    -- upvalues: createDataCache (val), createDataResolver (val), Promise (val), normalizeTaxonomy (val)
    -- upvalues: normalizeBundledItems (val)
    local v1 = createDataCache()
    local u5 = createDataResolver({
        cache = v1,
        fetchFn = function(a1) -- Line: 80; upvalues: Promise (upval); types: a1: table
            return Promise.resolve({})
        end,
    })

    return {
        getMarketplaceBundleInfo = u5.getCachedItem,
        getMarketplaceBundleInfos = u5.getCachedItems,
        getNormalizedMarketplaceBundleInfo = function(a1)
            -- Line: 88
            -- upvalues: u5 (val), normalizeTaxonomy (upval), normalizeBundledItems (upval)
            -- types: a1: string
            local u4 = u5.getCachedItem(a1)
            return {
                data = function(a1) -- Line: 91; upvalues: u4 (val), normalizeTaxonomy (upval), normalizeBundledItems (upval)
                    local v1 = u4.data(a1)

                    if not v1 then
                        return nil
                    end

                    if not v1.taxonomy and not v1.bundledItems then
                        return v1
                    end

                    local v2 = table.clone(v1)

                    if v1.taxonomy then
                        v2.taxonomy = normalizeTaxonomy(v1.taxonomy)
                    end

                    if v1.bundledItems then
                        v2.bundledItems = normalizeBundledItems(v1.bundledItems)
                    end

                    return v2
                end,
                status = u4.status,
            }
        end,
        getCreatingUniverseId = function(a1) -- Line: 99; upvalues: u5 (val); types: a1: string
            local data = u5.getCachedItem(a1).data
            return function(a1) -- Line: 101; upvalues: data (val)
                local v1 = data(a1)
                local creatingUniverseId = if not v1 then nil else v1.creatingUniverseId

                if typeof(creatingUniverseId) == "number" then
                    return (tostring(creatingUniverseId))
                end

                if typeof(creatingUniverseId) == "string" and creatingUniverseId ~= "" then
                    return creatingUniverseId
                end

                return nil
            end
        end,
        updateMarketplaceBundleInfo = v1.updateItem,
        updateMarketplaceBundleInfos = v1.updateItems,
        clear = v1.clear,
        dispose = v1.dispose,
    }
end