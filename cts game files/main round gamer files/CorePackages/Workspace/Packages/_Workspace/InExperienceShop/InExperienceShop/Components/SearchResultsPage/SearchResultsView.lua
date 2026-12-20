-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.SearchResultsPage.SearchResultsView
-- Decompile time: 5.30 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local View = Foundation.View
local Text = Foundation.Text
local ScrollView = Foundation.ScrollView
local ItemRow = require(InExperienceShop.Components.ItemRow)
local Analytics = require(InExperienceShop.Analytics)
local ShopPageType = if not Analytics then nil else Analytics.Constants.ShopPageType
local ShopPageType_2 = require(InExperienceShop.Analytics.Constants).ShopPageType
local useShopImpressionsDetector = require(InExperienceShop.Hooks.useShopImpressionsDetector)
local Constants = require(InExperienceShop.Constants)

require(InExperienceShop.Types)

local u49 = string.format("Type at least %d characters to search", Constants.SEARCH_MIN_LENGTH)
local u50 = {emptyText = "CommonUI.Messages.Response.NoResults"}

return function(a1)
    -- Line: 47
    -- upvalues: useLocalization (val), u50 (val), useShopImpressionsDetector (val), ShopPageType (val), React (val)
    -- upvalues: ItemRow (val), ShopPageType_2 (val), u49 (val), View (val), ScrollView (val), Foundation (val)
    -- upvalues: Text (val)
    -- types: a1: table
    local v1 = useLocalization(u50)
    local u13 = useShopImpressionsDetector({isPageActive = true, pageType = if not ShopPageType then "" else ShopPageType.Search})
    local useCallback = React.useCallback
    local v2 = {u13.onLayoutChange}
    local v3 = useCallback(
        function(a1) -- Line: 56; upvalues: u13 (val); types: a1: userdata
            u13.onLayoutChange()
        end,
        v2
    )
    local useMemo = React.useMemo
    local v4 = {a1.rows, a1.columnCount, a1.onItemActivated, a1.state}
    local v5 = useMemo(
        function() -- Line: 60; upvalues: a1 (val), React (upval), ItemRow (upval), ShopPageType_2 (upval)
            local createElement, v1, v2

            if a1.state ~= "results" then
                return {}
            end

            local v3 = {}
            local v4 = nil
            local v5 = nil

            for i, j in a1.rows, v4, v5 do
                v1 = "Row" .. i
                createElement = React.createElement
                v2 = {
                    items = j,
                    columnCount = a1.columnCount,
                    rowIndex = i,
                    onItemActivated = a1.onItemActivated,
                    shopPageType = if not ShopPageType_2 then nil else ShopPageType_2.Search,
                    LayoutOrder = i,
                }
                v3[v1] = (createElement(ItemRow, v2))
            end

            return v3
        end,
        v4
    )
    local emptyText = if a1.state ~= "hint" then
        if a1.state ~= "empty" then nil else v1.emptyText
    else
        u49

    return React.createElement(
        View,
        {tag = "fill size-full-0", testId = "SearchResultsView", LayoutOrder = a1.LayoutOrder},
        {
            Scroll = if emptyText ~= nil then
                nil
            else
                React.createElement(
                    ScrollView,
                    {
                        Size = UDim2.fromScale(1, 1),
                        onCanvasPositionChanged = v3,
                        scroll = {
                            AutomaticCanvasSize = Enum.AutomaticSize.Y,
                            CanvasSize = UDim2.fromScale(1, 0),
                            ScrollingDirection = Enum.ScrollingDirection.Y,
                            scrollBarVisibility = Foundation.Enums.Visibility.None,
                        },
                    },
                    {
                        Content = React.createElement(
                            View,
                            {
                                tag = "col gap-medium size-full-0 auto-y padding-x-xlarge padding-bottom-xlarge padding-top-medium",
                                ref = u13.gridRef,
                                onAbsoluteSizeChanged = function(a1) -- Line: 113; upvalues: u13 (val); types: a1: userdata
                                    u13.onLayoutChange()
                                end,
                            },
                            v5
                        ),
                    }
                ),
            ImpressionsDetector = u13.impressionsDetector,
            Message = if emptyText == nil then
                nil
            else
                React.createElement(
                    View,
                    {
                        tag = "col align-x-center align-y-center size-full padding-x-xlarge padding-y-xlarge",
                        testId = "SearchResultsMessage",
                    },
                    {
                        Label = React.createElement(
                            Text,
                            {
                                tag = "auto-xy text-body-medium text-align-x-center content-default",
                                Text = emptyText,
                            }
                        ),
                    }
                ),
        }
    )
end