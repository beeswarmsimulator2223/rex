-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.ItemDetails.ControlBar
-- Decompile time: 1.02 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Badge = require(AvatarExperienceInspectAndBuy.Components.Common.Badge)
local Enums = Foundation.Enums

return function(a1) -- Line: 33; upvalues: React (val), Foundation (val), Badge (val), Enums (val); types: a1: table
    return React.createElement(
        Foundation.View,
        {tag = "auto-xy row align-x-left align-y-center gap-small", LayoutOrder = a1.LayoutOrder},
        {
            FavoritesBadge = React.createElement(
                Badge,
                {
                    LayoutOrder = 1,
                    icon = Enums.IconName.Star,
                    iconVariant = a1.favoritesBadge.iconVariant,
                    text = a1.favoritesBadge.text,
                    onActivated = a1.favoritesBadge.onActivated,
                }
            ),
            TryOnBadge = if not a1.tryOnBadge then
                nil
            else
                React.createElement(
                    Badge,
                    {
                        LayoutOrder = 2,
                        icon = Enums.IconName.MirrorStanding,
                        iconVariant = a1.tryOnBadge.iconVariant,
                        text = a1.tryOnBadge.text,
                        onActivated = a1.tryOnBadge.onActivated,
                    }
                ),
        }
    )
end