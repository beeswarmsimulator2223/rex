-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Hooks.useAddUnifiedLoggingToCatalogSortEffect
-- Decompile time: 4.47 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local HttpService = game:GetService("HttpService")
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)

require(Parent.AvatarExperienceCommon)

local FFlagAXSduiSeeAllClickLogging = (require(Parent.AvatarExperienceFlags)).FFlagAXSduiSeeAllClickLogging
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local UnifiedEventLogConstants = AvatarExperienceAnalytics.UnifiedEventLogConstants
local addUnifiedEventLogging = AvatarExperienceAnalytics.addUnifiedEventLogging
local WidgetConstants = require(AvatarExperienceCatalog.WidgetConstants)
local WidgetIxpLayerMap = require(AvatarExperienceCatalog.Utils.WidgetIxpLayerMap)

require(AvatarExperienceCatalog.Components.ResultsList.WidgetListInfoViewModel)

return function(a1)
    -- Line: 84
    -- upvalues: WidgetIxpLayerMap (val), React (val), addUnifiedEventLogging (val), Cryo (val)
    -- upvalues: UnifiedEventLogEnums (val), UnifiedEventLogConstants (val), WidgetConstants (val)
    -- upvalues: FFlagAXSduiSeeAllClickLogging (val), HttpService (val)
    -- types: a1: table
    local containerRef = a1.containerRef
    local widgetInfo = a1.widgetInfo
    local widgetAnalyticsInfo = a1.widgetAnalyticsInfo
    local widgetRow = a1.widgetRow
    local uiTreatmentType = a1.uiTreatmentType
    local u8 = WidgetIxpLayerMap[widgetInfo.type]
    local useEffect = React.useEffect
    local v1 = {u8, widgetRow, uiTreatmentType, widgetInfo.tagId, widgetAnalyticsInfo}

    useEffect(
        function()
            -- Line: 93
            -- upvalues: addUnifiedEventLogging (upval), containerRef (val), Cryo (upval), widgetAnalyticsInfo (val)
            -- upvalues: UnifiedEventLogEnums (upval), widgetRow (val), uiTreatmentType (val), widgetInfo (val)
            -- upvalues: UnifiedEventLogConstants (upval), u8 (val), WidgetConstants (upval)
            addUnifiedEventLogging(
                containerRef,
                Cryo.Dictionary.join(
                    widgetAnalyticsInfo,
                    {
                        gridPositionColumn = 1,
                        action = UnifiedEventLogEnums.MarketplaceUnifiedAction.WIDGET_IMPRESSION,
                        gridPositionRow = widgetRow,
                        uiTreatmentType = uiTreatmentType,
                        themeId = widgetInfo.tagId,
                    }
                ),
                {sessionTagName = UnifiedEventLogConstants.L2_SESSION_TAG_NAME}
            )

            local current = containerRef.current

            if u8 and current then
                current:SetAttribute(WidgetConstants.WidgetExposureMetadata.AttributeKey, u8)
                return
            end

            if current then
                current:SetAttribute(WidgetConstants.WidgetExposureMetadata.AttributeKey, nil)
            end
        end,
        v1
    )

    if FFlagAXSduiSeeAllClickLogging then
        local seeAllRef = a1.seeAllRef
        local u23 = a1.seeAllCallback ~= nil
        local useEffect_2 = React.useEffect
        local v2 = {u23, widgetRow, widgetInfo.tagId, widgetAnalyticsInfo}

        useEffect_2(
            function()
                -- Line: 122
                -- upvalues: u23 (val), seeAllRef (val), addUnifiedEventLogging (upval), UnifiedEventLogEnums (upval)
                -- upvalues: widgetAnalyticsInfo (val), HttpService (upval), widgetInfo (val), widgetRow (val)
                -- upvalues: UnifiedEventLogConstants (upval)
                if u23 and seeAllRef and seeAllRef.current then
                    addUnifiedEventLogging(
                        seeAllRef,
                        {
                            elementName = "SEE_ALL",
                            gridPositionColumn = 1,
                            action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
                            requestId = widgetAnalyticsInfo.requestId,
                            elementMetadata = HttpService:JSONEncode({
                                widget_id = widgetAnalyticsInfo.widgetId,
                                widget_type = widgetAnalyticsInfo.widgetType,
                                tag_id = widgetInfo.tagId,
                            }),
                            gridPositionRow = widgetRow,
                        },
                        {sessionTagName = UnifiedEventLogConstants.L2_SESSION_TAG_NAME}
                    )
                end
            end,
            v2
        )
    end
end