-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.normalizeDiscoveryPurchaseEntity
-- Decompile time: 5.98 ms

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local MarketplaceUnifiedAction = (require(script.Parent.UnifiedEventLogEnums)).MarketplaceUnifiedAction
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface

require(Parent.UnifiedEventEnums)

local FFlagUserLibrary = require(Parent.SharedFlags).FFlagUserLibrary
local u24 = {
    "widgetId",
    "widgetType",
    "assetIds",
    "bundleIds",
    "widgetItemIds",
    "organicResultIds",
    "widgetItemPrice",
    "uiTreatmentType",
    "themeId",
    "widgetItemWearAfterPurchase",
    "widgetItemSaveToMyAvatars",
}
local u36 = {
    "assetType",
    "bundleType",
    "organicItemPrice",
    "organicItemWearAfterPurchase",
    "organicItemSaveToMyAvatars",
    "organicAssetIds",
    "organicBundleIds",
}

local function isDiscoverySurface(a1) -- Line: 33; upvalues: UnifiedLoggingSurface (val), FFlagUserLibrary (val)
    local v1 = true

    if a1 ~= UnifiedLoggingSurface.DISCOVERY_HOMEPAGE then
        v1 = true

        if a1 ~= UnifiedLoggingSurface.DISCOVERY_SEARCH_RESULTS then
            v1 = FFlagUserLibrary and a1 == UnifiedLoggingSurface.USER_LIBRARY
        end
    end

    return v1
end

local function isNonEmpty(a1) -- Line: 39
    local v1 = false

    if a1 ~= nil then
        v1 = a1 ~= ""
    end

    return v1
end

return function(a1)
    -- Line: 43
    -- upvalues: MarketplaceUnifiedAction (val), UnifiedLoggingSurface (val), FFlagUserLibrary (val), u36 (val)
    -- upvalues: u24 (val)
    -- types: a1: table
    local action = a1.action
    local v1 = true

    if action ~= MarketplaceUnifiedAction.PURCHASE_SUCCESS then
        v1 = action == MarketplaceUnifiedAction.PURCHASE_ATTEMPT
    end

    if v1 then
        local surface = a1.surface
        local v2 = true

        if surface ~= UnifiedLoggingSurface.DISCOVERY_HOMEPAGE then
            v2 = true

            if surface ~= UnifiedLoggingSurface.DISCOVERY_SEARCH_RESULTS then
                v2 = FFlagUserLibrary and surface == UnifiedLoggingSurface.USER_LIBRARY
            end
        end

        if v2 then
            local widgetId = a1.widgetId
            v2 = false

            if widgetId ~= nil then
                v2 = widgetId ~= ""
            end

            if v2 then
                local widgetType = a1.widgetType
                v2 = false

                if widgetType ~= nil then
                    v2 = widgetType ~= ""
                end

                if v2 then
                    local widgetItemIds = a1.widgetItemIds
                    v2 = false

                    if widgetItemIds ~= nil then
                        v2 = widgetItemIds ~= ""
                    end

                    if v2 then
                        local requestId = a1.requestId
                        v2 = false

                        if requestId ~= nil then
                            v2 = requestId ~= ""
                        end
                    end
                end
            end

            local v3 = table.clone(a1)

            if v2 then
                for k, n in u36 do
                    v3[n] = nil
                end

                return v3
            end

            local organicItemPrice = v3.organicItemPrice or v3.widgetItemPrice
            v3.organicItemPrice = organicItemPrice
            local organicAssetIds = v3.organicAssetIds or v3.assetIds
            v3.organicAssetIds = organicAssetIds
            local organicBundleIds = v3.organicBundleIds or v3.bundleIds
            v3.organicBundleIds = organicBundleIds

            if v3.organicItemWearAfterPurchase == nil then
                v3.organicItemWearAfterPurchase = v3.widgetItemWearAfterPurchase
            end

            if v3.organicItemSaveToMyAvatars == nil then
                v3.organicItemSaveToMyAvatars = v3.widgetItemSaveToMyAvatars
            end

            for i, j in u24 do
                v3[j] = nil
            end

            return v3
        end
    end

    return a1
end