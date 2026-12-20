-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.MarketplaceCatalogCategory.createMarketplaceCatalogCategoryStore
-- Decompile time: 3.15 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)
local Signals = require(Parent.Signals)
local SharedFlags = require(Parent.SharedFlags)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)
require(script.Parent.MarketplaceCatalogCategoryStoreTypes)

local FFlagMarketplaceCatalogCategoryTrackLastReceived = SharedFlags.FFlagMarketplaceCatalogCategoryTrackLastReceived
local FFlagSduiSkipEmptyCatalogCategoryHydration = SharedFlags.FFlagSduiSkipEmptyCatalogCategoryHydration

return function()
    -- Line: 23
    -- upvalues: FFlagMarketplaceCatalogCategoryTrackLastReceived (val), Signals (val), createDataCache (val)
    -- upvalues: createDataResolver (val), Promise (val), FFlagSduiSkipEmptyCatalogCategoryHydration (val)
    local v1 = nil
    local u9 = nil

    if FFlagMarketplaceCatalogCategoryTrackLastReceived then
        local v2, v3 = Signals.createSignal({})
        v1 = v2
        u9 = v3
    end

    local u11 = createDataCache()
    local u22 = createDataResolver({
        cache = u11,
        fetchFn = function(a1) -- Line: 37; upvalues: Promise (upval); types: a1: table
            return Promise.resolve({})
        end,
        onClear = if not FFlagSduiSkipEmptyCatalogCategoryHydration then
            nil
        else
            function() -- Line: 46; upvalues: u9 (ref)
                if u9 then
                    u9({})
                end
            end,
    })

    return {
        getMarketplaceCatalogCategory = u22.getCachedItem,
        getMarketplaceCatalogCategories = u22.getCachedItems,
        updateMarketplaceCatalogCategories = if not FFlagMarketplaceCatalogCategoryTrackLastReceived then
            u11.updateItems
        else
            function(a1)
                -- Line: 60
                -- upvalues: FFlagSduiSkipEmptyCatalogCategoryHydration (upval), u9 (ref), u11 (val)
                -- types: a1: table
                if FFlagSduiSkipEmptyCatalogCategoryHydration and next(a1) == nil then
                    return
                end

                u9(a1)
                u11.updateItems(a1)
            end,
        updateMarketplaceCatalogCategory = u11.updateItem,
        getLastReceivedCategories = v1,
        clear = if not FFlagMarketplaceCatalogCategoryTrackLastReceived then
            u22.clear
        else
            function() -- Line: 73; upvalues: u9 (ref), u22 (val)
                if u9 then
                    u9({})
                end

                u22.clear()
            end,
        dispose = u22.dispose,
    }
end