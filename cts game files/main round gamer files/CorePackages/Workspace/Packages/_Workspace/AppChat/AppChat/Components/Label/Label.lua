-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Label.Label
-- Decompile time: 4.64 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local memo = React.memo
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = (require(Parent.Foundation)).Utility.normalizeFontFace
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local useStyle = UIBlox.Core.Style.useStyle
local u30 = {bodyText = ""}

return memo(function(a1)
    -- Line: 34
    -- upvalues: Cryo (val), u30 (val), useStyle (val), React (val), ImageSetLabel (val), normalizeFontFace (val)
    -- types: a1: table
    local v1
    local v2 = Cryo.Dictionary.join(u30, a1)
    local v3 = useStyle()
    local v4 = v2.style or v3
    local Size_100 = v4.Tokens.Size.Size_100
    local Size_150 = v4.Tokens.Size.Size_150
    local Size_300 = v4.Tokens.Size.Size_300
    local createElement = React.createElement
    local v5 = {BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.X}
    local backgroundColor3 = v2.backgroundColor3 or v4.Theme.BackgroundDefault.Color
    v5.BackgroundColor3 = backgroundColor3
    local backgroundTransparency = v2.backgroundTransparency
        or v4.Theme.BackgroundDefault.Transparency
    v5.BackgroundTransparency = backgroundTransparency
    v5.Size = UDim2.new(0, 0, 0, v4.Tokens.Size.Size_500)
    v5.LayoutOrder = v2.layoutOrder
    local v6 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, Size_100),
            }
        ),
    }
    v6.ContentPadding = React.createElement(
        "UIPadding",
        {
            PaddingLeft = UDim.new(0, Size_100),
            PaddingRight = UDim.new(0, Size_150),
            PaddingBottom = UDim.new(0, Size_100),
            PaddingTop = UDim.new(0, Size_100),
        }
    )
    local createElement_4 = React.createElement
    local v7 = {CornerRadius = UDim.new(0, v4.Tokens.Radius.Small)}
    v6.UICorner = createElement_4("UICorner", v7)

    if not v2.iconImage then
        v1 = nil
    else
        local createElement_5 = React.createElement
        v7 = {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(0, Size_300, 0, Size_300),
            Image = v2.iconImage,
        }
        local imageColor3 = v2.imageColor3 or v4.Theme.IconEmphasis.Color
        v7.ImageColor3 = imageColor3
        local imageTransparency = v2.imageTransparency or v4.Theme.IconEmphasis.Transparency
        v7.ImageTransparency = imageTransparency
        v1 = createElement_5(ImageSetLabel, v7)
    end

    v6.IconImage = v1
    local createElement_6 = React.createElement
    v7 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        AutomaticSize = Enum.AutomaticSize.X,
        FontFace = normalizeFontFace(v4.Tokens.Typography.BodyLarge.Font),
        Size = UDim2.new(0, 0, 1, 0),
        Text = v2.bodyText,
    }
    local bodyTextColor3 = v2.bodyTextColor3 or v4.Theme.TextEmphasis.Color
    v7.TextColor3 = bodyTextColor3
    v7.TextSize = v4.Tokens.FontSize.FontSize_250
    v7.TextXAlignment = Enum.TextXAlignment.Left
    v7.TextYAlignment = Enum.TextYAlignment.Center
    v6.BodyText = createElement_6("TextLabel", v7)

    return createElement("Frame", v5, v6)
end)