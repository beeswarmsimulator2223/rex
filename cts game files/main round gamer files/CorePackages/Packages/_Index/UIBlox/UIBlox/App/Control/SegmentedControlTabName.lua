-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Control.SegmentedControlTabName
-- Decompile time: 6.91 ms

local Parent = script.Parent.Parent.Parent
local Core = Parent.Core
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local Cryo = require(Parent_2.Cryo)
local Foundation = require(Parent_2.Foundation)
local Interactable = require(Core.Control.Interactable)
local ControlState = require(Core.Control.Enum.ControlState)
local getContentStyle = require(Core.Button.getContentStyle)
local withStyle = require(Parent.Core.Style.withStyle)
local ImageSetComponent = require(Core.ImageSet.ImageSetComponent)
local Skeleton = Foundation.Skeleton
local IconSize = require(Parent.App.ImageSet.Enum.IconSize)
local getIconSize = require(Parent.App.ImageSet.getIconSize)
local GenericTextLabel = require(Core.Text.GenericTextLabel.GenericTextLabel)
local validateFontInfo = require(Parent.Core.Style.Validator.validateFontInfo)
local validateImage = require(Core.ImageSet.Validator.validateImage)
local v1 = Roact.PureComponent:extend("SegmentedControlTabName")

function v1.init(a1) -- Line: 32; upvalues: ControlState (val)
    a1.state = {controlState = ControlState.Initialize}

    function a1.onStateChanged(a1_2, a2) -- Line: 37; upvalues: a1 (val)
        a1:setState({controlState = a2})

        if a1.props.onStateChanged then
            a1.props.onStateChanged(a1_2, a2)
        end
    end
end

local interface = t.interface
local v2 = {}
v2[ControlState.Default] = t.string
local v3 = interface(v2)
v1.validateProps = t.interface({
    icon = t.optional(validateImage),
    text = t.optional(t.string),
    fontStyle = t.optional(validateFontInfo),
    textStateColorMap = t.optional(v3),
    iconStateColorMap = t.optional(v3),
    isDisabled = t.optional(t.boolean),
    isLoading = t.optional(t.boolean),
    onActivated = t.callback,
    onStateChanged = t.optional(t.callback),
    userInteractionEnabled = t.optional(t.boolean),
    isSelectedStyle = t.optional(t.boolean),
})
v1.defaultProps = {
    isDisabled = false,
    isLoading = false,
    isSelectedStyle = false,
    SliceCenter = Rect.new(8, 8, 9, 9),
    textStateColorMap = {[ControlState.Default] = "TextDefault", [ControlState.Hover] = "TextEmphasis"},
    buttonStateColorMap = {[ControlState.Default] = "SecondaryContent"},
}

function v1.render(a1)
    -- Line: 101
    -- upvalues: withStyle (val), ControlState (val), getContentStyle (val), Roact (val), Skeleton (val)
    -- upvalues: ImageSetComponent (val), getIconSize (val), IconSize (val), GenericTextLabel (val), Interactable (val)
    -- upvalues: Cryo (val)
    return withStyle(function(a1_2)
        -- Line: 102
        -- upvalues: a1 (val), ControlState (upval), getContentStyle (upval), Roact (upval), Skeleton (upval)
        -- upvalues: ImageSetComponent (upval), getIconSize (upval), IconSize (upval), GenericTextLabel (upval)
        -- upvalues: Interactable (upval), Cryo (upval)
        local v1, v2
        local controlState = a1.state.controlState
        local text = a1.props.text
        local icon = a1.props.icon
        local isLoading = a1.props.isLoading
        local isDisabled = a1.props.isDisabled
        local buttonStateColorMap = a1.props.buttonStateColorMap
        local contentStateColorMap = a1.props.contentStateColorMap
        local v3 = a1.props.textStateColorMap or contentStateColorMap
        local v4 = a1.props.iconStateColorMap or contentStateColorMap

        if isLoading then
            isDisabled = true
        end

        local Disabled = controlState

        if a1.props.isDisabled then
            Disabled = ControlState.Disabled
        elseif a1.props.isSelectedStyle then
            Disabled = ControlState.Hover
        end

        local v5 = getContentStyle(buttonStateColorMap, controlState, a1_2)
        local v6 = text and getContentStyle(v3, Disabled, a1_2)
        local v7 = icon and getContentStyle(v4, controlState, a1_2)
        local fontStyle = a1.props.fontStyle or a1_2.Font.Header2

        if not isLoading then
            local v8 = a1.props[Roact.Children]

            if not v8 then
                v8 = {
                    UIListLayout = Roact.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, 5),
                        }
                    ),
                }
                v2 = icon
                    and Roact.createElement(
                        ImageSetComponent.Label,
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            Size = UDim2.new(0, getIconSize(IconSize.Medium), 0, getIconSize(IconSize.Medium)),
                            Image = icon,
                            ImageColor3 = v7.Color,
                            ImageTransparency = v7.Transparency,
                        }
                    )
                    or nil
                v8.Icon = v2
                v2 = text
                    and Roact.createElement(
                        GenericTextLabel,
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 2,
                            AutomaticSize = Enum.AutomaticSize.X,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            Text = text,
                            fontStyle = fontStyle,
                            colorStyle = v6,
                        }
                    )
                    or nil
                v8.Text = v2
            end

            v1 = v8
        else
            v1 = {
                isLoadingShimmer = Roact.createElement(
                    Skeleton,
                    {Size = UDim2.fromScale(1, 1)}
                ),
            }
        end

        local createElement_5 = Roact.createElement
        v2 = Interactable
        local join = Cryo.Dictionary.join
        local props = a1.props
        local v9 = {
            icon = Cryo.None,
            text = Cryo.None,
            buttonStateColorMap = Cryo.None,
            contentStateColorMap = Cryo.None,
            textStateColorMap = Cryo.None,
            iconStateColorMap = Cryo.None,
            onActivated = Cryo.None,
            isLoading = Cryo.None,
            isSelectedStyle = Cryo.None,
        }
        v9[Roact.Children] = Cryo.None
        v9.isDisabled = isDisabled
        v9.onStateChanged = a1.onStateChanged
        v9.userInteractionEnabled = a1.props.userInteractionEnabled
        v9.Image = Cryo.None
        v9.ScaleType = Enum.ScaleType.Slice
        v9.ImageColor3 = v5.Color
        v9.ImageTransparency = v5.Transparency
        v9.BackgroundTransparency = 1
        v9.AutoButtonColor = false
        v9[Roact.Event.Activated] = a1.props.onActivated

        return createElement_5(
            v2,
            join(props, v9),
            {
                ButtonContent = Roact.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                    v1
                ),
            }
        )
    end)
end

return v1