-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CatalogNetworking.CatalogNetworking.stores.CollectibleProductIdStore
-- Decompile time: 2.23 ms

local CatalogNetworking = script:FindFirstAncestor("CatalogNetworking")
local Parent = CatalogNetworking.Parent
local Signals = require(Parent.Signals)
local Promise = require(Parent.Promise)
local fetchCollectibleProductIds = require(CatalogNetworking.networkRequests.fetchCollectibleProductIds)
local u18, u19 = Signals.createSignal({})

return {
    getCache = u18,
    fetchAndCache = function(a1, a2)
        -- Line: 16
        -- upvalues: u18 (val), Promise (val), fetchCollectibleProductIds (val), u19 (val)
        -- types: a2: table
        local v1 = u18(false)
        local v2 = {}

        for i, j in a2 do
            if not v1[j] then
                table.insert(v2, j)
            end
        end

        if #v2 == 0 then
            return Promise.resolve()
        end

        return (fetchCollectibleProductIds(a1, v2)):andThen(function(a1)
            -- Line: 28
            -- upvalues: u18 (upval), u19 (upval)
            local v1 = table.clone(u18(false))

            for i, j in a1 do
                v1[j.collectibleItemId] = {productId = j.collectibleProductId, resaleProductId = j.resaleProductId}
            end

            u19(v1)
        end)
    end,
    getProductId = function(a1) -- Line: 40; upvalues: u18 (val); types: a1: string
        local v1 = u18(false)[a1]

        if v1 then
            return v1.productId
        end

        return nil
    end,
    getResaleProductId = function(a1) -- Line: 45; upvalues: u18 (val); types: a1: string
        local v1 = u18(false)[a1]

        if v1 then
            return v1.resaleProductId
        end

        return nil
    end,
    clear = function() -- Line: 50; upvalues: u19 (val)
        u19({})
    end,
}