-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.AXUnifiedEventFilter
-- Decompile time: 51.17 ms

local AssetTypeIdStringToName, BundleTypeIdStringToName, v1, v2
local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local UnifiedEventLogEnums = require(script.Parent.UnifiedEventLogEnums)

require(script.Parent.Generated.UnifiedEventTypes)
require(Parent.UnifiedEventEnums)

local MarketplaceUnifiedAction = UnifiedEventLogEnums.MarketplaceUnifiedAction
local MarketplaceUnifiedItemType = UnifiedEventLogEnums.MarketplaceUnifiedItemType
local WidgetUiTreatment = UnifiedEventLogEnums.WidgetUiTreatment
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local sendAXCounterV2 = require(script.Parent.sendAXCounterV2)
local FFlagAXUnifiedImpressionsOnThumbnail = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedImpressionsOnThumbnail
local FFlagAXFixHomeAvatarsUnifiedPurchase = require(Parent.SharedFlags).FFlagAXFixHomeAvatarsUnifiedPurchase
local FFlagAXEnableUnifiedLoggingAvatarMoment = require(Parent.SharedFlags).FFlagAXEnableUnifiedLoggingAvatarMoment
local FFlagUserLibrary = require(Parent.SharedFlags).FFlagUserLibrary
local FFlagAXUnifiedEventCounters = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedEventCounters
local u58 = game:DefineFastFlag("AXSendPurchaseAttempt", false)
local u64 = game:DefineFastFlag("AXUnifiedFilterWidgetLoadedAndUIImpression", false)
local u70 = game:DefineFastFlag("AXAlignUnifiedFilterSearchKeyword", false)
local u71 = {}
local u72 = {AssetTypeIdStringToName = {}, BundleTypeIdStringToName = {}}

for i, j in (Enum.BundleType:GetEnumItems()) do
    BundleTypeIdStringToName = u72.BundleTypeIdStringToName
    v1 = tostring(j.Value)
    BundleTypeIdStringToName[v1] = j.Name
end

for k, n in (Enum.AvatarAssetType:GetEnumItems()) do
    AssetTypeIdStringToName = u72.AssetTypeIdStringToName
    v2 = tostring(n.Value)
    AssetTypeIdStringToName[v2] = n.Name
end

function u71.hasOrganicData(a1) -- Line: 50
    if not a1.assetType
        and not a1.bundleType
        and not a1.organicItemPrice
        and not a1.organicItemWearAfterPurchase
        and not a1.organicItemSaveToMyAvatars
        and not a1.organicAssetIds
        and not a1.organicBundleIds then
        return false
    end

    return true
end

function u71.hasWidgetData(a1) -- Line: 66
    if not a1.widgetId
        and not a1.widgetType
        and not a1.assetIds
        and not a1.bundleIds
        and not a1.widgetItemIds
        and not a1.organicResultIds
        and not a1.widgetItemPrice
        and not a1.uiTreatmentType
        and not a1.themeId
        and not a1.widgetItemWearAfterPurchase
        and not a1.widgetItemSaveToMyAvatars then
        return false
    end

    return true
end

function u71.hasUiElementData(a1) -- Line: 87
    if a1.elementName then
        return true
    end

    return false
end

function u71.hasItemId(a1)
    -- Line: 95
    -- upvalues: FFlagAXEnableUnifiedLoggingAvatarMoment (val), MarketplaceUnifiedAction (val), u64 (val)
    local action = a1.action
    local itemId = a1.itemId

    if FFlagAXEnableUnifiedLoggingAvatarMoment and action == MarketplaceUnifiedAction.PAGE_EXIT then
        return true
    end

    if action ~= MarketplaceUnifiedAction.UNDEFINED_ACTION
        and action ~= MarketplaceUnifiedAction.UI_ELEMENT_CLICK
        and action ~= MarketplaceUnifiedAction.PAGE_VIEW
        and action ~= MarketplaceUnifiedAction.WIDGET_IMPRESSION then
        local v1

        if not u64 then
            v1 = false

            if itemId ~= nil then
                v1 = itemId ~= ""
            end

            return v1
        end

        if action ~= MarketplaceUnifiedAction.UI_ELEMENT_IMPRESSION
            and action ~= MarketplaceUnifiedAction.WIDGET_LOADED then
            v1 = false

            if itemId ~= nil then
                v1 = itemId ~= ""
            end

            return v1
        end

        return true
    end

    return true
