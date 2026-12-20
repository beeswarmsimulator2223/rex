-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CatalogNetworking.CatalogNetworking.stores.PurchaseDetailsStore
-- Decompile time: 2.99 ms

local CatalogNetworking = script:FindFirstAncestor("CatalogNetworking")
local Parent = CatalogNetworking.Parent
local Signals = require(Parent.Signals)
local Promise = require(Parent.Promise)
local Dash = require(Parent.Dash)

require(CatalogNetworking.Types)

local fetchPurchaseDetails = require(CatalogNetworking.networkRequests.fetchPurchaseDetails)
local u24, u25 = Signals.createSignal({})

local function mergeResponse(a1) -- Line: 15; upvalues: u24 (val), u25 (val)
    if a1 and a1.look and a1.look.items then
        local id
        local v1 = table.clone(u24(false))

        for i, j in a1.look.items do
            id = j.id
            v1[tostring(id)] = j
        end

        u25(v1)
    end

    return a1
end

return {
    getCache = u24,
    fetchAndCache = function(a1, a2)
        -- Line: 26
        -- upvalues: u24 (val), Dash (val), Promise (val), fetchPurchaseDetails (val), mergeResponse (val)
        -- types: a2: table
        local u4 = u24(false)
        local v1 = Dash.filter(
            a2,
            function(a1) -- Line: 28; upvalues: u4 (val)
                return not u4[tostring(a1.id)]
            end
        )

        if #v1 == 0 then
            return Promise.resolve()
        end

        return (fetchPurchaseDetails(a1, v1)):andThen(mergeResponse)
    end,
    fetchAll = function(a1, a2) -- Line: 37; upvalues: fetchPurchaseDetails (val), mergeResponse (val); types: a2: table
        return (fetchPurchaseDetails(a1, a2)):andThen(mergeResponse)
    end,
    getItem = function(a1) -- Line: 41; upvalues: u24 (val); types: a1: string
        return u24(false)[a1]
    end,
    clear = function() -- Line: 45; upvalues: u25 (val)
        u25({})
    end,
    markItemsOwned = function(a1) -- Line: 49; upvalues: u24 (val), u25 (val); types: a1: table
        local v1
        local v2 = table.clone(u24(false))

        for i, j in a1 do
            if v2[j] then
                v1 = table.clone(v2[j])
                v1.quantityOwned = (v1.quantityOwned or 0) + 1
                v1.isPurchasable = false
                v2[j] = v1
            end
        end

        u25(v2)
    end,
}