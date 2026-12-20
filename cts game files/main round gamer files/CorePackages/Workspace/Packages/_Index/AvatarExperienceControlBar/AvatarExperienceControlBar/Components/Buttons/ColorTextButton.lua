-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.Components.Buttons.ColorTextButton
-- Decompile time: 2.41 ms

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local Parent = AvatarExperienceControlBar.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local useSemanticTokens = require(AvatarExperienceControlBar.Hooks.useSemanticTokens)
local useLocalization = Localization.Hooks.useLocalization
local useHoverBinding = require(AvatarExperienceControlBar.Hooks.useHoverBinding)
local ColorItem = require(AvatarExperienceControlBar.Components.Items.ColorItem)

return (React.forwardRef(function(a1, a2)
    -- Line: 27
    -- upvalues: useSemanticTokens (val), useHoverBinding (val), useLocalization (val), React (val), Foundation (val)
    -- upvalues: ColorItem (val)
    -- types: a1: table
    local u3 = useSemanticTokens()
    local v1, v2 = useHoverBinding()
    local radius = if not a1.radius then u3.defaultIconTextButtonRadius else a1.radius
    local v3 = useLocalization({text = a1.localizedTextKey})

    return React.createElement(
        Foundation.View,
        {
            tag = "auto-xy size-full-0 clip row gap-xsmall items-center",
            onActivated = a1.onActivated,
            isDisabled = a1.disabled,
            ref = a2,
            onStateChanged = v2,
            backgroundStyle = v1:map(function(a1) -- Line: 44; upvalues: u3 (val)
                return {
                    Color3 = u3.hoverIconBackgroundStyle.Color3,
                    Transparency = if not a1 then 1 else u3.hoverIconBackgroundStyle.Transparency,
                }
            end),
            padding = {
                left = UDim.new(0, u3.textButtonPaddingLeft),
                right = UDim.new(0, u3.textButtonPaddingRight),
                top = UDim.new(0, u3.textButtonPaddingY),
                bottom = UDim.new(0, u3.textButtonPaddingY),
            },
            cornerRadius = UDim.new(0, radius),
            Visible = a1.Visible,
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Color = React.createElement(
                ColorItem,
                {
                    disabled = true,
                    Selectable = false,
                    colors = a1.colors,
                    size = a1.size,
                    colorSize = a1.colorSize,
                    onActivated = a1.onActivated,
                }
            ),
            Text = React.createElement(
                Foundation.Text,
                {
                    tag = "auto-xy text-title-medium content-emphasis",
                    Text = if not v3.text then a1.text else v3.text,
                }
            ),
        }
    )
end))