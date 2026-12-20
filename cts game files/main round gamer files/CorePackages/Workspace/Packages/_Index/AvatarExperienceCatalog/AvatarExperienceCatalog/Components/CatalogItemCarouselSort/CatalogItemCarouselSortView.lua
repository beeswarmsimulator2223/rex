-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.CatalogItemCarouselSort.CatalogItemCarouselSortView
-- Decompile time: 4.83 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local AvatarExperienceUIKit = require(Parent.AvatarExperienceUIKit)
local Impressions = require(Parent.Impressions)
local useImpressionsTagger = Impressions.useImpressionsTagger
local ScreenSizeImpressionsDetector = Impressions.ScreenSizeImpressionsDetector

require(Parent.AppCommonLib)

local ScrollingAppCarousel = (require(Parent.AppBlox)).ScrollingAppCarousel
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

return React.forwardRef(function(a1, a2)
    -- Line: 85
    -- upvalues: useImpressionsTagger (val), WidgetConstants (val), useTokens (val), React (val), WidgetListItem (val)
    -- upvalues: FFlagAXSduiSortLegacyBottomPadding (val), FFlagAXCatalogUseFixedWidgetPadding (val)
    -- upvalues: resolveWidgetListItemBottomPaddingPx (val), WidgetLayout (val), WidgetHeader (val)
    -- upvalues: FFlagAXCatalogItemInformationPopover (val), FFlagAXSduiSeeAllClickLogging (val)
    -- upvalues: ScrollingAppCarousel (val), ScreenSizeImpressionsDetector (val)
    -- types: a1: table
    local v1, v2
    useImpressionsTagger(a1.containerRef, WidgetConstants.WidgetExposureMetadata.TagName, a1.widgetRow)

    local v3 = useTokens()

    if a1.headerText ~= nil then
        v2 = true

        if a1.headerText == "" then
            if a1.headerDescription == nil then
                v2 = a1.seeAllCallback ~= nil
            else
                v2 = true

                if a1.headerDescription == "" then
                    v2 = a1.seeAllCallback ~= nil
                end
            end
        end
    elseif a1.headerDescription == nil then
        v2 = a1.seeAllCallback ~= nil
    else
        v2 = true

        if a1.headerDescription == "" then
            v2 = a1.seeAllCallback ~= nil
        end
    end

    local v4 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, a1.itemGap),
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Top,
            }
        ),
    }

    for i, j in a1.visibleItems do
        v1 = ("item-%*"):format(j.absoluteIndex)
        v4[v1] = (a1.renderTile(
            {id = j.id, type = j.type, gridInformation = j.gridInformation},
            j.absoluteIndex
        ))
    end

    local createElement_2 = React.createElement
    local v5 = {ref = a2}
    v5.padding = {
        bottom = UDim.new(0, if not FFlagAXSduiSortLegacyBottomPadding then if not FFlagAXCatalogUseFixedWidgetPadding then resolveWidgetListItemBottomPaddingPx(v3) else v3.Size.Size_800 else v3.Size.Size_600),
    }
    v5.horizontalMargin = a1.horizontalMargin
    local v6 = {}
    local createElement_3 = React.createElement
    local v7 = {
        headerSlot = if not v2 then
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
    local createElement_5 = React.createElement
    local Fragment = React.Fragment
    local v8 = {}
    local v9 = "Widget_" .. a1.widgetId
    v8[v9] = (React.createElement(
        "Frame",
        {
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            ref = a1.containerRef,
            [React.Tag] = "data-testid=CatalogItemCarouselSortView",
        },
        React.createElement(
            ScrollingAppCarousel,
            {
                carouselHeight = 0,
                shouldExpandToFitContentHeight = true,
                items = v4,
                index = math.max(1, (math.min(a1.carouselIndex, (math.max(1, a1.carouselItemCount))))),
                styleProps = a1.carouselArrowStyleProps,
                itemCount = a1.carouselItemCount,
                itemWidth = math.max(1, a1.itemWidth),
                itemPadding = a1.itemGap,
                carouselMargin = a1.carouselMargin,
                canvasWidth = math.max(1, a1.canvasWidth),
                onChangeCanvasPosition = a1.onScrollChanged,
                onRefCallback = a1.onScrollChanged,
            }
        )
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
    v7.contentSlot = createElement_5(Fragment, nil, v8)
    v6.Widget = createElement_3(WidgetLayout, v7)

    return createElement_2(WidgetListItem, v5, v6)
end)