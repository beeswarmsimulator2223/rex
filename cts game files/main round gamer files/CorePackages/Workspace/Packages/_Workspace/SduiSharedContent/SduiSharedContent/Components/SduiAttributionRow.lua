-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiAttributionRow
-- Decompile time: 12.74 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Icon = Foundation.Icon
local Image = Foundation.Image
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens

return React.memo(function(a1)
    -- Line: 56
    -- upvalues: useTokens (val), React (val), View (val), Foundation (val), Image (val), Text (val), Icon (val)
    -- types: a1: table
    local createElement_10, subtitleIconStyle, v1, v2
    local layoutOrder = a1.layoutOrder
    local zIndex = a1.zIndex
    local position = a1.position
    local size = a1.size
    local v3 = useTokens()
    local titleFontStyle = a1.titleFontStyle or v3.Typography.TitleMedium
    local subtitleFontStyle = a1.subtitleFontStyle or v3.Typography.BodyMedium
    local createElement = React.createElement
    local v4 = {
        tag = "row size-full-0 auto-y align-y-center align-x-left gap-medium",
        ZIndex = zIndex,
        Position = position,
        LayoutOrder = layoutOrder,
    }
    v4.Active = a1.onActivated ~= nil
    v4.onActivated = a1.onActivated
    v4.selection = {Selectable = false}
    v4.Size = size or UDim2.new(1, 0, 0, v3.Size.Size_1000)
    v4.testId = a1.testId
    v4.stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None}
    local v5 = {}
    local image = a1.image

    if image then
        local createElement_2 = React.createElement
        local v6 = {tag = "radius-medium", LayoutOrder = 1, Image = a1.image}
        local imageSize = a1.imageSize
            or UDim2.new(0, v3.Size.Size_1000, 0, v3.Size.Size_1000)
        v6.Size = imageSize
        image = createElement_2(Image, v6)
    end

    v5.Image = image
    local createElement_3 = React.createElement
    local v7 = {}
    local createElement_4 = React.createElement
    local v8 = {
        LayoutOrder = 1,
        tag = "auto-xy text-align-x-left",
        Text = a1.title,
        TextWrapped = a1.titleTextWrap,
    }
    local titleTextTruncate = a1.titleTextTruncate or Enum.TextTruncate.SplitWord
    v8.TextTruncate = titleTextTruncate
    local titleTextColor = a1.titleTextColor or v3.DarkMode.Content.Emphasis
    v8.textStyle = titleTextColor
    v8.fontStyle = a1.titleFontStyle or titleFontStyle
    local textContainerSize = a1.textContainerSize or UDim2.new(1, 0, 0, v3.Size.Size_500)
    v8.Size = textContainerSize
    v7.Title = createElement_4(Text, v8)
    local createElement_5 = React.createElement
    v8 = {LayoutOrder = 2}
    local textContainerSize_2 = a1.textContainerSize
        or UDim2.new(1, 0, 0, v3.Size.Size_500)
    v8.Size = textContainerSize_2
    v8.onActivated = a1.subtitleOnActivated
    v8.tag = {
        ["row size-full-0 auto-y"] = true,
        ["align-y-center gap-xsmall"] = a1.subtitleIconName ~= nil,
    }
    local v9 = {}
    local createElement_6 = React.createElement
    local v10 = {
        LayoutOrder = 1,
        tag = "auto-xy text-align-x-left",
        Text = a1.subtitle,
        onActivated = a1.subtitleOnActivated,
        fontStyle = a1.subtitleFontStyle or subtitleFontStyle,
    }
    local subtitleTextColor = a1.subtitleTextColor or v3.DarkMode.Content.Emphasis
    v10.textStyle = subtitleTextColor
    v10.TextWrapped = a1.subtitleTextWrap
    local subtitleTextTruncate = a1.subtitleTextTruncate or Enum.TextTruncate.SplitWord
    v10.TextTruncate = subtitleTextTruncate
    v9.Subtitle = createElement_6(Text, v10)

    if not a1.subtitleIconName then
        if not a1.subtitleIconName then
            v2 = nil
        else
            createElement_10 = React.createElement
            v10 = {
                LayoutOrder = 2,
                size = if not a1.subtitleIconSize then nil else a1.subtitleIconSize,
                name = a1.subtitleIconName,
                variant = if not a1.subtitleIconVariant then nil else a1.subtitleIconVariant,
            }
            subtitleIconStyle = if not a1.subtitleIconStyle then
                v3.Color.System.Emphasis
            else
                a1.subtitleIconStyle
            v10.style = subtitleIconStyle
            v2 = createElement_10(Icon, v10)
        end
    elseif a1.subtitleBackgroundIconName then
        local createElement_7 = React.createElement
        local v11 = {}
        local createElement_8 = React.createElement
        local v12 = {
            size = if not a1.subtitleIconSize then nil else a1.subtitleIconSize,
            name = a1.subtitleBackgroundIconName,
        }
        local subtitleBackgroundIconStyle = if not a1.subtitleBackgroundIconStyle then
            v3.Color.System.Emphasis
        else
            a1.subtitleBackgroundIconStyle
        v12.style = subtitleBackgroundIconStyle
        v11.BackgroundIcon = createElement_8(Icon, v12)
        v11.ForegroundIcon = React.createElement(
            Icon,
            {
                size = if not a1.subtitleIconSize then nil else a1.subtitleIconSize,
                variant = if not a1.subtitleIconVariant then nil else a1.subtitleIconVariant,
                name = a1.subtitleIconName,
                style = a1.subtitleIconStyle,
            }
        )
        v2 = createElement_7(
            View,
            {LayoutOrder = 2, tag = "auto-xy"},
            v11
        )
    elseif not a1.subtitleIconName then
        v2 = nil
    else
        createElement_10 = React.createElement
        v10 = {
            LayoutOrder = 2,
            size = if not a1.subtitleIconSize then nil else a1.subtitleIconSize,
            name = a1.subtitleIconName,
            variant = if not a1.subtitleIconVariant then nil else a1.subtitleIconVariant,
        }
        subtitleIconStyle = if not a1.subtitleIconStyle then
            v3.Color.System.Emphasis
        else
            a1.subtitleIconStyle
        v10.style = subtitleIconStyle
        v2 = createElement_10(Icon, v10)
    end

    v9.Icon = v2
    v7.SubtitleContainer = createElement_5(View, v8, v9)

    if not a1.caption then
        v1 = nil
    else
        local createElement_11 = React.createElement
        v8 = {
            LayoutOrder = 3,
            tag = "auto-xy text-align-x-left text-truncate-split-word",
            Text = a1.caption,
        }
        local captionTextColor = a1.captionTextColor or v3.Color.Content.Default
        v8.textStyle = captionTextColor
        local captionFontStyle = a1.captionFontStyle or v3.Typography.CaptionBody
        v8.fontStyle = captionFontStyle
        v8.Size = a1.textContainerSize
        v1 = createElement_11(Text, v8)
    end

    v7.Caption = v1
    v5.TextContainer = createElement_3(
        View,
        {LayoutOrder = 2, tag = "col auto-xy fill"},
        v7
    )
    local rightButtonContent = a1.rightButtonContent
        and React.createElement(
            View,
            {LayoutOrder = 3, tag = "auto-xy row"},
            {ButtonContent = a1.rightButtonContent}
        )
    v5.RightButtonContent = rightButtonContent

    return createElement(View, v4, v5)
end)