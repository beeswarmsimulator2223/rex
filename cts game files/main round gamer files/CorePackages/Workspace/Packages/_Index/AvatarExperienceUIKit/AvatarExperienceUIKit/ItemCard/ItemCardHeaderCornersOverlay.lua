-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.ItemCard.ItemCardHeaderCornersOverlay
-- Decompile time: 3.17 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXItemCardComponentsMemo = AvatarExperienceFlags.FFlagAXItemCardComponentsMemo
local FFlagAXMarketplaceItemCardIndicatorStack = AvatarExperienceFlags.FFlagAXMarketplaceItemCardIndicatorStack
local FFlagAXMarketplaceLicensingItemCards = AvatarExperienceFlags.FFlagAXMarketplaceLicensingItemCards

local function CornerSlot(a1)
    -- Line: 21
    -- upvalues: FFlagAXMarketplaceLicensingItemCards (val), React (val)
    -- types: a1: table
    local constrainedWidth = if not FFlagAXMarketplaceLicensingItemCards then nil else a1.constrainedWidth
    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            AutomaticSize = if not constrainedWidth then Enum.AutomaticSize.XY else Enum.AutomaticSize.Y,
            AnchorPoint = a1.AnchorPoint,
            Position = a1.Position,
            Size = if not constrainedWidth then
                nil
            else
                UDim2.new(constrainedWidth.Scale, constrainedWidth.Offset, 0, 0),
            ClipsDescendants = constrainedWidth ~= nil,
            ZIndex = a1.ZIndex,
        },
        a1.children
    )
end

local function ItemCardHeaderCornersOverlay(a1)
    -- Line: 46
    -- upvalues: useTokens (val), FFlagAXMarketplaceItemCardIndicatorStack (val), React (val), CornerSlot (val)
    -- types: a1: table
    local Small = useTokens().Gap.Small
    local v1 = if not FFlagAXMarketplaceItemCardIndicatorStack then
        Small
    else
        Small + (a1.bottomInset or 0)
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v2 = {
        ItemCardHeaderTopLeftSlot = if not a1.topLeftSlot then
            nil
        else
            React.createElement(
                CornerSlot,
                {
                    AnchorPoint = Vector2.new(0, 0),
                    Position = UDim2.fromOffset(Small, Small),
                    constrainedWidth = if not a1.constrainTopLeftSlot then nil else UDim.new(1, -2 * Small),
                    ZIndex = a1.ZIndex or 2,
                },
                a1.topLeftSlot
            ),
    }
    v2.ItemCardHeaderTopRightSlot = if not a1.topRightSlot then
        nil
    else
        React.createElement(
            CornerSlot,
            {
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -Small, 0, Small),
                ZIndex = a1.ZIndex or 2,
            },
            a1.topRightSlot
        )
    v2.ItemCardHeaderBottomLeftSlot = if not a1.bottomLeftSlot then
        nil
    else
        React.createElement(
            CornerSlot,
            {
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.new(0, Small, 1, -v1),
                ZIndex = a1.ZIndex or 2,
            },
            a1.bottomLeftSlot
        )
    v2.ItemCardHeaderBottomRightSlot = if not a1.bottomRightSlot then
        nil
    else
        React.createElement(
            CornerSlot,
            {
                AnchorPoint = Vector2.new(1, 1),
                Position = UDim2.new(1, -Small, 1, -v1),
                ZIndex = a1.ZIndex or 2,
            },
            a1.bottomRightSlot
        )

    return createElement(Fragment, nil, v2)
end

if FFlagAXItemCardComponentsMemo then
    return (React.memo(ItemCardHeaderCornersOverlay))
end

return ItemCardHeaderCornersOverlay