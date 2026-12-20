-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.ItemDetails.ItemDetailsLayout
-- Decompile time: 3.35 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ItemDetailsView = require(AvatarExperienceInspectAndBuy.Components.ItemDetails.ItemDetailsView)
local BuyActionBarLayout = require(AvatarExperienceInspectAndBuy.Components.ItemsView.BuyActionBarLayout)

require(AvatarExperienceInspectAndBuy.Components.Common.BuyActionBar)

local useTokens = Foundation.Hooks.useTokens
local ViewType = require(AvatarExperienceInspectAndBuy.Enums.ViewType)
local Cryo = require(Parent.Cryo)

return function(a1)
    -- Line: 21
    -- upvalues: useTokens (val), React (val), Cryo (val), ViewType (val), Foundation (val), ItemDetailsView (val)
    -- upvalues: BuyActionBarLayout (val)
    -- types: a1: table
    local v1 = useTokens()
    local Size_2700 = v1.Size.Size_2700

    return React.createElement(
        Foundation.View,
        {tag = "size-full"},
        {
            ItemDetailsView = React.createElement(
                ItemDetailsView,
                (React.useMemo(
                    function() -- Line: 27; upvalues: Cryo (upval), a1 (val), Size_2700 (val)
                        return Cryo.Dictionary.join(
                            a1.itemDetailsViewProps,
                            {buyActionBarOffset = Size_2700}
                        )
                    end,
                    {a1.itemDetailsViewProps, Size_2700}
                ))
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
                        Size = UDim2.new(1, 0, 0, Size_2700),
                    }
                ),
        }
    )
end