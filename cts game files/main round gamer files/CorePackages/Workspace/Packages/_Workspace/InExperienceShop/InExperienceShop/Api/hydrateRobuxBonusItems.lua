-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.hydrateRobuxBonusItems
-- Decompile time: 4.67 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
require(InExperienceShop.Types)
require(script.Parent.multiGetProductInfo)

local shopItemMapping = require(script.Parent.shopItemMapping)
local makeRequestKey = shopItemMapping.makeRequestKey
local toShopItem = shopItemMapping.toShopItem
local GamePass = Enum.InfoType.GamePass

return {
    appendBonusItemRequests = function(a1, a2) -- Line: 20; upvalues: makeRequestKey (val), GamePass (val); types: a1: table, a2: table
        local bonusItem, robuxPackages, v1
        local v2 = {}

        for i, v in ipairs(a1) do
            v2[(makeRequestKey(v.id, v.infoType))] = true
        end

        local v3 = a1

        for i2, i3 in ipairs(a2) do
            robuxPackages = i3.robuxPackages

            if robuxPackages ~= nil then
                for j, k in robuxPackages do
                    bonusItem = k.bonusItem

                    if bonusItem ~= nil and bonusItem.type == "GamePass" then
                        v1 = makeRequestKey(bonusItem.id, GamePass)

                        if not v2[v1] then
                            v2[v1] = true
                            table.insert(
                                v3,
                                {id = bonusItem.id, infoType = GamePass}
                            )
                        end
                    end
                end
            end
        end

        return v3
    end,
    mergeBonusItemDetailsIntoSections = function(a1, a2)
        -- Line: 57
        -- upvalues: makeRequestKey (val), GamePass (val), toShopItem (val)
        -- types: a1: table, a2: table
        local bonusItem, robuxPackages, v1, v2, v3, v4, v5
        local v6 = {}

        for i, v in ipairs(a2) do
            v6[makeRequestKey(v.request.id, v.request.infoType)] = v
        end

        local v7 = table.create(#a1)

        for i2, i3 in ipairs(a1) do
            robuxPackages = i3.robuxPackages

            if robuxPackages == nil then
                v7[i2] = i3
            elseif #robuxPackages ~= 0 then
                v1 = nil

                for i4, j in ipairs(robuxPackages) do
                    bonusItem = j.bonusItem

                    if bonusItem ~= nil then
                        v4 = v6[makeRequestKey(bonusItem.id, GamePass)]

                        if v4 == nil then
                            if v1 ~= nil then
                                v1[i4] = j
                            end
                        elseif v4.ok then
                            if v1 == nil then
                                v1 = table.create(#robuxPackages)
                                v5 = i4 - 1

                                for k = 1, v5 do
                                    v1[k] = robuxPackages[k]
                                end
                            end

                            v5 = {
                                id = j.id,
                                robuxAmount = j.robuxAmount,
                                currencyAmountStr = j.currencyAmountStr,
                                robuxImage = j.robuxImage,
                                productId = j.productId,
                                mobileProductId = j.mobileProductId,
                                bonusItem = j.bonusItem,
                                bonusItemDetails = toShopItem(v4.value, "GamePass", bonusItem.id),
                                isPrimaryRobuxPackage = j.isPrimaryRobuxPackage,
                            }
                            v1[i4] = v5
                        elseif v1 ~= nil then
                            v1[i4] = j
                        end
                    elseif v1 ~= nil then
                        v1[i4] = j
                    end
                end

                if v1 ~= nil then
                    v3 = #v1 + 1
                    v2 = #robuxPackages

                    for n = v3, v2 do
                        v1[n] = robuxPackages[n]
                    end

                    v2 = {
                        id = i3.id,
                        name = i3.name,
                        items = i3.items,
                        categoryType = i3.categoryType,
                        stableCategoryId = i3.stableCategoryId,
                        categoryGroup = i3.categoryGroup,
                        paymentSessionId = i3.paymentSessionId,
                        bonusJwt = i3.bonusJwt,
                        robuxPackages = v1,
                    }
                    v7[i2] = v2
                else
                    v7[i2] = i3
                end
            else
                v7[i2] = i3
            end
        end

        return v7
    end,
}