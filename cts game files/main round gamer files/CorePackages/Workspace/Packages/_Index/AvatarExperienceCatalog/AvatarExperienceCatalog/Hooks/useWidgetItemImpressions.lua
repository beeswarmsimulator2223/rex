-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Hooks.useWidgetItemImpressions
-- Decompile time: 3.68 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)

require(Parent.AppCommonLib)
require(Parent.AvatarExperienceCommon)

local SeenImpressionsStore = require(Parent.AvatarExperienceAnalytics).Store.SeenImpressionsStore
local Category = SeenImpressionsStore.Category
local useOnRequestImpressionsSignal = require(AvatarExperienceCatalog.Components.Hooks.useOnRequestImpressionsSignal)

return function(a1)
    -- Line: 61
    -- upvalues: useOnRequestImpressionsSignal (val), React (val), SeenImpressionsStore (val), Category (val)
    -- upvalues: Cryo (val)
    -- types: a1: table
    local v1 = useOnRequestImpressionsSignal()
    local widgetId = a1.widgetId
    local content = a1.content
    local widgetRow = a1.widgetRow
    local itemsPerRow = a1.itemsPerRow
    local widgetAnalyticsInfo = a1.widgetAnalyticsInfo
    local uiTreatmentType = a1.uiTreatmentType
    local reportItemImpression = a1.reportItemImpression
    local buildItemImpressionInfo = a1.buildItemImpressionInfo
    local v2 = {
        widgetId,
        content,
        widgetRow,
        itemsPerRow,
        widgetAnalyticsInfo,
        uiTreatmentType,
        reportItemImpression,
        buildItemImpressionInfo,
    }

    return {
        onRequestImpressionsSignal = v1,
        onImpressionsDetected = React.useCallback(
            function(a1)
                -- Line: 74
                -- upvalues: widgetId (val), SeenImpressionsStore (upval), Category (upval), content (val)
                -- upvalues: buildItemImpressionInfo (val), Cryo (upval), widgetAnalyticsInfo (val), widgetRow (val)
                -- upvalues: itemsPerRow (val), uiTreatmentType (val), reportItemImpression (val)
                -- types: a1: table
                local v1, v2, v3, v4
                local v5 = nil
                local v6 = nil

                for i, j in a1, v5, v6 do
                    v1 = widgetId .. "_" .. j

                    if not SeenImpressionsStore.hasSeen(Category.WidgetItems, v1) then
                        v2 = content[j] or {}

                        if not buildItemImpressionInfo then
                            v4 = if v2.id == nil then nil else tostring(v2.id)
                            v3 = Cryo.Dictionary.join(
                                widgetAnalyticsInfo,
                                {
                                    widgetPosition = widgetRow,
                                    widgetId = widgetId,
                                    itemPosition = j,
                                    itemId = v4,
                                    itemType = v2.type,
                                    widgetAbsPosition = (widgetRow - 1) * itemsPerRow,
                                    uiTreatmentType = uiTreatmentType,
                                }
                            )
                        else
                            v3 = buildItemImpressionInfo(v2, j)
                        end

                        reportItemImpression(v3)
                        SeenImpressionsStore.markSeen(Category.WidgetItems, v1)
                    end
                end
            end,
            v2
        ),
    }
end