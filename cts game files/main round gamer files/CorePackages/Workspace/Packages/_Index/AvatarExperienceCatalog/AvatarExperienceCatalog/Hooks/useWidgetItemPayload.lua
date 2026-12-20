-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Hooks.useWidgetItemPayload
-- Decompile time: 1.53 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)

require(Parent.AvatarExperienceCommon)

local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local FFlagAXUnifiedEventStrictPayloads = (require(Parent.AvatarExperienceFlags)).FFlagAXUnifiedEventStrictPayloads

return function(a1)
    -- Line: 38
    -- upvalues: React (val), Cryo (val), FFlagAXUnifiedEventStrictPayloads (val), AvatarExperienceAnalytics (val)
    -- types: a1: table
    return React.useMemo(
        function()
            -- Line: 40
            -- upvalues: Cryo (upval), a1 (val), FFlagAXUnifiedEventStrictPayloads (upval)
            -- upvalues: AvatarExperienceAnalytics (upval)
            local join = Cryo.Dictionary.join
            local widgetAnalyticsInfo = a1.widgetAnalyticsInfo or {}
            local v1 = {
                action = a1.action,
                itemId = a1.itemId,
                itemType = a1.itemType,
                itemPosition = a1.itemPosition,
                gridPositionRow = a1.gridPositionRow,
                gridPositionColumn = a1.gridPositionColumn,
                uiTreatmentType = a1.uiTreatmentType,
                themeId = a1.themeId,
                category = a1.category,
                subcategory = a1.subcategory,
                taxonomyId = a1.taxonomyId,
                widgetItemPrice = a1.widgetItemPrice,
                widgetTimedOption = a1.widgetTimedOption,
            }
            local widgetAssetType = if not FFlagAXUnifiedEventStrictPayloads then
                a1.widgetAssetType
            else
                AvatarExperienceAnalytics.Utils.getMarketplaceUnifiedAssetType(a1.widgetAssetType)
            v1.widgetAssetType = widgetAssetType
            local widgetBundleType = if not FFlagAXUnifiedEventStrictPayloads then
                a1.widgetBundleType
            else
                AvatarExperienceAnalytics.Utils.getMarketplaceUnifiedBundleType(a1.widgetBundleType)
            v1.widgetBundleType = widgetBundleType
            v1.widgetLookType = a1.widgetLookType
            v1.assetIds = a1.assetIds
            v1.bundleIds = a1.bundleIds

            return join(widgetAnalyticsInfo, v1)
        end,
        {
            a1.action,
            a1.widgetAnalyticsInfo,
            a1.itemId,
            a1.itemType,
            a1.itemPosition,
            a1.gridPositionRow,
            a1.gridPositionColumn,
            a1.uiTreatmentType,
            a1.themeId,
            a1.category,
            a1.subcategory,
            a1.taxonomyId,
            a1.widgetItemPrice,
            a1.widgetTimedOption,
            a1.widgetAssetType,
            a1.widgetBundleType,
            a1.widgetLookType,
            a1.assetIds,
            a1.bundleIds,
        }
    )
end