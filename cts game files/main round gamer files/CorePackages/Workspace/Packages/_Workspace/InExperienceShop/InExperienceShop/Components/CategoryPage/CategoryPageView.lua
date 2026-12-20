-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.CategoryPage.CategoryPageView
-- Decompile time: 4.40 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local ScrollView = Foundation.ScrollView
local ItemGrid = require(InExperienceShop.Components.ItemGrid)

require(InExperienceShop.Components.ItemRow)

local RobuxTermsDisclosure = if not require(InExperienceShop.Flags.FFlagShopRobuxTermsDisclosure) then
    nil
else
    require(InExperienceShop.Components.RobuxTermsDisclosure)
local isSubjectToDesktopPolicies = require(Parent.SharedFlags).isSubjectToDesktopPolicies
local Analytics = require(InExperienceShop.Analytics)
local ShopPageType = if not Analytics then nil else Analytics.Constants.ShopPageType
local useShopImpressionsDetector = require(InExperienceShop.Hooks.useShopImpressionsDetector)

require(InExperienceShop.Types)

return function(a1)
    -- Line: 39
    -- upvalues: isSubjectToDesktopPolicies (val), useShopImpressionsDetector (val), ShopPageType (val), React (val)
    -- upvalues: View (val), ScrollView (val), Foundation (val), RobuxTermsDisclosure (val), ItemGrid (val)
    -- types: a1: table
    local v1 = a1.showRobuxTermsDisclosure == true
    local v2 = not isSubjectToDesktopPolicies()
    local u16 = useShopImpressionsDetector({
        isPageActive = true,
        pageType = if not ShopPageType then "" else ShopPageType.Category,
    })
    local useCallback = React.useCallback
    local v3 = {u16.onLayoutChange}
    local v4 = useCallback(
        function(a1) -- Line: 49; upvalues: u16 (val); types: a1: userdata
            u16.onLayoutChange()
        end,
        v3
    )
    local createElement = React.createElement
    local v5 = {tag = "fill size-full-0", testId = "CategoryPageView", LayoutOrder = a1.LayoutOrder}
    local v6 = {}
    local createElement_2 = React.createElement
    local v7 = {Size = UDim2.fromScale(1, 1), onCanvasPositionChanged = v4}
    v7.scroll = {
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.fromScale(1, 0),
        ScrollingDirection = Enum.ScrollingDirection.Y,
        scrollBarVisibility = Foundation.Enums.Visibility.None,
    }
    v6.Scroll = createElement_2(
        ScrollView,
        v7,
        {
            Content = React.createElement(
                View,
                {
                    tag = if not v1 then
                        "size-full-0 auto-y padding-x-xlarge padding-bottom-xlarge padding-top-medium"
                    else
                        "col gap-medium size-full-0 auto-y padding-x-xlarge padding-bottom-xlarge",
                    ref = u16.gridRef,
                    onAbsoluteSizeChanged = function(a1) -- Line: 77; upvalues: u16 (val); types: a1: userdata
                        u16.onLayoutChange()
                    end,
                },
                {
                    Disclosure = if not v1 or not RobuxTermsDisclosure then
                        nil
                    else
                        React.createElement(
                            RobuxTermsDisclosure,
                            {LayoutOrder = 1, isMobile = v2}
                        ),
                    Grid = React.createElement(
                        ItemGrid,
                        {
                            gap = "gap-large",
                            LayoutOrder = if not v1 then nil else 2,
                            items = a1.items,
                            itemsPerRow = a1.itemsPerRow,
                            sectionId = a1.sectionId,
                            onItemActivated = a1.onItemActivated,
                            renderTile = a1.renderTile,
                            isFeaturedDoubleWidthRobux = a1.isFeaturedDoubleWidthRobux,
                            onGridLayoutChange = u16.onLayoutChange,
                        }
                    ),
                }
            ),
        }
    )
    v6.ImpressionsDetector = u16.impressionsDetector

    return createElement(View, v5, v6)
end