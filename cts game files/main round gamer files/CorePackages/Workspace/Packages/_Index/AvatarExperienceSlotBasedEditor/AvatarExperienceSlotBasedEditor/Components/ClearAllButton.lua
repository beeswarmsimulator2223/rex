-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Components.ClearAllButton
-- Decompile time: 3.33 ms

local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local Constants = require(script.Parent.Parent.Constants)
local Text = Foundation.Text
local FFlagAXMigrateBuilderIcons = (require(Parent.AvatarExperienceFlags)).FFlagAXMigrateBuilderIcons

return function(a1)
    -- Line: 33
    -- upvalues: useTokens (val), React (val), Icon (val), FFlagAXMigrateBuilderIcons (val), Constants (val)
    -- upvalues: IconSize (val), Text (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local createElement = React.createElement
    local v3 = {BackgroundTransparency = 1}
    local Size = a1.Size
        or UDim2.fromOffset(v2.Size.Size_2500, v2.Size.Size_2500)
    v3.Size = Size
    v3.LayoutOrder = a1.LayoutOrder
    v3.Position = UDim2.fromScale(0.5, 0.5)
    v3.AnchorPoint = Vector2.new(0.5, 0.5)
    local v4 = {}
    local createElement_2 = React.createElement
    local v5 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    local v6 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, -v2.Padding.XSmall),
            }
        ),
    }
    local createElement_4 = React.createElement
    local v7 = {}
    local name = if not FFlagAXMigrateBuilderIcons then
        Constants.Icons.Reset
    else
        Constants.Icons.Reset.name
    v7.name = name
    v7.variant = if not FFlagAXMigrateBuilderIcons then nil else Constants.Icons.Reset.variant
    v7.size = IconSize.Medium
    v7.style = {Transparency = 0, Color3 = v2.Color.Content.Muted.Color3}
    v6.Icon = createElement_4(Icon, v7)

    if not a1.text then
        v1 = nil
    else
        local createElement_5 = React.createElement
        v7 = {TextWrapped = true}
        local Size_2 = a1.textStyles and a1.textStyles.Size or UDim2.fromScale(1, 0)
        v7.Size = Size_2
        v7.Text = a1.text
        v7.AutomaticSize = Enum.AutomaticSize.Y
        local fontStyle = a1.textStyles and a1.textStyles.fontStyle
            or v2.Typography.CaptionMedium
        v7.fontStyle = fontStyle
        v7.padding = UDim.new(0, v2.Padding.Small)
        v1 = createElement_5(Text, v7)
    end

    v6.Text = v1
    v4[1] = createElement_2("Frame", v5, v6)

    return createElement("Frame", v3, v4)
end