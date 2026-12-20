-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.ItemsView.BuyActionBarLayout
-- Decompile time: 2.04 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Divider = Foundation.Divider
local DividerOrientation = Foundation.Enums.DividerOrientation
local BuyActionBar = require(AvatarExperienceInspectAndBuy.Components.Common.BuyActionBar)

return function(a1)
    -- Line: 34
    -- upvalues: React (val), Divider (val), DividerOrientation (val), BuyActionBar (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {
        Size = a1.Size,
        Position = a1.Position,
        AnchorPoint = a1.AnchorPoint,
        BackgroundTransparency = 1,
        LayoutOrder = a1.LayoutOrder or 2,
        BorderSizePixel = 0,
        ZIndex = a1.ZIndex,
        Selectable = false,
        Text = "",
        AutoButtonColor = false,
    }

    v1[React.Event.Activated] = function() -- Line: 46
    end

    return createElement(
        "TextButton",
        v1,
        {
            TopBorder = if not a1.enableTopBorder then
                nil
            else
                React.createElement(
                    Divider,
                    {
                        orientation = DividerOrientation.Horizontal,
                        Position = UDim2.new(0, 0, 0, 0),
                    }
                ),
            BuyActionBar = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                {
                    UIPadding = React.createElement(
                        "UIPadding",
                        {
                            PaddingTop = a1.padding,
                            PaddingBottom = a1.padding,
                            PaddingLeft = a1.padding,
                            PaddingRight = a1.padding,
                        }
                    ),
                    BuyActionBar = React.createElement(BuyActionBar, a1.buyActionBarProps),
                }
            ),
        }
    )
end