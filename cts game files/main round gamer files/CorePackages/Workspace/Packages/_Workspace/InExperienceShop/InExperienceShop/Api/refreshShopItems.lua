-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.refreshShopItems
-- Decompile time: 13.31 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
require(InExperienceShop.Types)
require(script.Parent.multiGetProductInfo)

local shopItemMapping = require(script.Parent.shopItemMapping)
local makeRequestKey = shopItemMapping.makeRequestKey
local toShopItem = shopItemMapping.toShopItem

local function refreshShopItemFromProductInfo(a1, a2) -- Line: 204; upvalues: toShopItem (val)
    local v1 = toShopItem(a2, a1.itemType, (tonumber(a1.id)))
    local v2 = {id = a1.id, itemType = a1.itemType, isOwned = a1.isOwned}
    local creator = v1.creator or a1.creator
    v2.creator = creator
    v2.universeId = a1.universeId
    v2.originalIndex = a1.originalIndex
    v2.name = v1.name
    v2.thumbnail = v1.thumbnail
    v2.price = v1.price
    v2.userBasePriceInRobux = v1.userBasePriceInRobux
    v2.description = v1.description
    v2.updated = v1.updated

    return v2
end

return {
    infoTypeForShopItemType = function(a1) -- Line: 26
        if a1 == "Product" then
            return Enum.InfoType.Product
        end

        if a1 == "GamePass" then
            return Enum.InfoType.GamePass
        end

        return nil
    end,
    buildRequestsFromSections = function(a1) -- Line: 39; upvalues: makeRequestKey (val); types: a1: table
        local Product, itemType, v1, v2
        local v3 = {}
        local v4 = {}

        for i, v in ipairs(a1) do
            for i2, i3 in ipairs(v.items) do
                itemType = i3.itemType
                Product = if itemType ~= "Product" then
                    if itemType ~= "GamePass" then nil else Enum.InfoType.GamePass
                else
                    Enum.InfoType.Product

                if Product ~= nil then
                    v1 = tonumber(i3.id)

                    if v1 ~= nil then
                        v2 = makeRequestKey(v1, Product)

                        if not v4[v2] then
                            v4[v2] = true
                            table.insert(
                                v3,
                                {id = v1, infoType = Product}
                            )
                        end
                    end
                end
            end
        end

        return v3
    end,
    appendFailedItemRequests = function(a1, a2) -- Line: 66; upvalues: makeRequestKey (val); types: a1: table, a2: table
        local v1
        local v2 = {}

        for i, v in ipairs(a1) do
            v2[(makeRequestKey(v.id, v.infoType))] = true
        end

        for i2, i3 in ipairs(a2) do
            v1 = makeRequestKey(i3.id, i3.infoType)

            if not v2[v1] then
                v2[v1] = true
                table.insert(
                    a1,
                    {id = i3.id, infoType = i3.infoType}
                )
            end
        end

        return a1
    end,
    refreshShopItemFromProductInfo = refreshShopItemFromProductInfo,
    mergeProductInfoIntoSections = function(a1, a2)
        -- Line: 235
        -- upvalues: makeRequestKey (val), refreshShopItemFromProductInfo (val)
        -- types: a1: table, a2: table
        local Product, itemType, v1, v2, v3, v4, v5
        local v6 = {}

        for i, v in ipairs(a2) do
            v6[makeRequestKey(v.request.id, v.request.infoType)] = v
        end

        local v7 = table.create(#a1)

        for i2, i3 in ipairs(a1) do
            v5 = nil

            for i4, j in ipairs(i3.items) do
                itemType = j.itemType
                Product = if itemType ~= "Product" then
                    if itemType ~= "GamePass" then nil else Enum.InfoType.GamePass
                else
                    Enum.InfoType.Product
                v2 = tonumber(j.id)
                v3 = nil

                if Product ~= nil and v2 ~= nil then
                    v3 = v6[makeRequestKey(v2, Product)]
                end

                if v3 == nil then
                    if v5 ~= nil then
                        v5[i4] = j
                    end
                elseif v3.ok then
                    if v5 == nil then
                        v5 = table.create(#i3.items)
                        v4 = i4 - 1

                        for k = 1, v4 do
                            v5[k] = i3.items[k]
                        end
                    end

                    v5[i4] = (refreshShopItemFromProductInfo(j, v3.value))
                elseif v5 ~= nil then
                    v5[i4] = j
                end
            end

            if v5 ~= nil then
                v1 = {
                    id = i3.id,
                    name = i3.name,
                    items = v5,
                    categoryType = i3.categoryType,
                    stableCategoryId = i3.stableCategoryId,
                    categoryGroup = i3.categoryGroup,
                    paymentSessionId = i3.paymentSessionId,
                    bonusJwt = i3.bonusJwt,
                    robuxPackages = i3.robuxPackages,
                }
                v7[i2] = v1
            else
                v7[i2] = i3
            end
        end

        return v7
    end,
    insertRecoveredItemsIntoSections = function(a1, a2, a3)
        -- Line: 108
        -- upvalues: makeRequestKey (val), toShopItem (val)
        -- types: a1: table, a2: table, a3: table
        local v1, v2, v3, v4, v5, v6, v7
        local v8 = {}

        for i, v in ipairs(a2) do
            v8[makeRequestKey(v.request.id, v.request.infoType)] = v
        end

        local v9 = {}
        local v10 = {}
        local v11 = a1

        for i2, i3 in ipairs(a3) do
            v1 = v8[makeRequestKey(i3.id, i3.infoType)]

            if v1 == nil then
                table.insert(v10, i3)
            elseif v1.ok then
                v2 = v9[i3.sectionId]

                if v2 == nil then
                    v9[i3.sectionId] = {}
                end

                v3 = toShopItem(v1.value, i3.itemType, i3.id)
                v3.originalIndex = i3.originalIndex

                table.insert(v2, v3)
            else
                table.insert(v10, i3)
            end
        end

        local v12 = table.create(#v11)

        for i4, j in ipairs(v11) do
            v2 = v9[j.id]

            if v2 ~= nil then
                table.sort(
                    v2,
                    function(a1, a2) -- Line: 159
                        return (a1.originalIndex or 0) < (a2.originalIndex or 0)
                    end
                )

                v3 = table.create(#j.items + #v2)
                v4 = 1
                v5 = 1

                while true do
                    if v4 <= #j.items then
                        v6 = j.items[v4]
                        v7 = v2[v5]

                        if v7 == nil then
                            table.insert(v3, v6)

                            v4 = v4 + 1
                        elseif v6 == nil or not ((v6.originalIndex or 0) <= (v7.originalIndex or 0)) then
                            table.insert(v3, v7)

                            v5 = v5 + 1
                        else
                            table.insert(v3, v6)

                            v4 = v4 + 1
                        end

                        continue
                    end

                    if not (v5 <= #v2) then
                        break
                    end

                    v6 = j.items[v4]
                    v7 = v2[v5]

                    if v7 == nil then
                        table.insert(v3, v6)

                        v4 = v4 + 1
                    elseif v6 == nil or not ((v6.originalIndex or 0) <= (v7.originalIndex or 0)) then
                        table.insert(v3, v7)

                        v5 = v5 + 1
                    else
                        table.insert(v3, v6)

                        v4 = v4 + 1
                    end
                end

                v6 = {
                    id = j.id,
                    name = j.name,
                    items = v3,
                    categoryType = j.categoryType,
                    stableCategoryId = j.stableCategoryId,
                    categoryGroup = j.categoryGroup,
                    paymentSessionId = j.paymentSessionId,
                    bonusJwt = j.bonusJwt,
                    robuxPackages = j.robuxPackages,
                }
                v12[i4] = v6
            else
                v12[i4] = j
            end
        end

        return v12, v10
    end,
}