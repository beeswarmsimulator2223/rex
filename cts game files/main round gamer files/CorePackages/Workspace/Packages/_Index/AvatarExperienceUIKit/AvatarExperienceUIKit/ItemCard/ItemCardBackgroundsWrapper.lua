-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.ItemCard.ItemCardBackgroundsWrapper
-- Decompile time: 1.26 ms

local AvatarExperienceUIKit = script:FindFirstAncestor("AvatarExperienceUIKit")
local Parent = AvatarExperienceUIKit.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local BackgroundLayers = require(AvatarExperienceUIKit.BackgroundLayers.BackgroundLayers)

return function(a1)
    -- Line: 17
    -- upvalues: useTokens (val), React (val), BackgroundLayers (val), View (val)
    -- types: a1: table
    return React.createElement(
        React.Fragment,
        nil,
        {
            ItemCardBackgrounds = React.createElement(
                BackgroundLayers,
                {
                    ZIndex = 0,
                    backgroundLayers = a1.backgroundLayers,
                    cornerRadius = UDim.new(0, (useTokens()).Radius.Medium),
                    imageScaleType = a1.imageScaleType,
                }
            ),
            ItemCardContent = React.createElement(
                View,
                {tag = "col gap-small size-full-0 auto-y padding-small", ZIndex = 1},
                {ItemCardHeaderSlot = a1.headerSlot, ItemCardFooterSlot = a1.footerSlot}
            ),
        }
    )
end