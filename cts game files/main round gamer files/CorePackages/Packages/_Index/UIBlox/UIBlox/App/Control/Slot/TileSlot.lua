-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Control.Slot.TileSlot
-- Decompile time: 9.29 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Core = Parent_2.Core
local React = require(Parent_3.React)
local Foundation = require(Parent_3.Foundation)
local ControlState = require(Core.Control.Enum.ControlState)
local getContentStyle = require(Core.Button.getContentStyle)
local Interactable = require(Core.Control.Interactable)
local useStyle = require(Core.Style.useStyle)
local ImageSetComponent = require(Core.ImageSet.ImageSetComponent)
local Skeleton = Foundation.Skeleton
local GenericTextLabel = require(Core.Text.GenericTextLabel.GenericTextLabel)
local Images = require(Parent.ImageSet.Images)
local IconSize = require(Parent.ImageSet.Enum.IconSize)
local getIconSize = require(Parent.ImageSet.getIconSize)
local u53 = Images["component_assets/circle_9"]
local u54 = Images["component_assets/circle_9_stroke_1"]
local u55 = {[ControlState.Default] = "SecondaryDefault", [ControlState.Hover] = "SecondaryOnHover"}
local u60 = {[ControlState.Default] = "SecondaryDefault", [ControlState.Hover] = "SecondaryDefault"}
local u65 = {[ControlState.Default] = "TextDefault", [ControlState.Hover] = "TextEmphasis"}
local u70 = {[ControlState.Default] = "TextEmphasis", [ControlState.Hover] = "TextEmphasis"}
local u75 = {[ControlState.Default] = "BackgroundMuted"}
local u78 = {[ControlState.Default] = "PlaceHolder"}
local u81 = {[ControlState.Default] = "PlaceHolder"}
local u84 = {[ControlState.Default] = "TextEmphasis"}

return function(a1)
    -- Line: 97
    -- upvalues: React (val), ControlState (val), useStyle (val), getContentStyle (val), u60 (val), u55 (val), u70 (val)
    -- upvalues: u65 (val), u84 (val), u78 (val), u75 (val), u81 (val), Interactable (val), ImageSetComponent (val)
    -- upvalues: u53 (val), u54 (val), getIconSize (val), IconSize (val), GenericTextLabel (val), Skeleton (val)
    -- types: a1: table
    local v1, u6 = React.useState(ControlState.Initialize)
    local v2, u11 = React.useState(false)
    local useCallback = React.useCallback
    local v3 = {a1.onActivated, a1.index}
    local v4 = useCallback(
        function() -- Line: 101; upvalues: a1 (val)
            a1.onActivated(a1.index)
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v5 = {a1.onStateChanged}
    local v6 = useCallback_2(
        function(a1_2, a2) -- Line: 105; upvalues: u6 (val), ControlState (upval), u11 (val), a1 (val)
            u6(a2)

            if a2 ~= ControlState.Hover then
                u11(false)
            else
                u11(true)
            end

            if a1.onStateChanged then
                a1.onStateChanged(a1_2, a2)
            end
        end,
        v5
    )
    v3 = useStyle()
    local isDisabled = a1.isDisabled
    local isLoading = a1.isLoading
    local Disabled = isDisabled and ControlState.Disabled or v1
    local isSelected = a1.isSelected
    local v7 = v2 or isSelected
    local v8 = isSelected and getContentStyle(u60, Disabled, v3)
        or getContentStyle(u55, Disabled, v3)
    local v9 = isSelected and getContentStyle(u70, Disabled, v3)
        or getContentStyle(u65, Disabled, v3)
    local v10 = getContentStyle(u84, Disabled, v3)
    local v11 = isSelected and getContentStyle(u78, Disabled, v3)
        or getContentStyle(u75, Disabled, v3)
    local v12 = getContentStyle(u81, Disabled, v3)
    local SubHeader1 = v3.Font.SubHeader1
    local thumbnail = a1.thumbnail
    local v13 = a1.thumbnail ~= nil
    local v14 = a1.displayText ~= nil
    local v15 = isDisabled or isLoading

    if v15 then
        v7 = false
    end

    local createElement = React.createElement
    local v16 = {Size = UDim2.fromOffset(48, 48)}
    local position = a1.position or UDim2.fromScale(0, 0)
    v16.Position = position
    v16.BackgroundTransparency = 1
    v16.onStateChanged = v6
    local v17 = not v15 and v4 or nil
    v16[React.Event.Activated] = v17
    local v18 = {}
    local createElement_2 = React.createElement
    local v19 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    local v20 = {}
    local createElement_3 = React.createElement
    local Label = ImageSetComponent.Label
    local v21 = {
        BackgroundTransparency = 1,
        ZIndex = 1,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0, 0),
        Image = u53,
    }
    local Color = v14 and v11.Color or v12.Color
    v21.ImageColor3 = Color
    local Transparency = v14 and v11.Transparency or v12.Transparency
    v21.ImageTransparency = Transparency
    v21.ScaleType = Enum.ScaleType.Slice
    v21.SliceCenter = Rect.new(4, 4, 5, 5)
    v20.Background = createElement_3(Label, v21)
    v20.Border = if not v7 then
        nil
    else
        React.createElement(
            ImageSetComponent.Label,
            {
                BackgroundTransparency = 1,
                ZIndex = 2,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0, 0),
                Image = u54,
                ImageColor3 = v8.Color,
                ImageTransparency = v8.Transparency,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(4, 4, 5, 5),
            }
        )
    local createElement_5 = React.createElement
    v21 = {
        BackgroundTransparency = 1,
        ZIndex = 3,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0, 0),
    }
    local v22 = {
        Thumbnail = if isLoading or not v13 then
            nil
        else
            React.createElement(
                ImageSetComponent.Label,
                {
                    BackgroundTransparency = 1,
                    ZIndex = 3,
                    Size = UDim2.fromOffset(getIconSize(IconSize.Medium), getIconSize(IconSize.Medium)),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Image = thumbnail,
                    ImageColor3 = v10.Color,
                    ImageTransparency = v10.Transparency,
                }
            ),
    }
    v22.Text = if isLoading or not v14 then
        nil
    else
        React.createElement(
            GenericTextLabel,
            {
                BackgroundTransparency = 1,
                ZIndex = 3,
                Size = UDim2.new(1, -24, 1, -24),
                Text = a1.displayText,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                fontStyle = SubHeader1,
                colorStyle = v9,
            }
        )
    v22.LoadingShimmer = if not isLoading then
        nil
    else
        React.createElement(
            Skeleton,
            {Size = UDim2.fromScale(1, 1)}
        )
    v20.ButtonContentLayer = createElement_5("Frame", v21, v22)
    v18.Button = createElement_2("Frame", v19, v20)

    return createElement(Interactable, v16, v18)
end