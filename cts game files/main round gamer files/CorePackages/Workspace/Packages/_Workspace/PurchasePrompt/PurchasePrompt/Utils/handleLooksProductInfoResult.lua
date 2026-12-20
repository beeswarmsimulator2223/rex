-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.handleLooksProductInfoResult
-- Decompile time: 205.92 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
require(script.Parent.Parent.types)

local SharedFlags = require(Parent.SharedFlags)
local FFlagHideLookDiscountPercentWithIneligibleItems = require(script.Parent.Parent.Flags.FFlagHideLookDiscountPercentWithIneligibleItems)
local FFlagPurchasePromptFetchCartPricingForLooks = SharedFlags.FFlagPurchasePromptFetchCartPricingForLooks
local FIntBlackbirdUpsellMinPriceForDiscountInclusive = SharedFlags.FIntBlackbirdUpsellMinPriceForDiscountInclusive
local FIntBlackbirdUpsellMaxPriceForDiscountInclusive = SharedFlags.FIntBlackbirdUpsellMaxPriceForDiscountInclusive

return function(a1, a2)
    -- Line: 37
    -- upvalues: FFlagPurchasePromptFetchCartPricingForLooks (val)
    -- upvalues: FIntBlackbirdUpsellMaxPriceForDiscountInclusive (val)
    -- upvalues: FIntBlackbirdUpsellMinPriceForDiscountInclusive (val)
    -- upvalues: FFlagHideLookDiscountPercentWithIneligibleItems (val)
    -- types: a2: table
    if a1 and a1.look and a1.look.items then
        local _ipairs_4, collectibleItemId, discountCampaign, discountInformation, discounts,
            localizedDiscountAttribution, v1, v2, v3, v4, v5, v6, v7
        local look = a1.look
        local v8 = a2 or {}
        local v9 = {}
        local _ipairs = ipairs
        local excludedAssetIds = v8.excludedAssetIds or {}

        for i, v in _ipairs(excludedAssetIds) do
            v9[(tostring(v))] = true
        end

        local v10 = {}
        local _ipairs_2 = ipairs
        local excludedBundleIds = v8.excludedBundleIds or {}

        for i2, i3 in _ipairs_2(excludedBundleIds) do
            v10[(tostring(i3))] = true
        end

        local v11 = {}
        local _ipairs_3 = ipairs
        local timedOptions = v8.timedOptions or {}

        for i4, j in _ipairs_3(timedOptions) do
            v1 = j.itemType .. ":" .. tostring(j.itemId)
            v11[v1] = j.days
        end

        local v12 = 0
        local v13 = 0
        local v14 = {}
        local v15 = {}
        local v16 = false
        local v17 = false
        local v18 = {}
        v1 = {}

        for i5, k in ipairs(look.items) do
            v2 = tostring(k.id)

            if k.itemType ~= "Asset" then
                if k.itemType ~= "Bundle" then
                    v3 = v11[k.itemType .. ":" .. v2]

                    if FFlagPurchasePromptFetchCartPricingForLooks then
                        collectibleItemId = k.collectibleItemId
                            or k.CollectibleItemId or k.collectible_item_id

                        if type(collectibleItemId) == "string" and collectibleItemId ~= "" then
                            table.insert(v18, collectibleItemId)

                            v5 = {collectibleItemId = collectibleItemId}

                            if type(v3) ~= "number" or not (v3 > 0) then
                                v5.isPermanent = true
                            else
                                v5.rentalDays = v3
                            end

                            table.insert(v1, v5)
                        end
                    end

                    v4 = nil
                    discountInformation = nil

                    if not v3 or not k.timedOptions then
                        v4 = k.priceInRobux or 0
                        discountInformation = k.discountInformation
                    else
                        v6 = false

                        for i6, n in ipairs(k.timedOptions) do
                            if n.days == v3 then
                                v4 = n.price or 0
                                discountInformation = n.discountInformation
                                v6 = true
                                break
                            end
                        end

                        if not v6 then
                            v4 = k.priceInRobux or 0
                            discountInformation = k.discountInformation
                        end
                    end

                    v12 = v12 + v4
                    v6 = discountInformation and discountInformation.originalPrice or v4
                    v7 = true

                    if not (v6 <= FIntBlackbirdUpsellMinPriceForDiscountInclusive) then
                        v7 = false

                        if FIntBlackbirdUpsellMaxPriceForDiscountInclusive ~= 0 then
                            v7 = FIntBlackbirdUpsellMaxPriceForDiscountInclusive <= v6
                        end
                    end

                    if not discountInformation or v7 then
                        v17 = true
                    else
                        v16 = true
                    end

                    if not discountInformation then
                        v13 = v13 + v4
                    else
                        v13 = v13 + (discountInformation.originalPrice or v4)
                        _ipairs_4 = ipairs
                        discounts = discountInformation.discounts or {}

                        for i7, m in _ipairs_4(discounts) do
                            discountCampaign = m.discountCampaign

                            if discountCampaign then
                                v14[discountCampaign] = (v14[discountCampaign] or 0)
                                    + (m.robuxDiscountAmount or 0)

                                if FFlagPurchasePromptFetchCartPricingForLooks and v15[discountCampaign] == nil then
                                    localizedDiscountAttribution = m.localizedDiscountAttribution

                                    if localizedDiscountAttribution ~= "" then
                                        v15[discountCampaign] = localizedDiscountAttribution
                                    end
                                end
                            end
                        end
                    end
                elseif not v10[v2] then
                    v3 = v11[k.itemType .. ":" .. v2]

                    if FFlagPurchasePromptFetchCartPricingForLooks then
                        collectibleItemId = k.collectibleItemId
                            or k.CollectibleItemId or k.collectible_item_id

                        if type(collectibleItemId) == "string" and collectibleItemId ~= "" then
                            table.insert(v18, collectibleItemId)

                            v5 = {collectibleItemId = collectibleItemId}

                            if type(v3) ~= "number" or not (v3 > 0) then
                                v5.isPermanent = true
                            else
                                v5.rentalDays = v3
                            end

                            table.insert(v1, v5)
                        end
                    end

                    v4 = nil
                    discountInformation = nil

                    if not v3 or not k.timedOptions then
                        v4 = k.priceInRobux or 0
                        discountInformation = k.discountInformation
                    else
                        v6 = false

                        for i8, i52 in ipairs(k.timedOptions) do
                            if i52.days == v3 then
                                v4 = i52.price or 0
                                discountInformation = i52.discountInformation
                                v6 = true
                                break
                            end
                        end

                        if not v6 then
                            v4 = k.priceInRobux or 0
                            discountInformation = k.discountInformation
                        end
                    end

                    v12 = v12 + v4
                    v6 = discountInformation and discountInformation.originalPrice or v4
                    v7 = true

                    if not (v6 <= FIntBlackbirdUpsellMinPriceForDiscountInclusive) then
                        v7 = false

                        if FIntBlackbirdUpsellMaxPriceForDiscountInclusive ~= 0 then
                            v7 = FIntBlackbirdUpsellMaxPriceForDiscountInclusive <= v6
                        end
                    end

                    if not discountInformation or v7 then
                        v17 = true
                    else
                        v16 = true
                    end

                    if not discountInformation then
                        v13 = v13 + v4
                    else
                        v13 = v13 + (discountInformation.originalPrice or v4)
                        _ipairs_4 = ipairs
                        discounts = discountInformation.discounts or {}

                        for i9, i62 in _ipairs_4(discounts) do
                            discountCampaign = i62.discountCampaign

                            if discountCampaign then
                                v14[discountCampaign] = (v14[discountCampaign] or 0)
                                    + (i62.robuxDiscountAmount or 0)

                                if FFlagPurchasePromptFetchCartPricingForLooks and v15[discountCampaign] == nil then
                                    localizedDiscountAttribution = i62.localizedDiscountAttribution

                                    if localizedDiscountAttribution ~= "" then
                                        v15[discountCampaign] = localizedDiscountAttribution
                                    end
                                end
                            end
                        end
                    end
                end
            elseif not v9[v2] then
                if k.itemType ~= "Bundle" then
                    v3 = v11[k.itemType .. ":" .. v2]

                    if FFlagPurchasePromptFetchCartPricingForLooks then
                        collectibleItemId = k.collectibleItemId
                            or k.CollectibleItemId or k.collectible_item_id

                        if type(collectibleItemId) == "string" and collectibleItemId ~= "" then
                            table.insert(v18, collectibleItemId)

                            v5 = {collectibleItemId = collectibleItemId}

                            if type(v3) ~= "number" or not (v3 > 0) then
                                v5.isPermanent = true
                            else
                                v5.rentalDays = v3
                            end

                            table.insert(v1, v5)
                        end
                    end

                    v4 = nil
                    discountInformation = nil

                    if not v3 or not k.timedOptions then
                        v4 = k.priceInRobux or 0
                        discountInformation = k.discountInformation
                    else
                        v6 = false

                        for i10, i72 in ipairs(k.timedOptions) do
                            if i72.days == v3 then
                                v4 = i72.price or 0
                                discountInformation = i72.discountInformation
                                v6 = true
                                break
                            end
                        end

                        if not v6 then
                            v4 = k.priceInRobux or 0
                            discountInformation = k.discountInformation
                        end
                    end

                    v12 = v12 + v4
                    v6 = discountInformation and discountInformation.originalPrice or v4
                    v7 = true

                    if not (v6 <= FIntBlackbirdUpsellMinPriceForDiscountInclusive) then
                        v7 = false

                        if FIntBlackbirdUpsellMaxPriceForDiscountInclusive ~= 0 then
                            v7 = FIntBlackbirdUpsellMaxPriceForDiscountInclusive <= v6
                        end
                    end

                    if not discountInformation or v7 then
                        v17 = true
                    else
                        v16 = true
                    end

                    if not discountInformation then
                        v13 = v13 + v4
                    else
                        v13 = v13 + (discountInformation.originalPrice or v4)
                        _ipairs_4 = ipairs
                        discounts = discountInformation.discounts or {}

                        for i11, i82 in _ipairs_4(discounts) do
                            discountCampaign = i82.discountCampaign

                            if discountCampaign then
                                v14[discountCampaign] = (v14[discountCampaign] or 0)
                                    + (i82.robuxDiscountAmount or 0)

                                if FFlagPurchasePromptFetchCartPricingForLooks and v15[discountCampaign] == nil then
                                    localizedDiscountAttribution = i82.localizedDiscountAttribution

                                    if localizedDiscountAttribution ~= "" then
                                        v15[discountCampaign] = localizedDiscountAttribution
                                    end
                                end
                            end
                        end
                    end
                elseif not v10[v2] then
                    v3 = v11[k.itemType .. ":" .. v2]

                    if FFlagPurchasePromptFetchCartPricingForLooks then
                        collectibleItemId = k.collectibleItemId
                            or k.CollectibleItemId or k.collectible_item_id

                        if type(collectibleItemId) == "string" and collectibleItemId ~= "" then
                            table.insert(v18, collectibleItemId)

                            v5 = {collectibleItemId = collectibleItemId}

                            if type(v3) ~= "number" or not (v3 > 0) then
                                v5.isPermanent = true
                            else
                                v5.rentalDays = v3
                            end

                            table.insert(v1, v5)
                        end
                    end

                    v4 = nil
                    discountInformation = nil

                    if not v3 or not k.timedOptions then
                        v4 = k.priceInRobux or 0
                        discountInformation = k.discountInformation
                    else
                        v6 = false

                        for i12, i92 in ipairs(k.timedOptions) do
                            if i92.days == v3 then
                                v4 = i92.price or 0
                                discountInformation = i92.discountInformation
                                v6 = true
                                break
                            end
                        end

                        if not v6 then
                            v4 = k.priceInRobux or 0
                            discountInformation = k.discountInformation
                        end
                    end

                    v12 = v12 + v4
                    v6 = discountInformation and discountInformation.originalPrice or v4
                    v7 = true

                    if not (v6 <= FIntBlackbirdUpsellMinPriceForDiscountInclusive) then
                        v7 = false

                        if FIntBlackbirdUpsellMaxPriceForDiscountInclusive ~= 0 then
                            v7 = FIntBlackbirdUpsellMaxPriceForDiscountInclusive <= v6
                        end
                    end

                    if not discountInformation or v7 then
                        v17 = true
                    else
                        v16 = true
                    end

                    if not discountInformation then
                        v13 = v13 + v4
                    else
                        v13 = v13 + (discountInformation.originalPrice or v4)
                        _ipairs_4 = ipairs
                        discounts = discountInformation.discounts or {}

                        for i13, i102 in _ipairs_4(discounts) do
                            discountCampaign = i102.discountCampaign

                            if discountCampaign then
                                v14[discountCampaign] = (v14[discountCampaign] or 0)
                                    + (i102.robuxDiscountAmount or 0)

                                if FFlagPurchasePromptFetchCartPricingForLooks and v15[discountCampaign] == nil then
                                    localizedDiscountAttribution = i102.localizedDiscountAttribution

                                    if localizedDiscountAttribution ~= "" then
                                        v15[discountCampaign] = localizedDiscountAttribution
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end

        local v19 = FFlagHideLookDiscountPercentWithIneligibleItems and v16 and v17
        local v20 = {}

        if v13 > 0 then
            for k2, i112 in pairs(v14) do
                if i112 > 0 then
                    table.insert(
                        v20,
                        {
                            Type = k2,
                            AmountInRobux = i112,
                            Percent = if not v19 then math.round(i112 / v13 * 100) else 0,
                            LocalizedDiscountAttribution = if not FFlagPurchasePromptFetchCartPricingForLooks then nil else v15[k2],
                        }
                    )
                end
            end
        end

        local v21 = {
            IsForSale = true,
            Name = "Looks",
            PriceInRobux = v12,
            UserBasePriceInRobux = v13,
            PriceDiscountDetails = v20,
        }

        if FFlagPurchasePromptFetchCartPricingForLooks then
            if #v18 > 0 then
                v21.CollectibleItemIds = v18
                v21.CollectibleItemId = v18[1]
            end

            if #v1 > 0 then
                v21.CartPricingRequestedItems = v1
            end
        end

        return v21
    end

    return nil
end