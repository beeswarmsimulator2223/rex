-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.Upsells.IdentityVerification.ProgressTile
-- Decompile time: 3.31 ms

local Parent = script:FindFirstAncestor("AmpUpsell").Parent
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local Loading = Foundation.Loading
local React = require(Parent.React)
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local useStyle = UIBlox.Core.Style.useStyle

return function(a1)
    -- Line: 24
    -- upvalues: useStyle (val), React (val), ImageSetLabel (val), Images (val), Loading (val), IconSize (val)
    -- upvalues: StyledTextLabel (val)
    -- types: a1: table
    local frameHeight = a1.frameHeight
    local layoutOrder = a1.layoutOrder
    local finished = a1.finished
    local progressText = a1.progressText
    local v1 = useStyle()
    local createElement = React.createElement
    local v2 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, frameHeight),
        LayoutOrder = layoutOrder,
    }
    local v3 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 12),
            }
        ),
    }
    local v4 = if not finished then
        React.createElement(
            Loading,
            {size = IconSize.Small}
        )
    else
        React.createElement(
            ImageSetLabel,
            {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                Size = UDim2.new(0, frameHeight, 0, frameHeight),
                ScaleType = Enum.ScaleType.Fit,
                Image = Images["icons/status/success"],
                ImageTransparency = v1.Theme.SystemPrimaryDefault.Transparency,
                ImageColor3 = v1.Theme.IconEmphasis.Color,
            }
        )
    v3.StatusIcon = v4
    v3.TextFrame = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(1, -frameHeight - 12, 0, frameHeight),
        },
        {
            ProgressText = React.createElement(
                StyledTextLabel,
                {
                    lineHeight = 1,
                    text = progressText,
                    fontStyle = v1.Font.CaptionBody,
                    colorStyle = v1.Theme.TextDefault,
                    size = UDim2.new(1, 0, 1, 0),
                    textTruncate = Enum.TextTruncate.AtEnd,
                    textXAlignment = Enum.TextXAlignment.Left,
                    textYAlignment = Enum.TextYAlignment.Center,
                }
            ),
        }
    )

    return createElement("Frame", v2, v3)
end