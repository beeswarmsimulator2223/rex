-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiTextIconRow
-- Decompile time: 11.57 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local checkAndFormatPossibleLink = (require(Parent.CollectionViews)).checkAndFormatPossibleLink
local TextSize = require(Parent.TextSize)
local u32 = {
    anchorPoint = "AnchorPoint",
    automaticSize = "AutomaticSize",
    backgroundColor3 = "BackgroundColor3",
    backgroundTransparency = "BackgroundTransparency",
    layoutOrder = "LayoutOrder",
    position = "Position",
    richText = "RichText",
    size = "Size",
    text = "Text",
    textTruncate = "TextTruncate",
    textWrapped = "TextWrapped",
    textXAlignment = "TextXAlignment",
    textYAlignment = "TextYAlignment",
    zIndex = "ZIndex",
}

local function applyOverrides(a1, a2) -- Line: 88; upvalues: u32 (val), Cryo (val); types: a1: table, a2: table?
    if a2 == nil then
        return a1
    end

    local v1 = {}

    for i, j in a2 do
        v1[u32[i] or i] = j
    end

    return Cryo.Dictionary.join(a1, v1)
end

return React.memo(function(a1)
    -- Line: 99
    -- upvalues: TextSize (val), useTokens (val), checkAndFormatPossibleLink (val), React (val), applyOverrides (val)
    -- upvalues: normalizeFontFace (val), ImageSetLabel (val)
    -- types: a1: table
    local layoutOrder = a1.layoutOrder
    local anchorPoint = a1.anchorPoint
    local automaticSize = a1.automaticSize
    local size = a1.size
    local zIndex = a1.zIndex
    local position = a1.position
    local selectable = a1.selectable
    local v1 = TextSize.getTextSizeStore(false).getTextSizeOffset(false)
    local v2 = useTokens()
    local fontStyle = a1.fontStyle or v2.Typography.HeadingSmall
    local textColor = a1.textColor or v2.Color.Content.Emphasis.Color3
    local v3 = math.ceil(fontStyle.LineHeight * fontStyle.FontSize + v1)
    local v4 = if not a1.iconWidth then
        UDim2.new(0, v3, 0, v3)
    else
        UDim2.new(0, a1.iconWidth, 0, a1.iconWidth)
    local v5 = a1.iconColor or textColor
    local v6 = a1.onActivated ~= nil
    local v7, v8 = checkAndFormatPossibleLink(a1.text)
    local createElement = React.createElement
    local v9 = {Position = position, AnchorPoint = anchorPoint, AutomaticSize = automaticSize}
    v9.Size = size or UDim2.new(1, 0, 0, v3)
    v9.BackgroundTransparency = a1.backgroundStyle and a1.backgroundStyle.Transparency or 1
    v9.BackgroundColor3 = a1.backgroundStyle and a1.backgroundStyle.Color3 or nil
    v9.BorderSizePixel = 0
    v9.LayoutOrder = layoutOrder
    v9.ZIndex = zIndex
    v9.Text = if not v6 then nil else ""
    v9.TextTransparency = if not v6 then nil else 1
    v9.AutoButtonColor = if not v6 then nil else false
    local Activated = React.Event.Activated
    v9[Activated] = if not v6 then nil else a1.onActivated
    v9.Active = v6
    v9.Selectable = selectable
    local Tag = React.Tag
    v9[Tag] = if not a1.testId then
        if not v6 then "data-testid=--sdui-text-icon-row" else "data-testid=--sdui-text-icon-row-button"
    else
        ("data-testid=%*"):format(a1.testId)
    local v10 = {
        UICorner = if not a1.cornerRadius then
            nil
        else
            React.createElement(
                "UICorner",
                {CornerRadius = a1.cornerRadius}
            ),
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, a1.gap or 0),
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
    }
    v10.Text = React.createElement(
        "TextLabel",
        applyOverrides(
            {
                BackgroundTransparency = 1,
                Text = v8 or "",
                AutomaticSize = Enum.AutomaticSize.X,
                Size = size or UDim2.new(0, 0, 0, v3),
                FontFace = normalizeFontFace(fontStyle.Font),
                TextSize = fontStyle.FontSize,
                TextTransparency = 0,
                TextColor3 = textColor,
                TextWrapped = false,
                TextTruncate = Enum.TextTruncate.SplitWord,
                TextXAlignment = Enum.TextXAlignment.Left,
                LayoutOrder = (if not a1.iconFirst then 1 else -1) * 1,
                RichText = if not v7 then nil else true,
                [React.Tag] = "data-testid=--sdui-text-icon-row-text",
            },
            a1.textOverrides
        ),
        {
            UIFlexItem = if not a1.textFlexMode then
                nil
            else
                React.createElement(
                    "UIFlexItem",
                    {FlexMode = a1.textFlexMode}
                ),
        }
    )
    v10.Icon = if not a1.icon then
        nil
    else
        React.createElement(
            ImageSetLabel,
            applyOverrides(
                {
                    LayoutOrder = (if not a1.iconFirst then 1 else -1) * 2,
                    Size = v4,
                    BackgroundTransparency = 1,
                    ImageColor3 = v5,
                    ImageTransparency = 0,
                    Image = a1.icon,
                    [React.Tag] = "data-testid=--sdui-text-icon-row-icon",
                },
                a1.iconOverrides
            )
        )

    return createElement(if not v6 then "Frame" else "TextButton", v9, v10)
end)