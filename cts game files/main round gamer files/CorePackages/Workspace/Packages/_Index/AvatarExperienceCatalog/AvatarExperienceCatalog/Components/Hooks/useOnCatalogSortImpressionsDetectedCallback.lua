-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Hooks.useOnCatalogSortImpressionsDetectedCallback
-- Decompile time: 3.95 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)

require(Parent.AvatarExperienceCommon)

local ItemTypeEnum = require(Parent.AvatarExperienceModel).Enums.ItemTypeEnum
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local ImpressionEnums = AvatarExperienceAnalytics.Enums.ImpressionEnums
local sendAXCounterV2 = AvatarExperienceAnalytics.sendAXCounterV2
local FFlagAXDeferLookImpressionsForHydration = (require(Parent.AvatarExperienceFlags)).FFlagAXDeferLookImpressionsForHydration
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore

require(AvatarExperienceCatalog.Components.ResultsList.WidgetListInfoViewModel)

local selectHydratedWidgetData = require(AvatarExperienceCatalog.State.Selectors.selectHydratedWidgetData)
local Constants = require(AvatarExperienceCatalog.Constants)
local useCatalogPageMonolithDependencies = require(AvatarExperienceCatalog.Providers.useCatalogPageMonolithDependencies)

return function(a1)
    -- Line: 61
    -- upvalues: useCatalogPageMonolithDependencies (val), useStore (val), React (val), selectHydratedWidgetData (val)
    -- upvalues: ItemTypeEnum (val), FFlagAXDeferLookImpressionsForHydration (val), sendAXCounterV2 (val)
    -- upvalues: Constants (val), Cryo (val), ImpressionEnums (val)
    -- types: a1: table
    local id
    local catalogAnalytics = useCatalogPageMonolithDependencies().catalogAnalytics
    local widgetInfo = a1.widgetInfo
    local widgetAnalyticsInfo = a1.widgetAnalyticsInfo
    local widgetRow = a1.widgetRow
    local itemsPerRow = a1.itemsPerRow
    local uiTreatmentType = a1.uiTreatmentType
    local u10 = useStore()

    if not widgetInfo then
        id = ""
    else
        id = widgetInfo.id

        if not id then
            id = ""
        end
    end

    local content = if not widgetInfo then nil else widgetInfo.content

    return React.useCallback(
        function(a1)
            -- Line: 80
            -- upvalues: selectHydratedWidgetData (upval), u10 (val), ItemTypeEnum (upval), content (val)
            -- upvalues: FFlagAXDeferLookImpressionsForHydration (upval), sendAXCounterV2 (upval), Constants (upval)
            -- upvalues: widgetRow (val), id (val), itemsPerRow (val), uiTreatmentType (val), catalogAnalytics (val)
            -- upvalues: Cryo (upval), widgetAnalyticsInfo (val), ImpressionEnums (upval)
            -- types: a1: table
            local lookType, v1, v2, v3, v4, v5
            local u48 = nil

            local function getHydratedLooks()
                -- Line: 86
                -- upvalues: u48 (ref), selectHydratedWidgetData (upval), u10 (upval), ItemTypeEnum (upval)
                if u48 ~= nil then
                    return u48
                end

                local v1 = selectHydratedWidgetData(u10:getState())
                u48 = v1 and v1[ItemTypeEnum.Look] or false

                return u48
            end

            local v6 = nil
            local v7 = nil

            for i, j in a1, v6, v7 do
                v4 = content and content[j] or {}
                v5 = if v4.id == nil then nil else tostring(v4.id)
                v1 = v4.type == ItemTypeEnum.Look
                lookType = nil

                if v1 then
                    if u48 == nil then
                        v3 = selectHydratedWidgetData(u10:getState())
                        u48 = v3 and v3[ItemTypeEnum.Look] or false
                    end

                    v2 = u48
                    v3 = v2 and v2[v5]
                    lookType = if not v3 then
                        nil
                    else
                        if not v3.lookType then nil else v3.lookType
                end

                if FFlagAXDeferLookImpressionsForHydration and v1 and lookType == nil then
                    sendAXCounterV2(Constants.COUNTERS.LookImpressionMissingLookType)
                end

                v2 = {
                    widgetPosition = widgetRow,
                    widgetId = id,
                    itemPosition = j,
                    itemId = v5,
                    itemType = v4.type,
                    lookType = lookType,
                    widgetAbsPosition = (widgetRow - 1) * itemsPerRow,
                    uiTreatmentType = uiTreatmentType,
                }
                catalogAnalytics.widgetInteractionV2(Cryo.Dictionary.join(widgetAnalyticsInfo, v2), ImpressionEnums.ActionType.ITEM_IMPRESSION)
            end
        end,
        {
            id,
            content,
            widgetAnalyticsInfo,
            widgetRow,
            itemsPerRow,
            uiTreatmentType,
            u10,
            catalogAnalytics,
        }
    )
end