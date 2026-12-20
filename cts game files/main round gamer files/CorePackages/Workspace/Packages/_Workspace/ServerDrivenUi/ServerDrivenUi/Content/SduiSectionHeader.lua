-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiSectionHeader
-- Decompile time: 15.91 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local combineReactTags = (require(Parent.RoactUtils)).combineReactTags
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local Responsive = require(Parent.Responsive)
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local IconWithTooltip = require(Parent.AppBlox).IconWithTooltip
local SduiTextIconRow = require(ServerDrivenUi.Content.SduiTextIconRow)
local Images = (require(Parent.FoundationImages)).Images
local GetImageData = require(Parent.RobloxAppAssets).GetImageData
local FFlagLuaAppSduiPersonalizedRecommendationsEntryPoint = require(Parent.SharedFlags).FFlagLuaAppSduiPersonalizedRecommendationsEntryPoint
local FFlagLuaAppEnableSduiHomePage = require(Parent.SharedFlags).FFlagLuaAppEnableSduiHomePage
local u58 = game:DefineFastFlag("LuaAppSduiSeeAllArrowIconMigration2", false)

return React.memo(function(a1)
    -- Line: 86
    -- upvalues: useTokens (val), Responsive (val), u58 (val), GetImageData (val), Images (val), React (val), View (val)
    -- upvalues: FFlagLuaAppEnableSduiHomePage (val), combineReactTags (val), SduiTextIconRow (val)
    -- upvalues: IconWithTooltip (val), TooltipOrientation (val)
    -- upvalues: FFlagLuaAppSduiPersonalizedRecommendationsEntryPoint (val)
    -- types: a1: table
    local v1, v2
    local layoutOrder = a1.layoutOrder
    local anchorPoint = a1.anchorPoint
    local automaticSize = a1.automaticSize
    local size = a1.size
    local zIndex = a1.zIndex
    local position = a1.position
    local v3 = useTokens()
    local titleFontStyle = a1.titleFontStyle or v3.Typography.HeadingSmall
    local titleColor = a1.titleColor or v3.Color.Content.Emphasis
    local subtitleFontStyle = a1.subtitleFontStyle or v3.Typography.BodyMedium
    local subtitleColor = a1.subtitleColor or v3.Color.Content.Default
    local verticalGap = a1.verticalGap or v3.Gap.XXSmall
    local Small = v3.Gap.Small
    local titleGap = a1.titleGap or v3.Gap.XXSmall
    local titleIconWidth = a1.titleIconWidth or v3.Size.Size_600

    if a1.subtitleText == nil then
        v1 = a1.subtitleComponent ~= nil
    else
        v1 = true

        if a1.subtitleText == "" then
            v1 = a1.subtitleComponent ~= nil
        end
    end

    local onSubtitleActivated = if not a1.onSubtitleActivated then
        a1.onTitleActivated
    else
        a1.onSubtitleActivated
    local subtitleGap = a1.subtitleGap or v3.Gap.XXSmall
    local subtitleIconWidth = a1.subtitleIconWidth or v3.Size.Size_400
    local Size_700 = v3.Size.Size_700
    local v4 = Responsive.usePreferredInput()
    local allowInteractionForDirectionalInput = a1.allowInteractionForDirectionalInput
        or v4 ~= Responsive.Input.Directional
    local iconComponent = allowInteractionForDirectionalInput

    if iconComponent then
        iconComponent = true

        if a1.infoText == nil then
            iconComponent = a1.iconComponent
        end
    end

    local v5 = allowInteractionForDirectionalInput and a1.onTitleActivated ~= nil
    local v6 = allowInteractionForDirectionalInput and (v5 or a1.onSubtitleActivated ~= nil)
    local titleIcon = nil

    if u58 then
        titleIcon = a1.titleIcon

        if titleIcon then
            if titleIcon == GetImageData("LuaApp/icons/GameDetails/navigation/pushRight_small")
                or titleIcon == Images["icons/navigation/pushRight_small"] then
                titleIcon = Images["icons/actions/cycleRight"]
                titleIconWidth = v3.Size.Size_500
                titleGap = v3.Gap.XSmall
            end
        end
    end

    local iconComponent_2 = if not a1.iconComponent then
        a1.iconComponent
    else
        React.createElement(
            View,
            {tag = "auto-xy", LayoutOrder = 2},
            {IconComponent = a1.iconComponent}
        )

    if not FFlagLuaAppEnableSduiHomePage then
        v2 = nil
    else
        v2 = combineReactTags(a1.tag, if not a1.testId then nil else ("data-testid=%*"):format(a1.testId))
    end

    local createElement_2 = React.createElement
    local v7 = {Position = position, AnchorPoint = anchorPoint}
    v7.AutomaticSize = automaticSize or Enum.AutomaticSize.Y
    v7.Size = size or UDim2.new(1, 0, 0, 0)
    v7.BackgroundTransparency = 1
    v7.BorderSizePixel = 0
    v7.LayoutOrder = layoutOrder
    v7.ZIndex = zIndex
    local Tag = React.Tag
    v7[Tag] = if FFlagLuaAppEnableSduiHomePage then
        v2
    else
        if not a1.testId then nil else ("data-testid=%*"):format(a1.testId)
    local v8 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, Small),
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
    }
    local createElement_4 = React.createElement
    local v9 = {LayoutOrder = 1, Text = if not v5 then nil else ""}
    v9.TextTransparency = if not v5 then nil else 1
    v9.Size = UDim2.new(1, 0, 0, 0)
    v9.AutomaticSize = Enum.AutomaticSize.Y
    v9.BackgroundTransparency = 1
    v9.BorderSizePixel = 0
    v9.AutoButtonColor = if not v5 then nil else false
    local Activated = React.Event.Activated
    v9[Activated] = if not v5 then nil else a1.onTitleActivated
    v9.Active = v5
    v9.Selectable = v5
    local v10 = {
        UIFlexItem = React.createElement(
            "UIFlexItem",
            {FlexMode = Enum.UIFlexMode.Shrink}
        ),
    }
    v10.UIListLayout = React.createElement(
        "UIListLayout",
        {
            HorizontalFlex = Enum.UIFlexAlignment.Fill,
            SortOrder = Enum.SortOrder.Name,
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0, verticalGap),
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
        }
    )
    local titleComponent = a1.titleComponent

    if not titleComponent then
        local createElement_7 = React.createElement
        titleComponent = createElement_7(
            SduiTextIconRow,
            {
                testId = "--sdui-section-header-title",
                gap = titleGap,
                text = a1.titleText,
                fontStyle = titleFontStyle,
                textColor = titleColor.Color3,
                textFlexMode = Enum.UIFlexMode.Shrink,
                icon = if not allowInteractionForDirectionalInput then
                    nil
                else
                    if not u58 then a1.titleIcon else titleIcon,
                iconWidth = titleIconWidth,
                iconColor = titleColor.Color3,
                selectable = v5,
            }
        )
            or nil
    end

    v10.ContentRow1 = titleComponent
    local subtitleComponent = a1.subtitleComponent

    if not subtitleComponent then
        if not v1 then
            subtitleComponent = nil
        else
            local createElement_8 = React.createElement
            subtitleComponent = createElement_8(
                SduiTextIconRow,
                {
                    testId = "--sdui-section-header-subtitle",
                    onActivated = onSubtitleActivated,
                    gap = subtitleGap,
                    text = a1.subtitleText,
                    fontStyle = subtitleFontStyle,
                    textColor = subtitleColor.Color3,
                    textFlexMode = Enum.UIFlexMode.Shrink,
                    icon = if not allowInteractionForDirectionalInput then nil else a1.subtitleIcon,
                    iconWidth = subtitleIconWidth,
                    iconColor = subtitleColor.Color3,
                    selectable = v6,
                }
            )
                or nil
        end
    end

    v10.ContentRow2 = subtitleComponent
    v8.LeftContentFrame = createElement_4(if not v5 then "Frame" else "TextButton", v9, v10)
    local v11 = iconComponent_2

    if not v11 then
        if not iconComponent or not a1.infoText then
            v11 = nil
        else
            local createElement_9 = React.createElement
            v9 = {
                layoutOrder = 2,
                triggerPointName = "IconWithTooltip",
                supportVR = true,
                supportTenFootUi = true,
                tooltipOrientation = TooltipOrientation.Bottom,
                hoverText = a1.infoText,
                onActivateTooltip = a1.onInfoIconActivated,
                size = UDim2.new(0, Size_700, 0, Size_700),
            }
            v10 = if not v1 then UDim2.new(1, 0, 0.5, 0) else UDim2.new(1, 0, 0, 0)
            v9.position = v10
            v10 = if not v1 then Vector2.new(1, 0.5) else Vector2.new(1, 0)
            v9.anchorPoint = v10
            v11 = createElement_9(IconWithTooltip, v9) or nil
        end
    end

    v8.IconWithTooltip = v11
    v8.RightComponent = if not FFlagLuaAppSduiPersonalizedRecommendationsEntryPoint
        or not a1.rightComponent then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 3, tag = "auto-xy"},
            {RightComponent = a1.rightComponent}
        )

    return createElement_2("Frame", v7, v8)
end)