end

function u71.hasValidItemType(a1)
    -- Line: 122
    -- upvalues: MarketplaceUnifiedItemType (val), FFlagAXEnableUnifiedLoggingAvatarMoment (val)
    -- upvalues: MarketplaceUnifiedAction (val), u64 (val)
    local v1
    local itemType = a1.itemType

    if itemType ~= MarketplaceUnifiedItemType.UNDEFINED_ITEM_TYPE and itemType ~= nil then
        local v2 = true

        if itemType ~= MarketplaceUnifiedItemType.ASSET then
            v2 = true

            if itemType ~= MarketplaceUnifiedItemType.BUNDLE then
                v2 = itemType == MarketplaceUnifiedItemType.LOOK
            end
        end

        return v2
    end

    local action = a1.action

    if FFlagAXEnableUnifiedLoggingAvatarMoment and action == MarketplaceUnifiedAction.PAGE_EXIT then
        return true
    end

    if not u64 then
        v1 = true

        if action ~= MarketplaceUnifiedAction.UI_ELEMENT_CLICK then
            v1 = true

            if action ~= MarketplaceUnifiedAction.PAGE_VIEW then
                v1 = action == MarketplaceUnifiedAction.WIDGET_IMPRESSION
            end
        end

        return v1
    end

    v1 = true

    if action ~= MarketplaceUnifiedAction.UI_ELEMENT_CLICK then
        v1 = true

        if action ~= MarketplaceUnifiedAction.UI_ELEMENT_IMPRESSION then
            v1 = true

            if action ~= MarketplaceUnifiedAction.PAGE_VIEW then
                v1 = true

                if action ~= MarketplaceUnifiedAction.WIDGET_IMPRESSION then
                    v1 = action == MarketplaceUnifiedAction.WIDGET_LOADED
                end
            end
        end
    end

    return v1
end

function u71.hasValidAction(a1) -- Line: 148; upvalues: MarketplaceUnifiedAction (val)
    local action = a1.action
    local v1 = false

    if action ~= nil then
        v1 = action ~= MarketplaceUnifiedAction.UNDEFINED_ACTION
    end

    return v1
end

function u71.hasValidSurface(a1) -- Line: 153; upvalues: UnifiedLoggingSurface (val)
    local surface = a1.surface
    local v1 = false

    if surface ~= nil then
        v1 = surface ~= UnifiedLoggingSurface.UNDEFINED_SURFACE
    end

    return v1
end

function u71.hasRequestIdForWidgetLog(a1) -- Line: 158; upvalues: u71 (val)
    if not u71.hasWidgetData(a1) then
        return true
    end

    local v1 = false

    if a1.requestId ~= nil then
        v1 = a1.requestId ~= ""
    end

    return v1
end

