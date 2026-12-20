-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.ItemCard.ItemCardHeader
-- Decompile time: 1.81 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local useDesignTokens = require(Parent.Style).useDesignTokens
local FFlagAXItemCardComponentsMemo = (require(Parent.AvatarExperienceFlags)).FFlagAXItemCardComponentsMemo

local function ItemCardHeader(a1) -- Line: 19; upvalues: useDesignTokens (val), React (val); types: a1: table
    local v1 = useDesignTokens()
    local v2 = UDim.new(0, v1.Radius.Medium)
    local Shimmer = v1.Color.Common.Shimmer
    local createElement = React.createElement
    local v3 = {BorderSizePixel = 0}
    local Size = if not a1.Size then UDim2.fromScale(1, 1) else a1.Size
    v3.Size = Size
    v3.BackgroundColor3 = Shimmer.Color3
    local BackgroundTransparency = a1.BackgroundTransparency or Shimmer.Transparency
    v3.BackgroundTransparency = BackgroundTransparency
    v3.LayoutOrder = a1.LayoutOrder
    v3.ZIndex = a1.ZIndex

    return createElement(
        "Frame",
        v3,
        {
            CornerRadius = React.createElement(
                "UICorner",
                {CornerRadius = v2}
            ),
            AspectRatio = if a1.Size then
                nil
            else
                React.createElement(
                    "UIAspectRatioConstraint",
                    {
                        AspectRatio = a1.aspectRatio or 1,
                        AspectType = Enum.AspectType.FitWithinMaxSize,
                        DominantAxis = Enum.DominantAxis.Width,
                    }
                ),
            ItemCardHeaderChildren = React.createElement(React.Fragment, nil, a1.children),
            ItemCardHeaderOverlaySlot = a1.overlaySlot,
        }
    )
end

if FFlagAXItemCardComponentsMemo then
    return (React.memo(ItemCardHeader))
end

return ItemCardHeader