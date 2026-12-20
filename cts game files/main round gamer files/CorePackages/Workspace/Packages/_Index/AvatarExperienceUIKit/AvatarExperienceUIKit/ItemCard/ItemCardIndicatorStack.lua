-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.ItemCard.ItemCardIndicatorStack
-- Decompile time: 0.74 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View

return function(a1) -- Line: 14; upvalues: React (val), View (val); types: a1: table
    return React.createElement(
        View,
        {
            tag = "row align-x-right align-y-center gap-xsmall auto-xy",
            testId = "item-card-indicator-stack",
        },
        {
            ItemCardIndicatorStackStatus = if not a1.statusSlot then
                nil
            else
                React.cloneElement(
                    a1.statusSlot,
                    {LayoutOrder = 1}
                ),
            ItemCardIndicatorStackItemType = if not a1.itemTypeSlot then
                nil
            else
                React.cloneElement(
                    a1.itemTypeSlot,
                    {LayoutOrder = 2}
                ),
        }
    )
end