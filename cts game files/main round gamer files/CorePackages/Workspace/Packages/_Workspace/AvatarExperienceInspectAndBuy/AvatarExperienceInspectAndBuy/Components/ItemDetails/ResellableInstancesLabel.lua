-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.ItemDetails.ResellableInstancesLabel
-- Decompile time: 1.49 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Enums = Foundation.Enums
local IconSize = Enums.IconSize

require(AvatarExperienceInspectAndBuy.Types)

return function(a1)
    -- Line: 26
    -- upvalues: useTokens (val), React (val), Foundation (val), Enums (val), IconSize (val)
    -- types: a1: table
    return React.createElement(
        Foundation.View,
        {tag = "auto-xy size-full-0", LayoutOrder = a1.LayoutOrder},
        {
            UIPadding = if not a1.padding then
                nil
            else
                React.createElement(
                    "UIPadding",
                    {
                        PaddingLeft = a1.padding.left,
                        PaddingRight = a1.padding.right,
                        PaddingTop = a1.padding.top,
                        PaddingBottom = a1.padding.bottom,
                    }
                ),
            Inner = React.createElement(
                Foundation.View,
                {
                    tag = "auto-y padding-medium size-full-0 row align-x-left align-y-center gap-small radius-medium",
                    backgroundStyle = (useTokens()).Color.Surface.Surface_300,
                },
                {
                    Icon = React.createElement(
                        Foundation.Icon,
                        {
                            LayoutOrder = 1,
                            name = Enums.IconName.ShoppingBasketCheck,
                            variant = Enums.IconVariant.Filled,
                            size = IconSize.Medium,
                        }
                    ),
                    Text = React.createElement(
                        Foundation.Text,
                        {
                            LayoutOrder = 2,
                            tag = "auto-xy text-body-medium content-emphasis text-truncate-end",
                            Text = a1.ownedItemsLabel,
                        }
                    ),
                }
            ),
        }
    )
end