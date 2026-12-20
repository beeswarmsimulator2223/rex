-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Utils.getCatalogItemUnifiedLoggingFields
-- Decompile time: 13.71 ms

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent
local Cryo = require(Parent.Cryo)

require(Parent.AvatarExperienceCommon)

local ItemTypeEnum = require(Parent.AvatarExperienceModel).Enums.ItemTypeEnum
require(AvatarExperienceAnalytics.Generated.UnifiedEventTypes)

local getMarketplaceUnifiedItemType = require(AvatarExperienceAnalytics.Utils.getMarketplaceUnifiedItemType)
local getMarketplaceUnifiedLookType = require(AvatarExperienceAnalytics.Utils.getMarketplaceUnifiedLookType)
local getMarketplaceUnifiedAssetType = require(AvatarExperienceAnalytics.Utils.getMarketplaceUnifiedAssetType)
local getMarketplaceUnifiedBundleType = require(AvatarExperienceAnalytics.Utils.getMarketplaceUnifiedBundleType)
local getItemSelectionAction = require(AvatarExperienceAnalytics.Utils.getItemSelectionAction)
local getTimedOptionForItemData = require(AvatarExperienceAnalytics.Utils.getTimedOptionForItemData)
local UnifiedEventLoggingUtils = require(AvatarExperienceAnalytics.Utils.UnifiedEventLoggingUtils)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlags.FFlagAXUnifiedEventStrictPayloads
local FFlagAXEditorRecommendedItemsUnifiedImpressions = AvatarExperienceFlags.FFlagAXEditorRecommendedItemsUnifiedImpressions

local function joinIds(a1) -- Line: 71; types: a1: table?
    if a1 then
        return (table.concat(a1, ","))
    end

    return nil
end

local function isReadyToLog(a1) -- Line: 75; upvalues: ItemTypeEnum (val); types: a1: table
    local v1
    local itemType = a1.itemType
    local itemData = a1.itemData
    local lookData = a1.lookData
    local hydratedContent = a1.hydratedContent
    local v2 = nil
    local v3 = nil
    local v4 = nil

    if not a1.widgetAnalyticsInfo then
        if a1.isOrganic then
            if itemType ~= ItemTypeEnum.Look then
                if not itemData then
                    v2 = false
                else
                    v1 = true

                    if itemData.lowestPrice == nil then
                        v1 = itemData.priceInRobux ~= nil
                    end

                    v2 = v1
                end

                v3 = a1.itemId ~= nil

                if not itemData then
                    v4 = false
                else
                    v1 = true

                    if itemData.assetType == nil then
                        v1 = false

                        if itemData.bundleType ~= nil then
                            v1 = itemData.bundleType ~= "AvatarAnimations"
                        end
                    end

                    v4 = v1
                end
            else
                v2 = if not lookData then false else lookData.totalPrice ~= nil
                v3 = a1.itemId ~= nil
                v4 = true
            end
        end
    else
        v2 = if itemType ~= ItemTypeEnum.Look then
            if not hydratedContent then false else hydratedContent.price ~= nil
        else
            if not lookData then false else lookData.totalPrice ~= nil
        v3 = a1.widgetAnalyticsInfo.itemId ~= nil
        v4 = true
    end

    v1 = false

    if v2 == true then
        v1 = false

        if v3 == true then
            v1 = v4 == true
        end
    end

    return v1
end