function u71.hasValidSizeAndPosition(a1)
    -- Line: 168
    -- upvalues: FFlagAXFixHomeAvatarsUnifiedPurchase (val), MarketplaceUnifiedAction (val), UnifiedLoggingSurface (val)
    -- upvalues: FFlagUserLibrary (val), FFlagAXEnableUnifiedLoggingAvatarMoment (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9
    local action = a1.action

    if FFlagAXFixHomeAvatarsUnifiedPurchase and action == MarketplaceUnifiedAction.PURCHASE_SUCCESS then
        if a1.surface ~= UnifiedLoggingSurface.DISCOVERY_HOMEPAGE
            and a1.surface ~= UnifiedLoggingSurface.DISCOVERY_SEARCH_RESULTS then
            if FFlagUserLibrary and a1.surface == UnifiedLoggingSurface.USER_LIBRARY then
                return true
            end

            if FFlagAXEnableUnifiedLoggingAvatarMoment
                and action == MarketplaceUnifiedAction.PURCHASE_SUCCESS
                and a1.surface == UnifiedLoggingSurface.SHOP_AVATAR_MOMENT then
                return true
            end

            if action ~= MarketplaceUnifiedAction.ITEM_IMPRESSION
                and action ~= MarketplaceUnifiedAction.ITEM_SELECTED
                and action ~= MarketplaceUnifiedAction.ITEM_DESELECTED
                and action ~= MarketplaceUnifiedAction.PURCHASE_SUCCESS then
                if action ~= MarketplaceUnifiedAction.WIDGET_IMPRESSION then
                    return true
                end

                v2 = a1.gridPositionRow or 0
                v3 = a1.gridPositionColumn or 0
                v4 = false

                if v2 > 0 then
                    v4 = v3 == 1
                end

                return v4
            end

            v2 = a1.screenSizeWidth or 0
            v3 = a1.screenSizeHeight or 0
            v4 = false

            if v2 > 0 then
                v4 = v3 > 0
            end

            v5 = a1.elementSizeWidth or 0
            v6 = a1.elementSizeHeight or 0
            v7 = false

            if v5 > 0 then
                v7 = v6 > 0
            end

            v8 = a1.gridPositionRow or 0
            v9 = a1.gridPositionColumn or 0
            v1 = false

            if v8 > 0 then
                v1 = v9 > 0
            end

            return v4 and v7 and v1
        end

        return true
    end

    if FFlagAXEnableUnifiedLoggingAvatarMoment
        and action == MarketplaceUnifiedAction.PURCHASE_SUCCESS
        and a1.surface == UnifiedLoggingSurface.SHOP_AVATAR_MOMENT then
        return true
    end

    if action ~= MarketplaceUnifiedAction.ITEM_IMPRESSION
        and action ~= MarketplaceUnifiedAction.ITEM_SELECTED
        and action ~= MarketplaceUnifiedAction.ITEM_DESELECTED
        and action ~= MarketplaceUnifiedAction.PURCHASE_SUCCESS then
        if action ~= MarketplaceUnifiedAction.WIDGET_IMPRESSION then
            return true
        end

        v2 = a1.gridPositionRow or 0
        v3 = a1.gridPositionColumn or 0
        v4 = false

        if v2 > 0 then
            v4 = v3 == 1
        end

        return v4
    end

    v2 = a1.screenSizeWidth or 0
    v3 = a1.screenSizeHeight or 0
    v4 = false

    if v2 > 0 then
        v4 = v3 > 0
    end

    v5 = a1.elementSizeWidth or 0
    v6 = a1.elementSizeHeight or 0
    v7 = false

    if v5 > 0 then
        v7 = v6 > 0
    end

    v8 = a1.gridPositionRow or 0
    v9 = a1.gridPositionColumn or 0
    v1 = false

    if v8 > 0 then
        v1 = v9 > 0
    end

    return v4 and v7 and v1
end

function u71.hasValidFilter(a1)
    -- Line: 220
    -- upvalues: u70 (val), MarketplaceUnifiedAction (val), UnifiedLoggingSurface (val)
    -- upvalues: FFlagAXUnifiedImpressionsOnThumbnail (val), FFlagAXEnableUnifiedLoggingAvatarMoment (val)
    -- upvalues: UnifiedEventLogEnums (val)
    local v1, v2, v3
    local surface = a1.surface
    local keyword = a1.keyword
    local category = a1.category
    local subcategory = a1.subcategory
    local filterPriceMin = a1.filterPriceMin
    local filterPriceMax = a1.filterPriceMax
    local filterPrice = a1.filterPrice
    local filterCreatorsName = a1.filterCreatorsName
    local filterCreators = a1.filterCreators

    if u70 and keyword ~= nil then
        if keyword == "" then
            return false
        end

        if a1.action ~= MarketplaceUnifiedAction.PURCHASE_ATTEMPT
            and a1.action ~= MarketplaceUnifiedAction.PURCHASE_SUCCESS then
            v1 = true

            if surface ~= UnifiedLoggingSurface.SEARCH_RESULTS then
                v1 = surface == UnifiedLoggingSurface.ITEM_DETAILS
            end

            return v1
        end

        return true
    end

    v1 = true

    if category == nil or category == "" then
        if not FFlagAXUnifiedImpressionsOnThumbnail then
            v2 = true

            if a1.action ~= MarketplaceUnifiedAction.WIDGET_IMPRESSION then
                v2 = true

                if a1.action ~= MarketplaceUnifiedAction.UI_ELEMENT_CLICK then
                    v2 = true

                    if a1.action ~= MarketplaceUnifiedAction.PAGE_VIEW then
                        v2 = true

                        if a1.action ~= MarketplaceUnifiedAction.PURCHASE_ATTEMPT then
                            v2 = FFlagAXEnableUnifiedLoggingAvatarMoment
                                and a1.action == MarketplaceUnifiedAction.PAGE_EXIT
                        end
                    end
                end
            end

            v1 = v2
        end
    elseif subcategory ~= nil and subcategory == "" then
        v1 = false
    end

    v2 = true

    if not u70 then
        if keyword or surface == UnifiedLoggingSurface.SEARCH_RESULTS then
            v3 = false

            if surface == UnifiedLoggingSurface.SEARCH_RESULTS then
                v3 = false

                if keyword ~= nil then
                    v3 = keyword ~= ""
                end
            end

            v2 = v3
        end
    end

    v3 = true

    if not filterPriceMin then
        if filterPriceMax and filterPriceMax ~= "" then
            v3 = filterPrice == UnifiedEventLogEnums.FiltersPrice.PRICE_RANGE
        end
    elseif filterPriceMin ~= "" or filterPriceMax and filterPriceMax ~= "" then
        v3 = filterPrice == UnifiedEventLogEnums.FiltersPrice.PRICE_RANGE
    end

    local v4 = true

    if filterCreatorsName and filterCreatorsName ~= "" then
        v4 = filterCreators == UnifiedEventLogEnums.FiltersCreators.CREATORS_BY_USERNAME
    end

    return v2 and v1 and v3 and v4
end

local function isValidPrice(a1) -- Line: 293
    local v1 = tonumber(a1)
    local v2 = false

    if v1 ~= nil then
        v2 = v1 >= 0
    end

    return v2
end

function u71.hasValidEntityData(a1)
    -- Line: 298
    -- upvalues: UnifiedLoggingSurface (val), u58 (val), MarketplaceUnifiedAction (val), u71 (val)
    -- upvalues: FFlagAXUnifiedEventCounters (val), MarketplaceUnifiedItemType (val), u72 (val), WidgetUiTreatment (val)
    local v1, v2, v3, v4, v5, v6, v7

    if a1.surface == UnifiedLoggingSurface.CUSTOMIZE then
        return true
    end

    if u58 and a1.action == MarketplaceUnifiedAction.PURCHASE_ATTEMPT then
        return true
    end

    local v8 = 0
    local v9 = u71.hasOrganicData(a1)
    local v10 = u71.hasWidgetData(a1)
    local v11 = u71.hasUiElementData(a1)

    if v9 then
        v8 = v8 + 1
    end

    if v10 then
        v8 = v8 + 1
    end

    if v11 then
        v8 = v8 + 1
    end

    if v8 ~= 1 then
        return false
    end

    if v9 then
        if not FFlagAXUnifiedEventCounters then
            v3 = false

            if a1.organicItemPrice ~= nil then
                v3 = 0 <= a1.organicItemPrice
            end
        else
            v5 = tonumber(a1.organicItemPrice)
            v3 = false

            if v5 ~= nil then
                v3 = v5 >= 0
            end
        end

        if not v3 then
            return false
        end

        if a1.itemType ~= MarketplaceUnifiedItemType.LOOK then
            local assetType = a1.assetType
                and u72.AssetTypeIdStringToName[tostring(a1.assetType)] ~= nil
            local bundleType = a1.bundleType
                and u72.BundleTypeIdStringToName[tostring(a1.bundleType)] ~= nil

            if not assetType and not bundleType then
                return false
            end

            return true
        end

        if a1.action == MarketplaceUnifiedAction.PURCHASE_ATTEMPT then
            return true
        end

        if not a1.organicAssetIds then
            v4 = false
        else
            v4 = true

            if a1.organicAssetIds == "" then
                v4 = false
            end
        end

        if not a1.organicBundleIds then
            v5 = false
        else
            v5 = true

            if a1.organicBundleIds == "" then
                v5 = false
            end
        end

        return v4 or v5
    end

    if not v10 then
        if v11 then
            v3 = false

            if a1.elementName ~= nil then
                v3 = a1.elementName ~= ""
            end

            return v3
        end

        return false
    end

    v3 = false

    if a1.widgetId ~= nil then
        v3 = a1.widgetId ~= ""
    end

    v4 = false

    if a1.widgetType ~= nil then
        v4 = a1.widgetType ~= ""
    end

    if not a1.widgetItemIds then
        v5 = false
    else
        v5 = true

        if a1.widgetItemIds == "" then
            v5 = false
        end
    end

    if not a1.assetIds then
        v6 = false
    else
        v6 = true

        if a1.assetIds == "" then
            v6 = false
        end
    end

    if not a1.bundleIds then
        v7 = false
    else
        v7 = true

        if a1.bundleIds == "" then
            v7 = false
        end
    end

    local v12 = if a1.itemType ~= MarketplaceUnifiedItemType.LOOK then
        true
    else
        if a1.action == MarketplaceUnifiedAction.PURCHASE_ATTEMPT then true else v6 or v7

    if not a1.uiTreatmentType then
        v1 = false
    else
        v1 = true

        if a1.uiTreatmentType == WidgetUiTreatment.UNKNOWN_WIDGET_UI then
            v1 = false
        end
    end

    local v13 = a1.widgetType == "ThemedAvatarItemsWidget"
    local v14 = false

    if a1.themeId ~= nil then
        v14 = a1.themeId ~= ""
    end

    if not FFlagAXUnifiedEventCounters then
        v2 = false

        if a1.widgetItemPrice ~= nil then
            v2 = 0 <= a1.widgetItemPrice
        end
    else
        local v15 = tonumber(a1.widgetItemPrice)
        v2 = false

        if v15 ~= nil then
            v2 = v15 >= 0
        end
    end

    if a1.action == MarketplaceUnifiedAction.WIDGET_IMPRESSION then
        v2 = true
    end

    return v3 and v4 and v5 and v12 and v1 and (if not v13 then true else v14) and v2
end

function u71.filter(a1, a2)
    -- Line: 422
    -- upvalues: u71 (val), FFlagAXUnifiedEventCounters (val), MarketplaceUnifiedAction (val), sendAXCounterV2 (val)
    -- upvalues: UnifiedLoggingSurface (val)
    -- types: a2: table?
    local v1 = u71.hasItemId(a1)
    local v2 = u71.hasValidItemType(a1)
    local v3 = u71.hasValidAction(a1)
    local v4 = u71.hasValidSurface(a1)
    local v5 = u71.hasRequestIdForWidgetLog(a1)
    local v6 = u71.hasValidSizeAndPosition(a1)
    local v7 = u71.hasValidFilter(a1)
    local v8 = u71.hasValidEntityData(a1)
    local v9 = v1 and v2 and v3 and v4 and v5 and v6 and v7 and v8

    if FFlagAXUnifiedEventCounters and a2 ~= nil and a2.skipReporting then
        return v9
    end

    if not v9 then
        local v10 = ""

        if not v1 then
            v10 = v10 .. "hasItemId "
        end

        if not v2 then
            v10 = v10 .. "hasValidItemType "
        end

        if not v3 then
            v10 = v10 .. "hasValidAction "
        end

        if not v4 then
            v10 = v10 .. "hasValidSurface "
        end

        if not v5 then
            v10 = v10 .. "hasRequestIdForWidgetLog "
        end

        if not v6 then
            v10 = v10 .. "hasValidSizeAndPosition "
        end

        if not v7 then
            v10 = v10 .. "hasValidFilter "
        end

        if not v8 then
            v10 = v10 .. "hasValidEntityData "
        end

        if a1.action == MarketplaceUnifiedAction.ITEM_IMPRESSION then
            warn("Failed to send unified impression event. Failing Check(s): " .. v10)
        elseif a1.action == MarketplaceUnifiedAction.ITEM_SELECTED then
            warn("Failed to send unified click event. Failing Check(s): " .. v10)
        elseif a1.action ~= MarketplaceUnifiedAction.PURCHASE_SUCCESS then
            warn("Failed to send unified event. Failing Check(s): " .. v10)
        else
            warn("Failed to send unified purchase event. Failing Check(s): " .. v10)
        end
    end

    sendAXCounterV2(
        "AXUnifiedFilter",
        {
            success = tostring(v9),
            action = tostring(a1.action or MarketplaceUnifiedAction.UNDEFINED_ACTION),
            surface = tostring(a1.surface or UnifiedLoggingSurface.UNDEFINED_SURFACE),
            hasItemId = tostring(v1),
            hasValidItemType = tostring(v2),
            hasValidAction = tostring(v3),
            hasValidSurface = tostring(v4),
            hasRequestIdForWidgetLog = tostring(v5),
            hasValidSizeAndPosition = tostring(v6),
            hasValidFilter = tostring(v7),
            hasValidEntityData = tostring(v8),
        }
    )

    return v9
end

return u71