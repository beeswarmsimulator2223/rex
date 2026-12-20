-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.ShopHomePage.useShopHomePageViewModel
-- Decompile time: 4.05 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local Signal = (require(Parent.AppCommonLib)).Signal
local CategorySection = require(InExperienceShop.Components.CategorySection)
local FFlagEnableCategoryLoggingInShop = require(InExperienceShop.Flags.FFlagEnableCategoryLoggingInShop)
local FFlagEnableShopRobuxBuyTelemetry = require(InExperienceShop.Flags.FFlagEnableShopRobuxBuyTelemetry)

require(InExperienceShop.Types)
require(script.Parent.ShopHomePageView)

return function(a1)
    -- Line: 33
    -- upvalues: React (val), Signal (val), CategorySection (val), FFlagEnableCategoryLoggingInShop (val)
    -- upvalues: FFlagEnableShopRobuxBuyTelemetry (val)
    -- types: a1: table
    local itemsPerRow = a1.itemsPerRow
    local u6 = React.useMemo(
        function() -- Line: 35; upvalues: Signal (upval)
            return Signal.new()
        end,
        {}
    )
    local v1 = {u6}
    local v2 = React.useCallback(
        function(a1) -- Line: 39; upvalues: u6 (val); types: a1: userdata
            if u6 then
                u6:fire()
            end
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v3 = {itemsPerRow, a1.onCategoryActivated, a1.onItemActivated, a1.Visible, u6}

    return {
        data = a1.sections,
        renderItem = useCallback_2(
            function(a1_2)
                -- Line: 46
                -- upvalues: React (upval), CategorySection (upval), FFlagEnableCategoryLoggingInShop (upval)
                -- upvalues: FFlagEnableShopRobuxBuyTelemetry (upval), itemsPerRow (val), a1 (val), u6 (val)
                local item = a1_2.item
                local createElement = React.createElement
                local v1 = CategorySection
                local v2 = {sectionId = item.id}
                v2.categoryType = if FFlagEnableCategoryLoggingInShop then
                    item.categoryType
                else
                    if not FFlagEnableShopRobuxBuyTelemetry then nil else item.categoryType
                v2.stableCategoryId = if not FFlagEnableCategoryLoggingInShop then
                    nil
                else
                    item.stableCategoryId
                v2.categoryGroup = if not FFlagEnableCategoryLoggingInShop then nil else item.categoryGroup
                v2.categoryName = if not FFlagEnableCategoryLoggingInShop then nil else item.name
                v2.title = item.name
                v2.items = item.items
                v2.robuxPackages = item.robuxPackages
                v2.featuredRobuxPackage = item.featuredRobuxPackage
                v2.paymentSessionId = item.paymentSessionId
                v2.bonusJwt = item.bonusJwt
                v2.itemsPerRow = itemsPerRow
                v2.onCategoryActivated = a1.onCategoryActivated
                v2.onItemActivated = a1.onItemActivated
                v2.isPageVisible = a1.Visible ~= false
                v2.scrollImpressionsSignal = u6
                v2.LayoutOrder = a1_2.index

                return createElement(v1, v2)
            end,
            v3
        ),
        keyExtractor = React.useCallback(
            function(a1) -- Line: 79
                return a1.id
            end,
            {}
        ),
        LayoutOrder = a1.LayoutOrder,
        Visible = a1.Visible,
        onScroll = v2,
    }
end