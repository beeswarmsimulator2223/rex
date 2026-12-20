-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Features.RecentlyViewedSearchItemsWidget.RecentlyViewedSearchItemsWidget
-- Decompile time: 4.81 ms

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local React = require(Parent.React)
local AXCommon = require(Parent.AXCommon)
local IxpUtils = require(Parent.IxpUtils)
local RoactGamepad = require(Parent.RoactGamepad)
local AvatarScreen = require(Parent.AvatarExperienceNavigation).Enums.AvatarScreen
local useTokens = require(Parent.Foundation).Hooks.useTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useNavigation = require(Parent.Navigation).useNavigation
local CatalogItemCard = AXCommon.Components.CatalogItemCard.CatalogItemCard
local AvatarExperienceUIKit = require(Parent.AvatarExperienceUIKit)
local ItemCardThumbnail = AvatarExperienceUIKit.ItemCardComponents.ItemCardThumbnail
local WidgetHeader = AvatarExperienceUIKit.WidgetComponents.WidgetHeader
local WidgetLayout = AvatarExperienceUIKit.WidgetComponents.WidgetLayout
local Carousel = require(AvatarExperienceSearch.Components.Carousel.Carousel)
local SearchLandingPageWidgetEnum = require(AvatarExperienceSearch.Enums.SearchLandingPageWidgetEnum)
local getRbxThumbType = AXCommon.Utils.getRbxThumbType

require(AvatarExperienceSearch.Features.RecentlyViewedSearchItemsWidget.useRecentlyViewedSearchItemsWidgetProps)

local AXRecentlyViewedSearchItemsIXPTest = AXCommon.Experiments.AXRecentlyViewedSearchItemsIXPTest
local u67 = {
    widgetTitleSearchItems = "Feature.Avatar.Label.SearchLandingPage.Title.RecentlyViewedSearchItems",
    widgetTitleAllItems = "Feature.Avatar.Label.SearchLandingPage.Title.RecentlyViewedItems",
}

return function(a1)
    -- Line: 45
    -- upvalues: useNavigation (val), useTokens (val), useLocalization (val), u67 (val), IxpUtils (val)
    -- upvalues: AXRecentlyViewedSearchItemsIXPTest (val), React (val), getRbxThumbType (val), CatalogItemCard (val)
    -- upvalues: RoactGamepad (val), ItemCardThumbnail (val), WidgetLayout (val), WidgetHeader (val), AvatarScreen (val)
    -- upvalues: SearchLandingPageWidgetEnum (val), Carousel (val)
    -- types: a1: table
    local u2 = useNavigation()
    local u4 = useTokens()
    local items = a1.items

    if not items then
        items = {}
    end

    local v1 = useLocalization(u67)
    local v2 = IxpUtils.readTestVariable(AXRecentlyViewedSearchItemsIXPTest.EnabledSaveInCatalog)
    local itemWidth = a1.itemWidth

    if 0 < a1.itemsPerRow and a1.itemsPerRow < #items then
        itemWidth = math.floor(itemWidth * 0.95)
    end

    local useCallback = React.useCallback
    local v3 = {
        items,
        a1.firstSuggestedItemRef,
        a1.nextSelectionDown,
        a1.nextSelectionUp,
        itemWidth,
    }
    local v4 = useCallback(
        function()
            -- Line: 62
            -- upvalues: items (val), getRbxThumbType (upval), React (upval), CatalogItemCard (upval)
            -- upvalues: RoactGamepad (upval), u4 (val), ItemCardThumbnail (upval), itemWidth (ref), a1 (val)
            local createElement, lowestPrice, v1, v2, v3
            local v4 = {}
            local v5 = nil
            local v6 = nil

            for i, j in items, v5, v6 do
                v2 = ("RecentlyViewedSearchItemTile-%*"):format(j.id)
                v3 = getRbxThumbType(j.itemType)
                lowestPrice = j.lowestPrice or j.priceInRobux or nil

                if v3 ~= nil then
                    createElement = React.createElement
                    v1 = {
                        onActivated = j.onActivated,
                        presentationSlot = React.createElement(
                            RoactGamepad.Focusable.Frame,
                            {
                                ClipsDescendants = true,
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                Size = UDim2.fromScale(1, 1),
                            },
                            {
                                CornerRadius = React.createElement(
                                    "UICorner",
                                    {CornerRadius = UDim.new(0, u4.Size.Size_600)}
                                ),
                                Thumbnail = React.createElement(
                                    ItemCardThumbnail,
                                    {
                                        url = ("rbxthumb://type=%*&id=%*&w=150&h=150"):format(v3, j.id),
                                    }
                                ),
                            }
                        ),
                        priceLineContent = if j.priceStatus then
                            {type = "text", text = j.priceStatus}
                        else
                            if not lowestPrice then nil else {type = "price", price = lowestPrice or 0},
                        title = j.name,
                        Size = UDim2.fromOffset(itemWidth, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                        ref = if i ~= 1 then nil else a1.firstSuggestedItemRef,
                        nextSelectionDown = a1.nextSelectionDown,
                        nextSelectionUp = a1.nextSelectionUp,
                        LayoutOrder = i,
                    }
                    v4[v2] = (createElement(CatalogItemCard, v1))
                end
            end

            return v4
        end,
        v3
    )
    local createElement = React.createElement
    local v5 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.fromScale(1, 1),
        LayoutOrder = a1.LayoutOrder,
        padding = {
            left = UDim.new(0, u4.Size.Size_400),
            right = UDim.new(0, u4.Size.Size_400),
        },
    }
    local createElement_2 = React.createElement
    local v6 = {}
    local widgetTitleAllItems = if not v2 then v1.widgetTitleSearchItems else v1.widgetTitleAllItems
    v6.titleText = widgetTitleAllItems

    function v6.seeAllCallback()
        -- Line: 117
        -- upvalues: u2 (val), AvatarScreen (upval), SearchLandingPageWidgetEnum (upval)
        u2.navigate(
            AvatarScreen.SearchLandingFocusedWidgetPage,
            {widgetType = SearchLandingPageWidgetEnum.RecentlyViewedItems}
        )
    end

    v6.NextSelectionDown = a1.firstSuggestedItemRef
    v6.NextSelectionUp = a1.nextSelectionUp
    v5.headerSlot = createElement_2(WidgetHeader, v6)
    v5.contentSlot = React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            Size = UDim2.fromScale(1, 0),
        },
        {
            UIPadding = React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, -u4.Size.Size_600),
                    PaddingRight = UDim.new(0, -u4.Size.Size_600),
                }
            ),
            RecentlyViewedSearchItemsWidgetContent = React.createElement(
                Carousel,
                {
                    itemPadding = u4.Size.Size_250,
                    carouselMargin = u4.Size.Size_600,
                },
                (v4())
            ),
        }
    )

    return (createElement(WidgetLayout, v5))
end