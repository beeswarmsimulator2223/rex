-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Utils.getUnifiedEventsForMIS
-- Decompile time: 40.47 ms

local v1
local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent

require(Parent.AvatarExperienceCommon)

local Cryo = require(Parent.Cryo)
require(Parent.UnifiedEventEnums)

local CartIdService = require(AvatarExperienceAnalytics.Lib.CartIdService)
local UnifiedEventLogEnums = require(AvatarExperienceAnalytics.UnifiedEventLogEnums)
local getMarketplaceUnifiedAssetType = require(AvatarExperienceAnalytics.Utils.getMarketplaceUnifiedAssetType)
local getMarketplaceUnifiedBundleType = require(AvatarExperienceAnalytics.Utils.getMarketplaceUnifiedBundleType)
local getWidgetAttributionFields = require(AvatarExperienceAnalytics.Utils.getWidgetAttributionFields)
local FFlagAXUnifiedEventStrictPayloads = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedEventStrictPayloads

require(AvatarExperienceAnalytics.Generated.UnifiedEventTypes)

local function appendMISPrefixToCartId(a1) -- Line: 31; types: a1: string
    return "MIS_" .. a1
end

return function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 45
    -- upvalues: CartIdService (val), UnifiedEventLogEnums (val), FFlagAXUnifiedEventStrictPayloads (val)
    -- upvalues: getMarketplaceUnifiedAssetType (val), getMarketplaceUnifiedBundleType (val)
    -- upvalues: getWidgetAttributionFields (val), Cryo (val)
    -- types: a2: table
    local ASSET, itemSubType, itemSubType_2, join, priceInRobux, priceInRobux_2, v1, v2, v3, v4, v5, v6, v7, v8, v9,
        v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, widgetId, widgetType
    local dispatch = 0

    while true do
        if dispatch < 80 then
            if dispatch < 69 then
                if dispatch < 64 then
                    if dispatch < 61 then
                        if dispatch < 60 then
                            v23 = 0
                            v24 = {}
                            v1 = {}
                            v2 = 0
                            v3 = {}
                            v4 = {}
                            v5 = {}
                            v6 = {}
                            v7 = a1
                            v8 = nil
                            v9 = nil
                            local dispatchExit = nil
                            v20, v11, v21, v19, v22 = a5, a3, a6, a4, a8

                            for i10, i11 in v7, v8, v9 do
                                local dispatch2 = 1

                                while true do
                                    if dispatch2 < 32 then
                                        if dispatch2 < 14 then
                                            if dispatch2 < 7 then
                                                if dispatch2 < 4 then
                                                    dispatch2 = if dispatch2 < 2 then
                                                        if not v11 then 8 else 2
                                                    else
                                                        if dispatch2 < 3 then
                                                            if v11.lookAssetInfos[i11.itemId] then
                                                                4
                                                            else
                                                                3
                                                        else
                                                            if not v11.lookBundleInfos[i11.itemId] then
                                                                8
                                                            else
                                                                4
                                                elseif dispatch2 < 5 then
                                                    dispatch2 = if not v11.lookAssetInfos[i11.itemId] then
                                                        6
                                                    else
                                                        5
                                                elseif dispatch2 < 6 then
                                                    table.insert(v24, i11.itemId)

                                                    v23 = v23 + i11.priceInRobux
                                                    break
                                                elseif not v11.lookBundleInfos[i11.itemId] then
                                                    break
                                                else
                                                    dispatch2 = 7
                                                end
                                            elseif dispatch2 < 10 then
                                                if dispatch2 < 8 then
                                                    table.insert(v1, i11.itemId)

                                                    v23 = v23 + i11.priceInRobux
                                                    break
                                                else
                                                    dispatch2 = if dispatch2 < 9 then
                                                        if not v19 then 15 else 9
                                                    else
                                                        if v19.lookAssetInfos[i11.itemId] then
                                                            11
                                                        else
                                                            10
                                                end
                                            elseif dispatch2 < 12 then
                                                dispatch2 = if dispatch2 < 11 then
                                                    if not v19.lookBundleInfos[i11.itemId] then
                                                        15
                                                    else
                                                        11
                                                else
                                                    if not v19.lookAssetInfos[i11.itemId] then
                                                        13
                                                    else
                                                        12
                                            elseif dispatch2 < 13 then
                                                table.insert(v3, i11.itemId)

                                                v2 = v2 + i11.priceInRobux
                                                break
                                            elseif not v19.lookBundleInfos[i11.itemId] then
                                                break
                                            else
                                                dispatch2 = 14
                                            end
                                        elseif dispatch2 < 25 then
                                            if dispatch2 < 21 then
                                                if dispatch2 < 15 then
                                                    table.insert(v4, i11.itemId)

                                                    v2 = v2 + i11.priceInRobux
                                                    break
                                                elseif dispatch2 < 20 then
                                                    v12 = nil
                                                    v13 = v25
                                                    v14 = nil
                                                    v15 = nil
                                                    local dispatchExit2 = nil

                                                    for i12, i13 in v13, v14, v15 do
                                                        local dispatch3 = 16

                                                        while true do
                                                            if not (dispatch3 < 17) then
                                                                if not (dispatch3 < 18) then
                                                                    v12 = i13
                                                                    dispatchExit2 = 20
                                                                    break
                                                                end

                                                                if i13.itemType ~= i11.itemType then
                                                                    break
                                                                else
                                                                    dispatch3 = 18
                                                                end
                                                            elseif i13.itemId ~= i11.itemId then
                                                                break
                                                            else
                                                                dispatch3 = 17
                                                            end
                                                        end

                                                        if dispatchExit2 then
                                                            break
                                                        end
                                                    end

                                                    if not dispatchExit2 then end

                                                    dispatch2 = 20
                                                else
                                                    v15 = {cartId = "MIS_" .. CartIdService.getCartId(), action = v20, itemId = i11.itemId}
                                                    dispatch2 = if i11.itemType ~= "Asset" then 22 else 21
                                                end
                                            elseif dispatch2 < 23 then
                                                ASSET = if dispatch2 < 22 then
                                                    UnifiedEventLogEnums.MarketplaceUnifiedItemType.ASSET
                                                else
                                                    UnifiedEventLogEnums.MarketplaceUnifiedItemType.BUNDLE
                                                dispatch2 = 23
                                            elseif dispatch2 < 24 then
                                                v15.itemType = ASSET
                                                dispatch2 = if not FFlagAXUnifiedEventStrictPayloads then
                                                    25
                                                else
                                                    24
                                            else
                                                v16 = v21
                                                dispatch2 = 26
                                            end
                                        elseif dispatch2 < 28 then
                                            if dispatch2 < 26 then
                                                v16 = nil
                                                dispatch2 = 26
                                            elseif dispatch2 < 27 then
                                                v15.surface = v16
                                                dispatch2 = if i11.itemType ~= "Asset" then 30 else 27
                                            else
                                                dispatch2 = if not FFlagAXUnifiedEventStrictPayloads then
                                                    29
                                                else
                                                    28
                                            end
                                        elseif dispatch2 < 30 then
                                            itemSubType = if dispatch2 < 29 then
                                                getMarketplaceUnifiedAssetType(i11.itemSubType)
                                            else
                                                i11.itemSubType
                                            dispatch2 = 31
                                        elseif dispatch2 < 31 then
                                            itemSubType = nil
                                            dispatch2 = 31
                                        else
                                            v15.assetType = itemSubType
                                            dispatch2 = if i11.itemType ~= "Bundle" then 35 else 32
                                        end
                                    elseif dispatch2 < 45 then
                                        if dispatch2 < 38 then
                                            if dispatch2 < 35 then
                                                if dispatch2 < 33 then
                                                    dispatch2 = if not FFlagAXUnifiedEventStrictPayloads then
                                                        34
                                                    else
                                                        33
                                                else
                                                    itemSubType_2 = if dispatch2 < 34 then
                                                        getMarketplaceUnifiedBundleType(i11.itemSubType)
                                                    else
                                                        i11.itemSubType
                                                    dispatch2 = 36
                                                end
                                            elseif dispatch2 < 36 then
                                                itemSubType_2 = nil
                                                dispatch2 = 36
                                            elseif dispatch2 < 37 then
                                                v15.bundleType = itemSubType_2
                                                dispatch2 = if not v12.widgetInfo then 38 else 37
                                            else
                                                widgetId = v12.widgetInfo.widgetId
                                                dispatch2 = 39
                                            end
                                        elseif dispatch2 < 41 then
                                            if dispatch2 < 39 then
                                                widgetId = nil
                                                dispatch2 = 39
                                            elseif dispatch2 < 40 then
                                                v15.widgetId = widgetId
                                                dispatch2 = if not v12.widgetInfo then 41 else 40
                                            else
                                                widgetType = v12.widgetInfo.widgetType
                                                dispatch2 = 42
                                            end
                                        elseif dispatch2 < 43 then
                                            if dispatch2 < 42 then
                                                widgetType = nil
                                                dispatch2 = 42
                                            else
                                                v15.widgetType = widgetType
                                                dispatch2 = if not v12.widgetInfo then 44 else 43
                                            end
                                        else
                                            priceInRobux = if dispatch2 < 44 then i11.priceInRobux else nil
                                            dispatch2 = 45
                                        end
                                    elseif dispatch2 < 52 then
                                        if dispatch2 < 48 then
                                            if dispatch2 < 46 then
                                                v15.widgetItemPrice = priceInRobux
                                                dispatch2 = if not v12.widgetInfo then 47 else 46
                                            else
                                                priceInRobux_2 = if dispatch2 < 47 then
                                                    nil
                                                else
                                                    i11.priceInRobux
                                                dispatch2 = 48
                                            end
                                        elseif dispatch2 < 50 then
                                            if dispatch2 < 49 then
                                                v15.organicItemPrice = priceInRobux_2
                                                v15.status = i11.status

                                                table.insert(v5, v15)

                                                dispatch2 = if not FFlagAXUnifiedEventStrictPayloads then
                                                    50
                                                else
                                                    49
                                            else
                                                v13 = getWidgetAttributionFields(v12.widgetInfo)
                                                dispatch2 = 51
                                            end
                                        elseif dispatch2 < 51 then
                                            v13 = nil
                                            dispatch2 = 51
                                        elseif not v13 then
                                            break
                                        else
                                            dispatch2 = 52
                                        end
                                    elseif dispatch2 < 55 then
                                        if dispatch2 < 53 then
                                            v14 = #v5
                                            join = Cryo.Dictionary.join
                                            v17 = {}
                                            dispatch2 = if i11.itemType ~= "Asset" then 54 else 53
                                        else
                                            v18 = if dispatch2 < 54 then
                                                getMarketplaceUnifiedAssetType(i11.itemSubType)
                                            else
                                                nil
                                            dispatch2 = 55
                                        end
                                    elseif not (dispatch2 < 57) then
                                        if not (dispatch2 < 58) then
                                            v17.widgetBundleType = v18
                                            v6[v14] = (join(v13, v17))
                                            break
                                        end

                                        v18 = nil
                                        dispatch2 = 58
                                    elseif dispatch2 < 56 then
                                        v17.widgetAssetType = v18
                                        dispatch2 = if i11.itemType ~= "Bundle" then 57 else 56
                                    else
                                        v18 = getMarketplaceUnifiedBundleType(i11.itemSubType)
                                        dispatch2 = 58
                                    end
                                end

                                if dispatchExit then
                                    break
                                end
                            end

                            dispatch = 60
                        else
                            dispatch = if #v24 > 0 then 62 else 61
                        end
                    elseif dispatch < 62 then
                        dispatch = if not (#v1 > 0) then 80 else 62
                    elseif dispatch < 63 then
                        dispatch = if not (#v24 > 0) then 64 else 63
                    else
                        v7 = table.concat(v24, ",")
                        dispatch = 65
                    end
                elseif dispatch < 66 then
                    if dispatch < 65 then
                        v7 = ""
                        dispatch = 65
                    else
                        dispatch = if not (#v1 > 0) then 67 else 66
                    end
                elseif dispatch < 67 then
                    v8 = table.concat(v1, ",")
                    dispatch = 68
                elseif dispatch < 68 then
                    v8 = ""
                    dispatch = 68
                else
                    v9 = {
                        cartId = "MIS_" .. CartIdService.getCartId(),
                        action = v20,
                        itemId = v11.itemId,
                        itemType = UnifiedEventLogEnums.MarketplaceUnifiedItemType.LOOK,
                    }
                    dispatch = if not FFlagAXUnifiedEventStrictPayloads then 70 else 69
                end
            elseif dispatch < 74 then
                if dispatch < 71 then
                    v10 = if dispatch < 70 then v21 else nil
                    dispatch = 71
                elseif dispatch < 72 then
                    v9.surface = v10
                    dispatch = if not v11.isOrganicLook then 73 else 72
                else
                    if dispatch < 73 then
                        v9.organicAssetIds = v7
                        v9.organicBundleIds = v8
                        v9.organicItemPrice = v23
                    else
                        v9.assetIds = v7
                        v9.bundleIds = v8
                        v9.widgetItemPrice = v23
                    end

                    dispatch = 74
                end
            elseif dispatch < 77 then
                if dispatch < 75 then
                    table.insert(v5, v9)

                    dispatch = if not FFlagAXUnifiedEventStrictPayloads then 77 else 75
                elseif dispatch < 76 then
                    dispatch = if v11.isOrganicLook then 77 else 76
                else
                    v10 = getWidgetAttributionFields(v26)
                    dispatch = 78
                end
            elseif dispatch < 78 then
                v10 = nil
                dispatch = 78
            elseif dispatch < 79 then
                dispatch = if not v10 then 80 else 79
            else
                v6[#v5] = v10
                dispatch = 80
            end
        elseif dispatch < 90 then
            if dispatch < 85 then
                if dispatch < 82 then
                    dispatch = if dispatch < 81 then
                        if #v3 > 0 then 82 else 81
                    else
                        if not (#v4 > 0) then 100 else 82
                elseif dispatch < 83 then
                    dispatch = if not (#v3 > 0) then 84 else 83
                else
                    v7 = if dispatch < 84 then table.concat(v3, ",") else ""
                    dispatch = 85
                end
            elseif dispatch < 87 then
                if dispatch < 86 then
                    dispatch = if not (#v4 > 0) then 87 else 86
                else
                    v8 = table.concat(v4, ",")
                    dispatch = 88
                end
            elseif dispatch < 88 then
                v8 = ""
                dispatch = 88
            elseif dispatch < 89 then
                v9 = {
                    cartId = "MIS_" .. CartIdService.getCartId(),
                    action = v20,
                    itemId = v19.itemId,
                    itemType = UnifiedEventLogEnums.MarketplaceUnifiedItemType.LOOK,
                }
                dispatch = if not FFlagAXUnifiedEventStrictPayloads then 90 else 89
            else
                v10 = v21
                dispatch = 91
            end
        elseif dispatch < 95 then
            if dispatch < 92 then
                if dispatch < 91 then
                    v10 = nil
                    dispatch = 91
                else
                    v9.surface = v10
                    dispatch = if not v19.isOrganicLook then 93 else 92
                end
            elseif dispatch < 93 then
                v9.organicAssetIds = v7
                v9.organicBundleIds = v8
                v9.organicItemPrice = v2
                dispatch = 94
            elseif dispatch < 94 then
                v9.assetIds = v7
                v9.bundleIds = v8
                v9.widgetItemPrice = v2
                dispatch = 94
            else
                table.insert(v5, v9)

                dispatch = if not FFlagAXUnifiedEventStrictPayloads then 97 else 95
            end
        elseif dispatch < 98 then
            if dispatch < 96 then
                dispatch = if v19.isOrganicLook then 97 else 96
            else
                v10 = if dispatch < 97 then getWidgetAttributionFields(v22) else nil
                dispatch = 98
            end
        elseif dispatch < 99 then
            dispatch = if not v10 then 100 else 99
        else
            if not (dispatch < 100) then
                return v5, v6
            end

            v6[#v5] = v10
            dispatch = 100
        end
    end
end