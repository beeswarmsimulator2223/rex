-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.IconButton
-- Decompile time: 2.98 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local v1 = Roact.PureComponent:extend("IconButton")

function v1.render(a1) -- Line: 6; upvalues: Roact (val)
    local visible = a1.props.visible
    local anchorPoint = a1.props.anchorPoint
    local position = a1.props.position
    local size = a1.props.size
    local zIndex = a1.props.zIndex
    local onClick = a1.props.onClick
    local iconHorizontalAlignment = a1.props.iconHorizontalAlignment
        or Enum.HorizontalAlignment.Center
    local iconVerticalAlignment = a1.props.iconVerticalAlignment
        or Enum.VerticalAlignment.Center
    local iconSpritePath = a1.props.iconSpritePath
    local iconSpriteFrame = a1.props.iconSpriteFrame
    local v1 = a1.props.horizontalInset or 12
    local v2 = 0
    local v3 = 1

    if iconHorizontalAlignment == Enum.HorizontalAlignment.Center then
        v1 = 0
    elseif iconHorizontalAlignment == Enum.HorizontalAlignment.Left then
        position = UDim2.new(position.X.Scale, position.X.Offset - v1, position.Y.Scale, position.Y.Offset)
    elseif iconHorizontalAlignment == Enum.HorizontalAlignment.Right then
        position = UDim2.new(position.X.Scale, position.X.Offset + v1, position.Y.Scale, position.Y.Offset)
        v2 = 1
        v3 = 0
    end

    return Roact.createElement(
        "ImageButton",
        {
            Visible = visible,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = anchorPoint,
            Position = position,
            Size = UDim2.new(size.X.Scale, size.X.Offset + v1, size.Y.Scale, size.Y.Offset),
            ZIndex = zIndex,
            [Roact.Event.Activated] = onClick,
        },
        {
            IconLayout = Roact.createElement(
                "UIListLayout",
                {
                    HorizontalAlignment = iconHorizontalAlignment,
                    VerticalAlignment = iconVerticalAlignment,
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            Offset = Roact.createElement(
                "Frame",
                {BorderSizePixel = 0, LayoutOrder = v2, Size = UDim2.new(0, v1, 0, 0)}
            ),
            BackIcon = Roact.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(0, iconSpriteFrame.size.X, 0, iconSpriteFrame.size.Y),
                    Image = iconSpritePath,
                    ImageRectOffset = iconSpriteFrame.offset,
                    ImageRectSize = iconSpriteFrame.size,
                    ZIndex = zIndex,
                    LayoutOrder = v3,
                }
            ),
        }
    )
end

return v1