-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.CatalogItemGroupSort.CatalogItemGroupSortView
-- Decompile time: 4.91 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local AvatarExperienceUIKit = require(Parent.AvatarExperienceUIKit)
local Impressions = require(Parent.Impressions)
local useImpressionsTagger = Impressions.useImpressionsTagger
local ScreenSizeImpressionsDetector = Impressions.ScreenSizeImpressionsDetector

require(Parent.AppCommonLib)

local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXCatalogItemInformationPopover = AvatarExperienceFlags.FFlagAXCatalogItemInformationPopover
local FFlagAXCatalogUseFixedWidgetPadding = AvatarExperienceFlags.FFlagAXCatalogUseFixedWidgetPadding
local FFlagAXSduiSeeAllClickLogging = AvatarExperienceFlags.FFlagAXSduiSeeAllClickLogging
local FFlagAXSduiSortLegacyBottomPadding = AvatarExperienceFlags.FFlagAXSduiSortLegacyBottomPadding
local WidgetConstants = require(AvatarExperienceCatalog.WidgetConstants)
local resolveWidgetListItemBottomPaddingPx = require(AvatarExperienceCatalog.Utils.resolveWidgetListItemBottomPaddingPx)
local WidgetHeader = AvatarExperienceUIKit.WidgetComponents.WidgetHeader
local WidgetLayout = AvatarExperienceUIKit.WidgetComponents.WidgetLayout
local WidgetListItem = AvatarExperienceUIKit.WidgetComponents.WidgetListItem
local Grid = AvatarExperienceUIKit.GridComponents.Grid

return React.forwardRef(function(a1, a2)
    -- Line: 82
    -- upvalues: useImpressionsTagger (val), WidgetConstants (val), useTokens (val), React (val), WidgetListItem (val)
    -- upvalues: FFlagAXSduiSortLegacyBottomPadding (val), FFlagAXCatalogUseFixedWidgetPadding (val)
    -- upvalues: resolveWidgetListItemBottomPaddingPx (val), WidgetLayout (val), WidgetHeader (val)
    -- upvalues: FFlagAXCatalogItemInformationPopover (val), FFlagAXSduiSeeAllClickLogging (val), Grid (val)
    -- upvalues: ScreenSizeImpressionsDetector (val)
    -- types: a1: table
    local v1
    useImpressionsTagger(a1.containerRef, WidgetConstants.WidgetExposureMetadata.TagName, a1.widgetRow)

    local v2 = useTokens()

    if a1.headerText ~= nil then
        v1 = true

        if a1.headerText == "" then
            if a1.headerDescription == nil then
                v1 = a1.seeAllCallback ~= nil
            else
                v1 = true

                if a1.headerDescription == "" then
                    v1 = a1.seeAllCallback ~= nil
                end
            end
        end
    elseif a1.headerDescription == nil then
        v1 = a1.seeAllCallback ~= nil
    else
        v1 = true

        if a1.headerDescription == "" then
            v1 = a1.seeAllCallback ~= nil
        end
    end

    local function v3(a1_2) -- Line: 89; upvalues: a1 (val)
        local item = a1_2.item
        return a1.renderTile(
            {
                id = item.id,
                type = item.type,
                gridInformation = a1_2.gridInformation,
            },
            a1_2.index
        )
    end

    local function v4(a1_2) -- Line: 98; upvalues: a1 (val)
        return (tostring(a1_2.id)) .. "_" .. tostring(a1.itemsPerRow)
    end

    local createElement = React.createElement
    local v5 = {ref = a2}
    v5.padding = {
        bottom = UDim.new(0, if not FFlagAXSduiSortLegacyBottomPadding then if not FFlagAXCatalogUseFixedWidgetPadding then resolveWidgetListItemBottomPaddingPx(v2) else v2.Size.Size_800 else v2.Size.Size_600),
    }
    v5.horizontalMargin = a1.horizontalMargin
    local v6 = {}
    local createElement_2 = React.createElement
    local v7 = {
        headerSlot = if not v1 then
            nil
        else
            React.createElement(
                WidgetHeader,
                {
                    LayoutOrder = 1,
                    titleText = a1.headerText,
                    descriptionText = a1.headerDescription,
                    informationPopoverText = if not FFlagAXCatalogItemInformationPopover then nil else a1.informationPopoverText,
                    onInformationIconActivated = if not FFlagAXCatalogItemInformationPopover then nil else a1.onInformationIconActivated,
                    seeAllCallback = a1.seeAllCallback,
                    seeAllRef = if not FFlagAXSduiSeeAllClickLogging then nil else a1.seeAllRef,
                }
            ),
    }
    local createElement_4 = React.createElement
    local Fragment = React.Fragment
    local v8 = {}
    local v9 = "Widget_" .. a1.widgetId
    v8[v9] = (React.createElement(
        Grid,
        {
            itemsPerRow = a1.itemsPerRow,
            renderItem = v3,
            getItemId = v4,
            items = a1.gridItems,
            gapVertical = a1.itemGap,
            gapHorizontal = a1.itemGap,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            ref = a1.containerRef,
            [React.Tag] = "data-testid=CatalogItemGroupSortView",
        }
    ))
    v8.ImpressionsDetector = React.createElement(
        ScreenSizeImpressionsDetector,
        {
            onRequestImpressionsSignal = a1.onItemsUpdatedSignal,
            onImpressionsDetected = a1.onImpressionsDetected,
            filterImpressionFunc = a1.filterImpressionFunc,
            impressionsTag = a1.impressionsKey,
        }
    )
    v7.contentSlot = createElement_4(Fragment, nil, v8)
    v6.Widget = createElement_2(WidgetLayout, v7)

    return createElement(WidgetListItem, v5, v6)
end)