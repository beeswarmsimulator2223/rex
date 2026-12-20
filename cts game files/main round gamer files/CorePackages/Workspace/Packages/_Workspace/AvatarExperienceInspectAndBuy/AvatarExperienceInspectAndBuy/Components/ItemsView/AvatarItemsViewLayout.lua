-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.ItemsView.AvatarItemsViewLayout
-- Decompile time: 4.88 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ItemsViewHeader = require(AvatarExperienceInspectAndBuy.Components.ItemsView.ItemsViewHeader)
local AvatarItemsView = require(AvatarExperienceInspectAndBuy.Components.ItemsView.AvatarItemsView)
local BuyActionBarLayout = require(AvatarExperienceInspectAndBuy.Components.ItemsView.BuyActionBarLayout)

require(AvatarExperienceInspectAndBuy.Components.Common.SubheaderLabelPrice)
require(AvatarExperienceInspectAndBuy.Components.Common.BuyActionBar)
require(AvatarExperienceInspectAndBuy.Types)

local ViewType = require(AvatarExperienceInspectAndBuy.Enums.ViewType)
local useTokens = Foundation.Hooks.useTokens

local function u46(a1, a2) -- Line: 64; upvalues: ViewType (val)
    if a1 == ViewType.Compact then
        return {
            left = UDim.new(0, a2.Padding.Medium),
            right = UDim.new(0, a2.Padding.Medium),
        }
    end

    if a1 == ViewType.Wide then
        return {
            top = UDim.new(0, a2.Padding.XLarge),
            left = UDim.new(0, a2.Margin.Large * 2),
            right = UDim.new(0, a2.Margin.Large * 2),
            bottom = UDim.new(0, a2.Padding.XLarge),
        }
    end

    if a1 == ViewType.WideLandscape then
        return {
            left = UDim.new(0, a2.Padding.Small),
            right = UDim.new(0, a2.Padding.Medium),
            top = UDim.new(0, a2.Padding.XSmall),
        }
    end

    return nil
end

return (React.forwardRef(function(a1, a2)
    -- Line: 89
    -- upvalues: useTokens (val), ViewType (val), React (val), ItemsViewHeader (val), u46 (val), AvatarItemsView (val)
    -- upvalues: BuyActionBarLayout (val)
    -- types: a1: table
    local view = a1.view
    local v1 = useTokens()
    local items = a1.items
    local onInspectMenuClosed = a1.onInspectMenuClosed

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
        {
            Header = React.createElement(
                ItemsViewHeader,
                {
                    view = view,
                    headerHeight = v1.Size.Size_1300,
                    padding = u46(view, v1),
                    headerText = a1.headerText,
                    subheaderText = a1.subheaderText,
                    onBackButtonClick = function() -- Line: 107; upvalues: onInspectMenuClosed (val)
                        onInspectMenuClosed()
                    end,
                    purchaseButtonProps = a1.buyActionBarProps.purchaseButtonProps,
                }
            ),
            List = React.createElement(
                AvatarItemsView,
                {
                    items = items,
                    view = view,
                    headerHeightOffset = v1.Size.Size_1300,
                    actionBarHeightOffset = v1.Size.Size_2700,
                    onItemCardActivated = a1.onItemCardActivated,
                    ref = a2,
                }
            ),
            BuyActionBarLayout = if not (a1.view == ViewType.Compact) then
                nil
            else
                React.createElement(
                    BuyActionBarLayout,
                    {
                        enableTopBorder = true,
                        ZIndex = 2,
                        buyActionBarProps = a1.buyActionBarProps,
                        Position = UDim2.new(0, 0, 1, 0),
                        AnchorPoint = Vector2.new(0, 1),
                        padding = UDim.new(0, v1.Padding.Medium),
                        Size = UDim2.new(1, 0, 0, v1.Size.Size_2700),
                    }
                ),
        }
    )
end))