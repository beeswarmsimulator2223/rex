-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiTileFooter
-- Decompile time: 27.92 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local TextSize = require(Parent.TextSize)

return React.memo(function(a1)
    -- Line: 60
    -- upvalues: TextSize (val), useTokens (val), normalizeFontFace (val), React (val), ImageSetLabel (val)
    -- types: a1: table
    local v1, v2, v3
    local layoutOrder = a1.layoutOrder
    local anchorPoint = a1.anchorPoint
    local automaticSize = a1.automaticSize
    local size = a1.size
    local zIndex = a1.zIndex
    local position = a1.position
    local selectable = a1.selectable
    local v4 = TextSize.getTextSizeStore(false).getTextSizeOffset(false)
    local v5 = useTokens()
    local fontStyle = a1.fontStyle or v5.Typography.BodyMedium
    local v6 = normalizeFontFace(fontStyle.Font)
    local textColor = a1.textColor or v5.Color.Content.Default.Color3
    local v7 = if not a1.iconWidth then
        UDim2.new(0, v5.Size.Size_350, 0, v5.Size.Size_350)
    else
        UDim2.new(0, a1.iconWidth, 0, a1.iconWidth)
    local v8 = a1.iconColor or textColor
    local v9 = math.ceil(fontStyle.LineHeight * fontStyle.FontSize + v4)
    local textIconGap = a1.textIconGap or v5.Gap.XSmall
    local sectionGap = a1.sectionGap or v5.Gap.Small
    local v10 = a1.onActivated ~= nil

    if not a1.leftIcon
        and not a1.leftIconComponent
        and not a1.rightIcon
        and not a1.rightIconComponent
        and not a1.rightText
        and not v10 then
        local createElement = React.createElement
        local v11 = {}
        local Tag = React.Tag
        v11[Tag] = if not a1.testId then nil else ("data-testid=%*"):format(a1.testId)
        v11.Position = position
        v11.AnchorPoint = anchorPoint
        v11.AutomaticSize = automaticSize or Enum.AutomaticSize.X
        v11.Size = size or UDim2.new(0, 0, 0, v9)
        v11.BackgroundTransparency = 1
        v11.BorderSizePixel = 0
        v11.LayoutOrder = layoutOrder
        v11.ZIndex = zIndex
        v11.Text = a1.leftText or ""
        v11.FontFace = v6
        v11.TextSize = fontStyle.FontSize
        v11.TextTransparency = 0
        v11.TextColor3 = textColor
        v11.TextWrapped = false
        v11.TextTruncate = Enum.TextTruncate.SplitWord
        v11.TextXAlignment = Enum.TextXAlignment.Left
        v1 = {}
        v2 = a1.leftTextFlexMode
            and React.createElement(
                "UIFlexItem",
                {FlexMode = a1.leftTextFlexMode}
            )
            or nil
        v1.UIFlexItem = v2

        return createElement("TextLabel", v11, v1)
    end

    local v12 = true

    if a1.rightIcon == nil then
        v12 = true

        if a1.rightIconComponent == nil then
            v12 = a1.rightText ~= nil
        end
    end

    local createElement_3 = React.createElement
    v1 = {}
    local Tag_2 = React.Tag
    v1[Tag_2] = if not a1.testId then nil else ("data-testid=%*"):format(a1.testId)
    v1.Position = position
    v1.AnchorPoint = anchorPoint
    v1.AutomaticSize = automaticSize or Enum.AutomaticSize.X
    v1.Size = size or UDim2.new(0, 0, 0, v9)
    v1.BackgroundTransparency = 1
    v1.BorderSizePixel = 0
    v1.LayoutOrder = layoutOrder
    v1.ZIndex = zIndex
    v1.Text = if not v10 then nil else ""
    v1.TextTransparency = if not v10 then nil else 1
    v1.AutoButtonColor = if not v10 then nil else false
    local Activated = React.Event.Activated
    v1[Activated] = if not v10 then nil else a1.onActivated
    v1.Active = v10
    v1.Selectable = if selectable == nil then false else selectable
    v2 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.Name,
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, textIconGap),
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
    }
    local leftIconComponent = a1.leftIconComponent
        or a1.leftIcon
            and React.createElement(
                ImageSetLabel,
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    ImageTransparency = 0,
                    Size = v7,
                    ImageColor3 = v8,
                    Image = a1.leftIcon,
                }
            )
            or nil
    v2["1_LeftIcon"] = leftIconComponent
    local createElement_6 = React.createElement
    local v13 = {
        BackgroundTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        LayoutOrder = 2,
        Text = a1.leftText or "",
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.new(0, 0, 0, v9),
        FontFace = v6,
        TextSize = fontStyle.FontSize,
        TextColor3 = textColor,
        TextTruncate = Enum.TextTruncate.SplitWord,
        TextXAlignment = Enum.TextXAlignment.Left,
    }
    local v14 = {}
    local v15 = a1.leftTextFlexMode
        and React.createElement(
            "UIFlexItem",
            {FlexMode = a1.leftTextFlexMode}
        )
        or nil
    v14.UIFlexItem = v15
    v14.UIPadding = if not v12 then
        nil
    else
        React.createElement(
            "UIPadding",
            {PaddingRight = UDim.new(0, sectionGap - textIconGap)}
        )
    v2["2_LeftText"] = createElement_6("TextLabel", v13, v14)
    local rightIconComponent = a1.rightIconComponent
        or a1.rightIcon
            and React.createElement(
                ImageSetLabel,
                {
                    LayoutOrder = 3,
                    BackgroundTransparency = 1,
                    ImageTransparency = 0,
                    Size = v7,
                    ImageColor3 = v8,
                    Image = a1.rightIcon,
                }
            )
            or nil
    v2["3_RightIcon"] = rightIconComponent

    if not a1.rightText then
        v3 = nil
    else
        local createElement_10 = React.createElement
        v13 = {
            BackgroundTransparency = 1,
            TextTransparency = 0,
            TextWrapped = false,
            LayoutOrder = 4,
            Text = a1.rightText or "",
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.new(0, 0, 0, v9),
            FontFace = v6,
            TextSize = fontStyle.FontSize,
            TextColor3 = textColor,
            TextTruncate = Enum.TextTruncate.SplitWord,
            TextXAlignment = Enum.TextXAlignment.Left,
        }
        v14 = {}
        local createElement_11 = React.createElement
        local v16 = {}
        local rightTextFlexMode = a1.rightTextFlexMode or Enum.UIFlexMode.Shrink
        v16.FlexMode = rightTextFlexMode
        v14.UIFlexItem = createElement_11("UIFlexItem", v16)
        v3 = createElement_10("TextLabel", v13, v14) or nil
    end

    v2["4_RightText"] = v3

    return createElement_3(if not v10 then "Frame" else "TextButton", v1, v2)
end)