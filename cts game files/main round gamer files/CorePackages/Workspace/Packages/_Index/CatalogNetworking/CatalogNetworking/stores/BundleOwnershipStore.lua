-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CatalogNetworking.CatalogNetworking.stores.BundleOwnershipStore
-- Decompile time: 2.80 ms

local CatalogNetworking = script:FindFirstAncestor("CatalogNetworking")
local Parent = CatalogNetworking.Parent
local Signals = require(Parent.Signals)
local Promise = require(Parent.Promise)
local Dash = require(Parent.Dash)
local fetchBundleOwnership = require(CatalogNetworking.networkRequests.fetchBundleOwnership)
local u21, u22 = Signals.createSignal({})

return {
    getCache = u21,
    fetchAndCache = function(a1, a2)
        -- Line: 12
        -- upvalues: u21 (val), Promise (val), Dash (val), fetchBundleOwnership (val), u22 (val)
        -- types: a2: table
        local v1 = u21(false)
        local v2 = {}

        for i, j in a2 do
            if v1[tostring(j)] == nil then
                table.insert(v2, j)
            end
        end

        if #v2 == 0 then
            return Promise.resolve()
        end

        return (Promise.all(
            (Dash.map(
                v2,
                function(a1_2) -- Line: 24; upvalues: fetchBundleOwnership (upval), a1 (val)
                    return fetchBundleOwnership(a1, a1_2)
                end
            ))
        )):andThen(function(a1) -- Line: 28; upvalues: u21 (upval), u22 (upval)
            local v1 = table.clone(u21(false))

            for i, j in a1 do
                if j then
                    v1[j.id] = j.owned
                end
            end

            u22(v1)
        end)
    end,
    isOwned = function(a1) -- Line: 39; upvalues: u21 (val); types: a1: string
        return u21(false)[a1]
    end,
    clear = function() -- Line: 43; upvalues: u22 (val)
        u22({})
    end,
    markOwned = function(a1) -- Line: 47; upvalues: u21 (val), u22 (val); types: a1: table
        local v1 = table.clone(u21(false))

        for i, j in a1 do
            v1[j] = true
        end

        u22(v1)
    end,
}