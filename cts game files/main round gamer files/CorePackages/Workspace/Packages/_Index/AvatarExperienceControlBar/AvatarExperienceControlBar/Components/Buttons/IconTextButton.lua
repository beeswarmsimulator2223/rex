-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.Components.Buttons.IconTextButton
-- Decompile time: 3.43 ms

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local Parent = AvatarExperienceControlBar.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local useSemanticTokens = require(AvatarExperienceControlBar.Hooks.useSemanticTokens)
local useLocalization = Localization.Hooks.useLocalization
local useHoverBinding = require(AvatarExperienceControlBar.Hooks.useHoverBinding)
local isBuilderIcon = Foundation.Utility.isBuilderIcon
local FFlagAXMigrateBuilderIcons = require(Parent.AvatarExperienceFlags).FFlagAXMigrateBuilderIcons
local FFlagAXResetAvatarButton = (require(Parent.AvatarExperienceFlags)).FFlagAXResetAvatarButton

return (React.forwardRef(function(a1, a2)
    -- Line: 29
    -- upvalues: useSemanticTokens (val), useHoverBinding (val), useLocalization (val), FFlagAXMigrateBuilderIcons (val)
    -- upvalues: isBuilderIcon (val), React (val), Foundation (val), FFlagAXResetAvatarButton (val)
    -- types: a1: table
    local u3 = useSemanticTokens()
    local v1, v2 = useHoverBinding()
    local radius = if not a1.radius then u3.defaultIconTextButtonRadius else a1.radius
    local v3 = useLocalization({text = a1.localizedTextKey})
    local text = if not v3.text then a1.text else v3.text
    local iconSize = if not a1.iconSize then u3.defaultIconSize else a1.iconSize
    local v4 = FFlagAXMigrateBuilderIcons and isBuilderIcon(a1.icon)
    local createElement = React.createElement
    local View = Foundation.View
    local v5 = {
        tag = "auto-xy size-full-0 clip row gap-xsmall items-center",
        onActivated = a1.onActivated,
        isDisabled = a1.disabled,
        ref = a2,
        onStateChanged = v2,
        GroupTransparency = if not FFlagAXResetAvatarButton then
            nil
        else
            if not a1.disabled then
                u3.contentForegroundStyle.Transparency
            else
                u3.contentDisabledTransparency,
        backgroundStyle = v1:map(function(a1) -- Line: 55; upvalues: u3 (val)
            return {
                Color3 = u3.hoverIconBackgroundStyle.Color3,
                Transparency = if not a1 then 1 else u3.hoverIconBackgroundStyle.Transparency,
            }
        end),
        cornerRadius = UDim.new(0, radius),
        padding = {
            left = UDim.new(0, u3.textButtonPaddingLeft),
            right = UDim.new(0, u3.textButtonPaddingRight),
            top = UDim.new(0, u3.textButtonPaddingY),
            bottom = UDim.new(0, u3.textButtonPaddingY),
        },
        Visible = a1.Visible,
        LayoutOrder = a1.LayoutOrder,
    }
    local v6 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v7 = {
        Size = UDim2.new(0, u3.iconTextButtonIconContainerSize, 0, u3.iconTextButtonIconContainerSize),
        tag = if not FFlagAXMigrateBuilderIcons then
            "radius-circle"
        else
            {["radius-circle"] = true, ["row align-x-center align-y-center"] = v4},
    }
    local v8 = {}
    local v9 = if not v4 then
        React.createElement(
            Foundation.Image,
            {
                tag = "position-center-center anchor-center-center",
                Image = a1.icon,
                Size = UDim2.new(0, iconSize, 0, iconSize),
                imageStyle = u3.contentForegroundStyle,
            }
        )
    else
        React.createElement(
            Foundation.Icon,
            {
                tag = "position-center-center anchor-center-center",
                name = a1.icon,
                size = iconSize,
                style = u3.contentForegroundStyle,
            }
        )
    v8.IconImage = v9
    v6.Icon = createElement_2(View_2, v7, v8)
    v6.Text = React.createElement(
        Foundation.Text,
        {tag = "auto-xy text-title-medium content-emphasis", Text = text}
    )

    return createElement(View, v5, v6)
end))