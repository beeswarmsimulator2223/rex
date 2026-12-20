-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Control.Pill.Pillv2
-- Decompile time: 6.94 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Core = Parent_2.Core
local Cryo = require(Parent_3.Cryo)
local React = require(Parent_3.React)
local Foundation = require(Parent_3.Foundation)
local Images = require(Parent.ImageSet.Images)
local IconSize = require(Parent.ImageSet.Enum.IconSize)
local getIconSize = require(Parent.ImageSet.getIconSize)
local useSelectionCursor = require(Parent.SelectionImage.useSelectionCursor)
local CursorKind = require(Parent.SelectionImage.CursorKind)
local useStyle = require(Core.Style.useStyle)
local ControlState = require(Core.Control.Enum.ControlState)
local Interactable = require(Core.Control.Interactable)
local useControlState = require(Core.Control.useControlState)
local getContentStyle = require(Core.Button.getContentStyle)
local GenericTextLabel = require(Core.Text.GenericTextLabel.GenericTextLabel)
local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local GetTextSize = require(Parent_2.Core.Text.GetTextSize)
local GetFontFromFontStyle = require(Parent_2.Core.Text.GetFontFromFontStyle)
local u81 = {
    hasBorder = false,
    isDisabled = false,
    isLoading = false,
    isSelected = false,
    layoutOrder = 1,
    text = "",
}
local u82 = {
    [ControlState.Default] = "SystemPrimaryContent",
    [ControlState.Hover] = "SystemPrimaryContent",
}
local u87 = {[ControlState.Default] = "TextDefault", [ControlState.Hover] = "TextEmphasis"}
local u92 = {
    [ControlState.Default] = "SystemPrimaryContent",
    [ControlState.Hover] = "SystemPrimaryContent",
}
local u97 = {
    [ControlState.Default] = "BackgroundUIDefault",
    [ControlState.Hover] = "BackgroundUIDefault",
}
local u102 = {
    [ControlState.Default] = "SystemPrimaryDefault",
    [ControlState.Hover] = "SystemPrimaryOnHover",
}
local u107 = {[ControlState.Default] = "BackgroundOnHover", [ControlState.Hover] = "BackgroundOnHover"}

