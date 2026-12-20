-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.MarketplaceAsset.createMarketplaceAssetStore
-- Decompile time: 4.27 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)

require(Parent.Signals)

local createDataCache = require(DataHydration.createDataCache)
require(DataHydration.DataHydrationTypes)
require(script.Parent.MarketplaceAssetStoreTypes)

local createDataResolver = require(DataHydration.createDataResolver)
local FFlagMarketplaceAssetStoreKeepOnAccountReset = require(DataHydration.Flags.FFlagMarketplaceAssetStoreKeepOnAccountReset)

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

local function normalizeAsset(a1) -- Line: 45; upvalues: normalizeTaxonomy (val)
    if not a1.taxonomy then
        return a1
    end

    local v1 = table.clone(a1)
    v1.taxonomy = normalizeTaxonomy(a1.taxonomy)

    return v1
end

return function()
    -- Line: 54
    -- upvalues: createDataCache (val), FFlagMarketplaceAssetStoreKeepOnAccountReset (val), createDataResolver (val)
    -- upvalues: Promise (val), normalizeTaxonomy (val)
    local v1 = createDataCache(
        nil,
        nil,
        if not FFlagMarketplaceAssetStoreKeepOnAccountReset then nil else {observeLocalUser = false}
    )
    local u20 = createDataResolver({
        cache = v1,
        fetchFn = function(a1) -- Line: 62; upvalues: Promise (upval); types: a1: table
            return Promise.resolve({})
        end,
        keepCacheOnAccountReset = if not FFlagMarketplaceAssetStoreKeepOnAccountReset then nil else true,
    })

    return {
        getMarketplaceAssetInfo = u20.getCachedItem,
        getMarketplaceAssetInfos = u20.getCachedItems,
        getNormalizedMarketplaceAssetInfo = function(a1) -- Line: 71; upvalues: u20 (val), normalizeTaxonomy (upval); types: a1: string
            local u4 = u20.getCachedItem(a1)
            return {
                data = function(a1) -- Line: 74; upvalues: u4 (val), normalizeTaxonomy (upval)
                    local v1 = u4.data(a1)

                    if not v1 then
                        return nil
                    end

                    if not v1.taxonomy then
                        return v1
                    end

                    local v2 = table.clone(v1)
                    v2.taxonomy = normalizeTaxonomy(v1.taxonomy)

                    return v2
                end,
                status = u4.status,
            }
        end,
        getCreatingUniverseId = function(a1) -- Line: 82; upvalues: u20 (val); types: a1: string
            local data = u20.getCachedItem(a1).data
            return function(a1) -- Line: 84; upvalues: data (val)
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
        updateMarketplaceAssetInfo = v1.updateItem,
        updateMarketplaceAssetInfos = v1.updateItems,
        clear = v1.clear,
        dispose = v1.dispose,
    }
end