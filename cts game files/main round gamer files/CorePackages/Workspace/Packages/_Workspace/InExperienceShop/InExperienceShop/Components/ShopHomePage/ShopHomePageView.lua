-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.ShopHomePage.ShopHomePageView
-- Decompile time: 1.86 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FlatList = (require(Parent.VirtualizedList)).FlatList
local View = Foundation.View

require(InExperienceShop.Types)

return function(a1) -- Line: 26; upvalues: React (val), View (val), FlatList (val); types: a1: table
    return React.createElement(
        View,
        {
            tag = "fill size-full-0 padding-x-xlarge",
            testId = "ShopHomePageView",
            LayoutOrder = a1.LayoutOrder,
            Visible = a1.Visible,
        },
        {
            List = React.createElement(
                FlatList,
                {
                    windowSize = 3,
                    initialNumToRender = 2,
                    maxToRenderPerBatch = 1,
                    updateCellsBatchingPeriod = 100,
                    renderItem = a1.renderItem,
                    data = a1.data,
                    keyExtractor = a1.keyExtractor,
                    onScroll = a1.onScroll,
                    contentContainerStyle = {BackgroundTransparency = 1},
                    style = {BackgroundTransparency = 1, ScrollBarThickness = 0},
                }
            ),
        }
    )
end