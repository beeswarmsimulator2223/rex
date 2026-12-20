-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Cell.GenericCell
-- Decompile time: 4.80 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local Cryo = require(Parent_3.Cryo)
local t = require(Parent_3.t)
local GenericTextLabel = require(Parent.Text.GenericTextLabel.GenericTextLabel)
local Interactable = require(Parent.Control.Interactable)
local validateColorInfo = require(Parent_2.Core.Style.Validator.validateColorInfo)
local validateFontInfo = require(Parent_2.Core.Style.Validator.validateFontInfo)
local u39 = Roact.PureComponent:extend("GenericCell")
u39.validateProps = t.strictInterface({
    onActivated = t.optional(t.callback),
    isSelected = t.optional(t.boolean),
    isDisabled = t.optional(t.boolean),
    onStateChanged = t.callback,
    titleText = t.optional(t.string),
    subtitleText = t.optional(t.string),
    renderRightContent = t.optional(t.callback),
    rightContentWidth = t.optional(t.number),
    renderLeftContent = t.optional(t.callback),
    leftContentWidth = t.optional(t.number),
    colorStyle = validateColorInfo,
    textStyle = t.optional(validateColorInfo),
    fontStyle = t.optional(validateFontInfo),
    subtitleTextStyle = t.optional(validateColorInfo),
    subtitleFontStyle = t.optional(validateFontInfo),
    dividerStyle = t.table,
    controlRef = t.optional(t.table),
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    SelectionImageObject = t.optional(t.table),
})
u39.defaultProps = {rightContentWidth = 0, leftContentWidth = 0, isDisabled = false}

function u39.render(a1) -- Line: 84; upvalues: Roact (val), Interactable (val), GenericTextLabel (val)
    assert((a1.validateProps(a1.props)))

    local createElement = Roact.createElement
    local v1 = {BorderSizePixel = 0, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
    local v2 = {}
    local createElement_2 = Roact.createElement
    local v3 = {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = a1.props.colorStyle.Color,
        BackgroundTransparency = a1.props.colorStyle.Transparency,
        BorderSizePixel = 0,
        AutoButtonColor = false,
    }
    local Activated = Roact.Event.Activated
    v3[Activated] = not a1.props.isDisabled and a1.props.onActivated
    v3[Roact.Ref] = a1.props.controlRef
    v3.NextSelectionUp = a1.props.NextSelectionUp
    v3.NextSelectionDown = a1.props.NextSelectionDown
    v3.NextSelectionLeft = a1.props.NextSelectionLeft
    v3.NextSelectionRight = a1.props.NextSelectionRight
    v3.SelectionImageObject = a1.props.SelectionImageObject
    v3.isDisabled = a1.props.isDisabled
    v3.onStateChanged = a1.props.onStateChanged
    local v4 = {}
    local createElement_3 = Roact.createElement
    local v5 = {BackgroundTransparency = 1, LayoutOrder = 1, Size = UDim2.new(1, 0, 1, 0)}
    local v6 = {
        UIPadding = Roact.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, 24),
                PaddingRight = UDim.new(0, 24),
                PaddingTop = UDim.new(0, 12),
                PaddingBottom = UDim.new(0, 12),
            }
        ),
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
    }
    local createElement_6 = Roact.createElement
    local v7 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.new(1, -a1.props.rightContentWidth - a1.props.leftContentWidth, 1, 0),
    }
    local v8 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
    }
    local titleText = a1.props.titleText
        and Roact.createElement(
            GenericTextLabel,
            {
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 1, 0),
                colorStyle = a1.props.textStyle,
                fontStyle = a1.props.fontStyle,
                Text = a1.props.titleText,
                TextXAlignment = Enum.TextXAlignment.Left,
            }
        )
    v8.TitleText = titleText
    local subtitleText = a1.props.subtitleText
        and Roact.createElement(
            GenericTextLabel,
            {
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 1, 0),
                colorStyle = a1.props.subtitleTextStyle,
                fontStyle = a1.props.subtitleFontStyle,
                Text = a1.props.subtitleText,
                TextXAlignment = Enum.TextXAlignment.Left,
            }
        )
    v8.SubTitleText = subtitleText
    v6.Frame = createElement_6("Frame", v7, v8)
    local renderRightContent = a1.props.renderRightContent and a1.props.renderRightContent()
    v6.RightContent = renderRightContent
    local renderLeftContent = a1.props.renderLeftContent and a1.props.renderLeftContent()
    v6.LeftContent = renderLeftContent
    v4.Contents = createElement_3("Frame", v5, v6)
    v4.Divider = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(1, -24, 0, 1),
            Position = UDim2.new(0, 24, 1, -1),
            BackgroundColor3 = a1.props.dividerStyle.Color,
            BackgroundTransparency = a1.props.dividerStyle.Transparency,
        }
    )
    v2.Interactable = createElement_2(Interactable, v3, v4)

    return createElement("Frame", v1, v2)
end

return Roact.forwardRef(function(a1, a2) -- Line: 165; upvalues: Roact (val), u39 (val), Cryo (val)
    return Roact.createElement(
        u39,
        Cryo.Dictionary.join(
            a1,
            {controlRef = a2}
        )
    )
end)