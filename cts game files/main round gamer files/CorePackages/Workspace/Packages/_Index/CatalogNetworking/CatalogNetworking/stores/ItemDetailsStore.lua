-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CatalogNetworking.CatalogNetworking.stores.ItemDetailsStore
-- Decompile time: 1.99 ms

local CatalogNetworking = script:FindFirstAncestor("CatalogNetworking")
local Parent = CatalogNetworking.Parent
local Signals = require(Parent.Signals)
local Promise = require(Parent.Promise)

require(CatalogNetworking.Types)

local fetchItemDetails = require(CatalogNetworking.networkRequests.fetchItemDetails)
local u21, u22 = Signals.createSignal({})

return {
    getCache = u21,
    fetchAndCache = function(a1, a2)
        -- Line: 14
        -- upvalues: u21 (val), Promise (val), fetchItemDetails (val), u22 (val)
        -- types: a2: table
        local v1 = u21(false)
        local v2 = {}

        for i, j in a2 do
            if not v1[tostring(j.id)] then
                table.insert(v2, j)
            end
        end

        if #v2 == 0 then
            return Promise.resolve()
        end

        return (fetchItemDetails(a1, v2)):andThen(function(a1) -- Line: 26; upvalues: u21 (upval), u22 (upval)
            if a1 and a1.data then
                local id
                local v1 = table.clone(u21(false))

                for i, j in a1.data do
                    id = j.id
                    v1[tostring(id)] = j
                end

                u22(v1)
            end
        end)
    end,
    getItem = function(a1) -- Line: 37; upvalues: u21 (val); types: a1: string
        return u21(false)[a1]
    end,
    clear = function() -- Line: 41; upvalues: u22 (val)
        u22({})
    end,
}