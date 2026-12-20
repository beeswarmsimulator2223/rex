-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Navigation.PrimaryNavBar.IconTab
-- Decompile time: 3.89 ms

local Parent_3 = script.Parent.Parent
local Parent = Parent_3.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Object = (require(Parent_2.LuauPolyfill)).Object
local useStyle = require(Parent.Core.Style.useStyle)
local Label = require(Parent.Core.ImageSet.ImageSetComponent).Label
local GenericTextLabel = require(Parent.Core.Text.GenericTextLabel.GenericTextLabel)
local Placement = require(Parent_3.Enum.Placement)
local ControlState = require(Parent.Core.Control.Enum.ControlState)
local IconSize = require(Parent.App.ImageSet.Enum.IconSize)
local getIconSize = require(Parent.App.ImageSet.getIconSize)
local HorizontalContainer = require(script.Parent.HorizontalContainer)

require(script.Parent.Types)

local Constants = require(script.Parent.Constants)
local u66 = {selected = false, controlState = ControlState.Default}
u66.padding = {
    left = Constants.ICON_TAB_ITEM_PADDING_LEFT,
    right = Constants.ICON_TAB_ITEM_PADDING_RIGHT,
}

return function(a1)
    -- Line: 45
    -- upvalues: Object (val), u66 (val), ControlState (val), useStyle (val), getIconSize (val), IconSize (val)
    -- upvalues: Constants (val), HorizontalContainer (val), React (val), Label (val), Placement (val)
    -- upvalues: GenericTextLabel (val)
    -- types: a1: table
    local v1 = Object.assign(
        {},
        u66,
        a1
    )
    local item = v1.item
    local v2 = v1.controlState == ControlState.SelectedPressed
    local selected = v1.selected
    local v3 = useStyle()
    local Emphasis = if not selected then
        v3.Tokens.Color.Content.Default
    else
        v3.Tokens.Color.Content.Emphasis
    local v4 = getIconSize(IconSize.Medium, v3)
    local v5 = Constants.ICON_TAB_HEIGHT - Constants.ICON_TAB_PADDING * 2
    local v6 = true

    if item.icon ~= nil then
        v6 = item.iconComponent == nil
    end

    assert(v6, "icon or iconComponent cannot be assigned at same time")

    local ICON_TAB_ITEM_ICON_TITLE_SPACING = if item.icon ~= nil then
        Constants.ICON_TAB_ITEM_ICON_TITLE_SPACING
    else
        if item.iconComponent == nil then 0 else Constants.ICON_TAB_ITEM_ICON_TITLE_SPACING
    local v7 = {
        size = UDim2.new(0, 0, 0, Constants.ICON_TAB_HEIGHT),
        automaticSize = Enum.AutomaticSize.X,
        roundedBackgroundSize = UDim2.new(1, -(Constants.ICON_TAB_PADDING * 2), 0, v5),
        roundedBackgroundPosition = UDim2.fromOffset(Constants.ICON_TAB_PADDING, Constants.ICON_TAB_PADDING),
        roundedBackgroundColor = v3.Theme.Divider.Color,
        roundedBackgroundTransparency = Constants.ICON_TAB_SELECTED_TRANSPARENCY,
        spacing = ICON_TAB_ITEM_ICON_TITLE_SPACING,
        padding = v1.padding,
        showRoundedBackground = if item.showRoundedBackground == nil then selected else item.showRoundedBackground,
        showOverlay = if item.showOverlay == nil then v2 else item.showOverlay,
    }
    local v8 = {
        Icon = if item.icon ~= nil then
            React.createElement(
                Label,
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, v4, 0, v4),
                    Image = item.icon,
                    ScaleType = Enum.ScaleType.Fit,
                    ImageColor3 = Emphasis.Color3,
                    ImageTransparency = Emphasis.Transparency,
                }
            )
        else
            if item.iconComponent == nil then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        Size = UDim2.new(0, v4, 0, v4),
                    },
                    React.createElement(
                        item.iconComponent,
                        {
                            hovered = false,
                            placement = Placement.Bottom,
                            selected = selected,
                            pressed = v2,
                        }
                    )
                ),
    }
    local createElement_4 = React.createElement
    local v9 = {
        LayoutOrder = 2,
        fluidSizing = false,
        TextWrapped = true,
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 0, 1, 0),
        AutomaticSize = Enum.AutomaticSize.X,
        Text = item.title,
        TextXAlignment = Enum.TextXAlignment.Left,
    }
    local v10 = {Transparency = 0}
    local Color = if not selected then
        v3.Theme.TextDefault.Color
    else
        v3.Theme.TextEmphasis.Color
    v10.Color = Color
    v9.colorStyle = v10
    v9.fontStyle = v3.Tokens.Typography.HeadingSmall
    v9.TextTruncate = Enum.TextTruncate.AtEnd
    v8.Title = createElement_4(GenericTextLabel, v9)

    return HorizontalContainer(v7, v8)
end