local function buildFields(a1)
    -- Line: 111
    -- upvalues: FFlagAXUnifiedEventStrictPayloads (val), getMarketplaceUnifiedAssetType (val)
    -- upvalues: getMarketplaceUnifiedBundleType (val), getMarketplaceUnifiedItemType (val)
    -- upvalues: getItemSelectionAction (val), FFlagAXEditorRecommendedItemsUnifiedImpressions (val)
    -- upvalues: getMarketplaceUnifiedLookType (val), UnifiedEventLoggingUtils (val), getTimedOptionForItemData (val)
    -- upvalues: Cryo (val)
    -- types: a1: table
    local assetIds_2, assetIds_4, bundleIds_2, bundleIds_4
    local itemData = a1.itemData
    local lookData = a1.lookData
    local hydratedContent = a1.hydratedContent
    local assetAndBundleIds = a1.assetAndBundleIds
    local isOrganic = a1.isOrganic
    local widgetAnalyticsInfo = a1.widgetAnalyticsInfo
    local v1 = widgetAnalyticsInfo

    if not v1 then
        v1 = {}
        local itemId_2 = if not FFlagAXUnifiedEventStrictPayloads or a1.itemId == nil then
            a1.itemId
        else
            tostring(a1.itemId)
        v1.itemId = itemId_2
        v1.assetType = if not itemData then
            nil
        else
            if not FFlagAXUnifiedEventStrictPayloads then
                itemData.assetType
            else
                getMarketplaceUnifiedAssetType(itemData.assetType)
        v1.bundleType = if not itemData then
            nil
        else
            if not FFlagAXUnifiedEventStrictPayloads then
                itemData.bundleType
            else
                getMarketplaceUnifiedBundleType(itemData.bundleType)
        v1.gridPositionRow = a1.gridPositionRow
        v1.gridPositionColumn = a1.gridPositionColumn
        v1.itemPosition = a1.itemPosition
    end

    local v2 = {itemType = getMarketplaceUnifiedItemType(a1.itemType)}
    v2.action = getItemSelectionAction(a1.isSelected == true)
    v2.category = a1.impressionsCategory
    v2.subcategory = a1.impressionsSubcategory
    v2.taxonomyId = a1.impressionsTaxonomyId
    v2.section = if not FFlagAXEditorRecommendedItemsUnifiedImpressions then nil else a1.section
    v2.gridPositionRow = if not FFlagAXUnifiedEventStrictPayloads then
        nil
    else
        if v1.gridPositionRow ~= nil then nil else a1.gridPositionRow
    v2.gridPositionColumn = if not FFlagAXUnifiedEventStrictPayloads then
        nil
    else
        if v1.gridPositionColumn ~= nil then nil else a1.gridPositionColumn

    if not widgetAnalyticsInfo or not assetAndBundleIds then
        assetIds_2 = nil
    elseif not FFlagAXUnifiedEventStrictPayloads then
        assetIds_2 = assetAndBundleIds.assetIds
    else
        local assetIds = assetAndBundleIds.assetIds
        assetIds_2 = if not assetIds then nil else table.concat(assetIds, ",")
    end

    v2.assetIds = assetIds_2

    if not widgetAnalyticsInfo or not assetAndBundleIds then
        bundleIds_2 = nil
    elseif not FFlagAXUnifiedEventStrictPayloads then
        bundleIds_2 = assetAndBundleIds.bundleIds
    else
        local bundleIds = assetAndBundleIds.bundleIds
        bundleIds_2 = if not bundleIds then nil else table.concat(bundleIds, ",")
    end

    v2.bundleIds = bundleIds_2

    if not isOrganic or not assetAndBundleIds then
        assetIds_4 = nil
    elseif not FFlagAXUnifiedEventStrictPayloads then
        assetIds_4 = assetAndBundleIds.assetIds
    else
        local assetIds_3 = assetAndBundleIds.assetIds
        assetIds_4 = if not assetIds_3 then nil else table.concat(assetIds_3, ",")
    end

    v2.organicAssetIds = assetIds_4

    if not isOrganic or not assetAndBundleIds then
        bundleIds_4 = nil
    elseif not FFlagAXUnifiedEventStrictPayloads then
        bundleIds_4 = assetAndBundleIds.bundleIds
    else
        local bundleIds_3 = assetAndBundleIds.bundleIds
        bundleIds_4 = if not bundleIds_3 then nil else table.concat(bundleIds_3, ",")
    end

    v2.organicBundleIds = bundleIds_4
    v2.organicLookType = if not isOrganic then
        nil
    else
        if not lookData then
            nil
        else
            if not lookData.lookType then
                nil
            else
                if not FFlagAXUnifiedEventStrictPayloads then
                    UnifiedEventLoggingUtils.formatLookTypeAttribute(lookData.lookType)
                else
                    getMarketplaceUnifiedLookType(lookData.lookType)
    v2.widgetLookType = if not lookData then
        nil
    else
        if not lookData.lookType then
            nil
        else
            if isOrganic then
                nil
            else
                if not FFlagAXUnifiedEventStrictPayloads then
                    UnifiedEventLoggingUtils.formatLookTypeAttribute(lookData.lookType)
                else
                    getMarketplaceUnifiedLookType(lookData.lookType)
    v2.organicItemPrice = if not isOrganic then
        nil
    else
        if not lookData then
            if not itemData then nil else itemData.lowestPrice or itemData.priceInRobux
        else
            lookData.totalPrice
    v2.widgetItemPrice = if not widgetAnalyticsInfo then
        nil
    else
        if not lookData then
            if not hydratedContent then nil else hydratedContent.price
        else
            lookData.totalPrice
    v2.organicTimedOption = if not isOrganic then
        nil
    else
        if not itemData then nil else getTimedOptionForItemData(itemData)
    v2.widgetTimedOption = if isOrganic then
        nil
    else
        if not itemData then nil else getTimedOptionForItemData(itemData)
    v2.widgetAssetType = if isOrganic then
        nil
    else
        if not itemData then
            nil
        else
            if not FFlagAXUnifiedEventStrictPayloads then
                itemData.assetType
            else
                getMarketplaceUnifiedAssetType(itemData.assetType)
    v2.widgetBundleType = if isOrganic then
        nil
    else
        if not itemData then
            nil
        else
            if not FFlagAXUnifiedEventStrictPayloads then
                itemData.bundleType
            else
                getMarketplaceUnifiedBundleType(itemData.bundleType)

    return (Cryo.Dictionary.join(v1, v2))
end

return function(a1) -- Line: 224; upvalues: isReadyToLog (val), buildFields (val); types: a1: table
    if not isReadyToLog(a1) then
        return nil
    end

    return (buildFields(a1))
end