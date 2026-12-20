-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.MarketplaceCatalogSort.createMarketplaceCatalogSortStore
-- Decompile time: 6.27 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)
local Signals = require(Parent.Signals)
local SharedFlags = require(Parent.SharedFlags)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)
require(script.Parent.MarketplaceCatalogSortStoreTypes)

local FFlagMarketplaceCatalogSortTrackLastReceived = SharedFlags.FFlagMarketplaceCatalogSortTrackLastReceived
local FFlagAXSduiNilEmptyTagId = require(DataHydration.Flags.FFlagAXSduiNilEmptyTagId)
local FFlagDataHydrationAccountReset = SharedFlags.FFlagDataHydrationAccountReset

local function normalizeCardFooters(a1) -- Line: 36; types: a1: table?
    local contentType, v1

    if not a1 then
        return nil
    end

    local v2 = table.create(#a1)
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = {}
        contentType = j.contentType or j.content_type
        v1.contentType = contentType

        table.insert(v2, v1)
    end

    return v2
end

local function normalizeCardStyle(a1) -- Line: 49
    local v1 = {}
    local thumbnailAspectRatio = a1.thumbnailAspectRatio or a1.thumbnail_aspect_ratio
    v1.thumbnailAspectRatio = thumbnailAspectRatio

    return v1
end

local function normalizeSort(a1) -- Line: 55; upvalues: normalizeCardFooters (val)
    if not a1.cardFooters and not a1.cardStyle then
        return a1
    end

    local v1 = table.clone(a1)

    if a1.cardFooters then
        v1.cardFooters = normalizeCardFooters(a1.cardFooters)
    end

    if a1.cardStyle then
        local cardStyle = a1.cardStyle
        local v2 = {}
        local thumbnailAspectRatio = cardStyle.thumbnailAspectRatio or cardStyle.thumbnail_aspect_ratio
        v2.thumbnailAspectRatio = thumbnailAspectRatio
        v1.cardStyle = v2
    end

    return v1
end

local function clearEmptyTagId(a1) -- Line: 73
    if a1.tagId ~= "" then
        return a1
    end

    local v1 = table.clone(a1)
    v1.tagId = nil

    return v1
end

return function()
    -- Line: 82
    -- upvalues: FFlagAXSduiNilEmptyTagId (val), createDataCache (val), clearEmptyTagId (val)
    -- upvalues: FFlagDataHydrationAccountReset (val), createDataResolver (val), Promise (val)
    -- upvalues: FFlagMarketplaceCatalogSortTrackLastReceived (val), Signals (val), normalizeCardFooters (val)
    local u25 = if not FFlagAXSduiNilEmptyTagId then
        createDataCache(
            nil,
            nil,
            if not FFlagDataHydrationAccountReset then nil else {observeLocalUser = false}
        )
    else
        createDataCache(
            nil,
            nil,
            {
                sanitizeItem = clearEmptyTagId,
                observeLocalUser = if not FFlagDataHydrationAccountReset then nil else false,
            }
        )
    local u36 = createDataResolver({
        cache = u25,
        fetchFn = function(a1) -- Line: 95; upvalues: Promise (upval); types: a1: table
            return Promise.resolve({})
        end,
        keepCacheOnAccountReset = if not FFlagDataHydrationAccountReset then nil else true,
    })
    local v1 = nil
    local u46 = nil

    if FFlagMarketplaceCatalogSortTrackLastReceived then
        local v2, v3 = Signals.createSignal({})
        v1 = v2
        u46 = v3
    end

    return {
        getMarketplaceCatalogSort = u36.getCachedItem,
        getMarketplaceCatalogSorts = u36.getCachedItems,
        getNormalizedMarketplaceCatalogSort = function(a1) -- Line: 121; upvalues: u36 (val), normalizeCardFooters (upval); types: a1: string
            local u4 = u36.getCachedItem(a1)
            return {
                data = function(a1) -- Line: 124; upvalues: u4 (val), normalizeCardFooters (upval)
                    local v1 = u4.data(a1)

                    if not v1 then
                        return nil
                    end

                    if not v1.cardFooters and not v1.cardStyle then
                        return v1
                    end

                    local v2 = table.clone(v1)

                    if v1.cardFooters then
                        v2.cardFooters = normalizeCardFooters(v1.cardFooters)
                    end

                    if v1.cardStyle then
                        local cardStyle = v1.cardStyle
                        local v3 = {}
                        local thumbnailAspectRatio = cardStyle.thumbnailAspectRatio
                            or cardStyle.thumbnail_aspect_ratio
                        v3.thumbnailAspectRatio = thumbnailAspectRatio
                        v2.cardStyle = v3
                    end

                    return v2
                end,
                status = u4.status,
            }
        end,
        updateMarketplaceCatalogSorts = if not FFlagMarketplaceCatalogSortTrackLastReceived then
            u25.updateItems
        else
            function(a1) -- Line: 113; upvalues: u46 (ref), u25 (val); types: a1: table
                u46(a1)
                u25.updateItems(a1)
            end,
        updateMarketplaceCatalogSort = u25.updateItem,
        getLastReceivedSorts = v1,
        clear = if not FFlagMarketplaceCatalogSortTrackLastReceived then
            u36.clear
        else
            function() -- Line: 137; upvalues: u46 (ref), u36 (val)
                if u46 then
                    u46({})
                end

                u36.clear()
            end,
        dispose = u36.dispose,
    }
end