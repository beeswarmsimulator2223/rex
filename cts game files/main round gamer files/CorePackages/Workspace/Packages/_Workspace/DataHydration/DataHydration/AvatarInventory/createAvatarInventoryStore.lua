-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.AvatarInventory.createAvatarInventoryStore
-- Decompile time: 3.93 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local createDataCache = require(DataHydration.createDataCache)
require(DataHydration.DataHydrationTypes)

local DataHydrationUtils = require(DataHydration.DataHydrationUtils)
local fetchAvatarInventoryPage = require(script.Parent.fetchAvatarInventoryPage)

require(script.Parent.AvatarInventoryStoreTypes)

local getLocalPlayerUserId = DataHydrationUtils.getLocalPlayerUserId

return function(a1)
    -- Line: 34
    -- upvalues: createDataCache (val), getLocalPlayerUserId (val), fetchAvatarInventoryPage (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local u8 = createDataCache()
    local u10 = createDataCache()
    local u11 = 0

    local function storePage(a1) -- Line: 43; upvalues: u8 (val), u10 (val); types: a1: table
        local itemCategory, v1
        local v2 = table.create(#a1)
        local v3 = {}
        local v4 = {}
        local v5 = nil
        local v6 = nil

        for i, j in a1, v5, v6 do
            if j.itemId ~= nil then
                v1 = tostring(j.itemId)
                itemCategory = j.itemCategory and j.itemCategory.itemType

                if itemCategory == Enum.AvatarItemType.Asset.Value then
                    v3[v1] = j
                    table.insert(
                        v2,
                        {itemType = "Asset", itemId = v1}
                    )
                elseif itemCategory == Enum.AvatarItemType.Bundle.Value then
                    v4[v1] = j
                    table.insert(
                        v2,
                        {itemType = "Outfit", itemId = v1}
                    )
                end
            end
        end

        u8.replaceItems(v3)
        u10.replaceItems(v4)

        return v2
    end

    return {
        fetchPage = function(a1, a2)
            -- Line: 69
            -- upvalues: getLocalPlayerUserId (upval), u11 (ref), fetchAvatarInventoryPage (upval), u3 (val)
            -- upvalues: storePage (val)
            -- types: a2: string?
            local u3_2 = getLocalPlayerUserId()
            local u4 = u11

            return (fetchAvatarInventoryPage(a1, a2, u3)):andThen(function(a1)
                -- Line: 72
                -- upvalues: u4 (val), u11 (upval), u3_2 (val), getLocalPlayerUserId (upval), storePage (upval)
                if u4 ~= u11 or u3_2 ~= getLocalPlayerUserId() then
                    error("AvatarInventory: dropped a page fetched before the store was reset")
                end

                return {items = storePage(a1.items), nextPageToken = a1.nextPageToken}
            end)
        end,
        getAsset = function(a1) -- Line: 87; upvalues: u8 (val); types: a1: string
            return (u8.getItem(a1))
        end,
        getOutfit = function(a1) -- Line: 91; upvalues: u10 (val); types: a1: string
            return (u10.getItem(a1))
        end,
        clear = function() -- Line: 95; upvalues: u11 (ref), u8 (val), u10 (val)
            u11 = u11 + 1
            u8.clear()
            u10.clear()
        end,
        dispose = function() -- Line: 100; upvalues: u11 (ref), u8 (val), u10 (val)
            u11 = u11 + 1
            u8.dispose()
            u10.dispose()
        end,
    }
end