local function Pillv2(a1)
    -- Line: 114
    -- upvalues: Cryo (val), u81 (val), useControlState (val), React (val), useStyle (val), useSelectionCursor (val)
    -- upvalues: CursorKind (val), u92 (val), u87 (val), u102 (val), u97 (val), getContentStyle (val), u82 (val)
    -- upvalues: u107 (val), getIconSize (val), IconSize (val), GetTextSize (val), GetFontFromFontStyle (val)
    -- upvalues: Skeleton (val), Radius (val), ControlState (val), Interactable (val), GenericTextLabel (val)
    -- upvalues: ImageSetComponent (val), Images (val)
    -- types: a1: table
    local v1
    local u6 = Cryo.Dictionary.join(u81, a1)
    local text = u6.text
    local v2, u10 = useControlState()
    local useCallback = React.useCallback
    local v3 = {u6.onStateChanged}
    local v4 = useCallback(
        function(a1, a2) -- Line: 119; upvalues: u6 (val), u10 (val)
            if u6.onStateChanged then
                u6.onStateChanged(a1, a2)
            end

            u10(a1, a2)
        end,
        v3
    )
    local v5 = useStyle()
    local Font = v5.Font
    local v6 = useSelectionCursor(CursorKind.SmallPill)
    local v7 = if not u6.isSelected then u87 else u92
    local v8 = if not u6.isSelected then u97 else u102
    local v9 = getContentStyle(u82, v2, v5)
    local v10 = getContentStyle(v7, v2, v5)
    local v11 = getContentStyle(v8, v2, v5)
    local v12 = getContentStyle(u107, v2, v5)
    local v13 = getIconSize(IconSize.Small)
    local v14 = Font.CaptionHeader.RelativeSize * Font.BaseSize
    local X = GetTextSize(text, v14, GetFontFromFontStyle(Font.CaptionHeader), Vector2.new(10000, 10000)).X
    local v15 = X + 24
    local v16 = 216

    if u6.isSelected then
        v1 = 4 + v13
        v15 = v15 + v1
        v16 = v16 - v1
    end

    if u6.isLoading then
        return React.createElement(
            Skeleton,
            {
                LayoutOrder = u6.layoutOrder,
                Size = UDim2.fromOffset(v15, 28),
                radius = Radius.Circle,
            }
        )
    end

    v1 = not u6.isSelected and v2 == ControlState.Hover
    local createElement_2 = React.createElement
    local v17 = {
        Size = UDim2.new(0, v15, 0, 28),
        BackgroundColor3 = v11.Color,
        BackgroundTransparency = v11.Transparency,
        ImageColor3 = v11.Color,
        ImageTransparency = v11.Transparency,
        AutoButtonColor = false,
        BorderSizePixel = 0,
        LayoutOrder = u6.layoutOrder,
        ScaleType = Enum.ScaleType.Slice,
        isDisabled = u6.isDisabled,
        SelectionImageObject = v6,
    }
    local Activated = React.Event.Activated
    v17[Activated] = if u6.isLoading then nil else u6.onActivated
    v17.onStateChanged = v4
    v17.ref = u6.controlRef
    v17.NextSelectionLeft = u6.NextSelectionLeft
    v17.NextSelectionRight = u6.NextSelectionRight
    v17.NextSelectionUp = u6.NextSelectionUp
    v17.NextSelectionDown = u6.NextSelectionDown
    local v18 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(1, 0)}
        ),
        UISizeConstraint = React.createElement(
            "UISizeConstraint",
            {MinSize = Vector2.new(28, 28), MaxSize = Vector2.new(240, 28)}
        ),
    }
    local createElement_5 = React.createElement
    local v19 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = v12.Color,
        BackgroundTransparency = if not v1 then 1 else v12.Transparency,
    }
    local v20 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(1, 0)}
        ),
        UIStroke = if not u6.hasBorder then
            nil
        else
            React.createElement(
                "UIStroke",
                {
                    Thickness = 1,
                    Color = v5.Theme.Divider.Color,
                    Transparency = v5.Theme.Divider.Transparency,
                }
            ),
    }
    local createElement_8 = React.createElement
    local v21 = {
        ClipsDescendants = true,
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(0, X + 4 + v13, 1, 0),
    }
    local v22 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                Padding = UDim.new(0, 4),
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
            }
        ),
    }
    local v23 = false

    if 0 < (string.len(text)) then
        v23 = React.createElement(
            "Frame",
            {LayoutOrder = 1, BackgroundTransparency = 1, Size = UDim2.fromOffset(X, v14)},
            {
                PillText = React.createElement(
                    GenericTextLabel,
                    {
                        BackgroundTransparency = 1,
                        Text = text,
                        fontStyle = Font.CaptionHeader,
                        colorStyle = v10,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        Size = UDim2.fromOffset(v16, v14),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Center,
                    }
                ),
                React.createElement(
                    "UISizeConstraint",
                    {MaxSize = Vector2.new(v16, 28)}
                ),
            }
        )
    end

    v22.TextArea = v23
    local isSelected = u6.isSelected
        and React.createElement(
            ImageSetComponent.Label,
            {
                LayoutOrder = 2,
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromOffset(v13, v13),
                Image = Images["icons/navigation/close_small"],
                ImageColor3 = v9.Color,
                ImageTransparency = v9.Transparency,
            }
        )
    v22.CloseIcon = isSelected
    v22.UISizeConstraint = React.createElement(
        "UISizeConstraint",
        {MaxSize = Vector2.new(216, 28)}
    )
    v20.Content = createElement_8("Frame", v21, v22)
    v18.BackgroundLayer2 = createElement_5("Frame", v19, v20)

    return createElement_2(Interactable, v17, v18)
end

return React.forwardRef(function(a1, a2) -- Line: 258; upvalues: React (val), Pillv2 (val), Cryo (val)
    return React.createElement(
        Pillv2,
        Cryo.Dictionary.join(
            a1,
            {controlRef = a2}
        )
    )
end)