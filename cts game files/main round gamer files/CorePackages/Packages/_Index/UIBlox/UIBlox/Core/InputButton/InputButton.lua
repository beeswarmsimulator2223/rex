-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.InputButton.InputButton
-- Decompile time: 8.18 ms

local Parent = script.Parent.Parent.Parent.Parent
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local Cryo = require(Parent.Cryo)
local RoactGamepad = require(Parent.RoactGamepad)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local withStyle = require(Parent.UIBlox.Core.Style.withStyle)
local ImageSetComponent = require(Parent.UIBlox.Core.ImageSet.ImageSetComponent)
local Controllable = require(Parent.UIBlox.Core.Control.Controllable)
local ControlState = require(Parent.UIBlox.Core.Control.Enum.ControlState)
local FitTextLabel = require(Parent.FitFrame).FitTextLabel
local FitFrameHorizontal = require(Parent.FitFrame).FitFrameHorizontal
local u59 = Roact.PureComponent:extend("InputButton")
u59.validateProps = t.strictInterface({
    text = t.string,
    size = t.optional(t.UDim2),
    image = t.table,
    imageColor = t.Color3,
    fillImage = t.optional(t.table),
    fillImageSize = t.optional(t.UDim2),
    fillImageColor = t.optional(t.Color3),
    selectedColor = t.Color3,
    textColor = t.Color3,
    transparency = t.number,
    onActivated = t.callback,
    isDisabled = t.optional(t.boolean),
    layoutOrder = t.optional(t.number),
    frameRef = t.optional(t.table),
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    SelectionImageObject = t.optional(t.table),
    isRoactGamepadEnabled = t.optional(t.boolean),
})
u59.defaultProps = {layoutOrder = 0, isDisabled = false, isRoactGamepadEnabled = true}

function u59.init(a1) -- Line: 55; upvalues: ControlState (val), Roact (val)
    local v1 = {
        outerTransparency = 1,
        innerTransparency = 1,
        outerImage = a1.props.image,
        outerImageColor = a1.props.imageColor,
        innerImage = a1.props.image,
        innerImageColor = a1.props.fillImageColor,
    }
    a1.state = v1

    function a1.changeSprite(a1_2) -- Line: 65; upvalues: ControlState (upval), a1 (val)
        if a1_2 ~= ControlState.Hover then
            if a1_2 == ControlState.Default then
                a1:setState({outerImageColor = a1.props.imageColor})
            end

            return
        end

        if a1.props.isDisabled then
            return
        end

        a1:setState({outerImageColor = a1.props.selectedColor})
    end

    if not a1.props.size then
        local v2
        v1, v2 = Roact.createBinding(UDim2.new(1, 0, 0, 26))
        a1.sizeBinding = v1
        a1.updateSizeBinding = v2

        function a1.textAbsoluteSizeChanged(a1_2) -- Line: 83; upvalues: a1 (val)
            local Y = 26

            if Y < a1_2.AbsoluteSize.Y then
                Y = a1_2.AbsoluteSize.Y
            end

            a1.updateSizeBinding(UDim2.new(1, 0, 0, Y))
        end
    end
end

function u59.render(a1)
    -- Line: 93
    -- upvalues: withStyle (val), normalizeFontFace (val), Cryo (val), Roact (val), FitFrameHorizontal (val)
    -- upvalues: FitTextLabel (val), RoactGamepad (val), Controllable (val), ImageSetComponent (val)
    return withStyle(function(a1_2)
        -- Line: 94
        -- upvalues: a1 (val), normalizeFontFace (upval), Cryo (upval), Roact (upval), FitFrameHorizontal (upval)
        -- upvalues: FitTextLabel (upval), RoactGamepad (upval), Controllable (upval), ImageSetComponent (upval)
        local v1, v2
        local Font = a1_2.Font
        local v3 = Font.Body.RelativeSize * Font.BaseSize
        local Font_2 = Font.Body.Font
        local v4 = {
            LayoutOrder = 2,
            BackgroundTransparency = 1,
            TextWrapped = true,
            Text = a1.props.text,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextSize = v3,
            FontFace = normalizeFontFace(Font_2),
            TextColor3 = a1.props.textColor,
            TextTransparency = a1.props.transparency,
        }
        local v5 = "Frame"
        local v6 = false

        if not a1.props.size then
            v6 = true
            v5 = FitFrameHorizontal
            v2 = FitTextLabel
            local join_2 = Cryo.Dictionary.join
            v1 = {
                Font = normalizeFontFace(Font_2),
                FontFace = Cryo.None,
                width = FitTextLabel.Width.FitToText,
                onActivated = a1.props.onActivated,
            }
            v1[Roact.Change.AbsoluteSize] = a1.textAbsoluteSizeChanged
            v4 = join_2(v4, v1)
        else
            v2 = "TextButton"
            local join = Cryo.Dictionary.join
            v1 = {Size = UDim2.new(1, -34, 0, 26), AutomaticSize = Enum.AutomaticSize.Y}
            local Activated = Roact.Event.Activated
            v1[Activated] = not a1.props.isDisabled and a1.props.onActivated or nil
            v4 = join(v4, v1)
        end

        local fillImage = a1.props.fillImage
        local createElement = Roact.createElement
        v1 = if not a1.props.isRoactGamepadEnabled then v5 else RoactGamepad.Focusable[v5]
        local v7 = {Size = if v6 then nil else a1.props.size or a1.sizeBinding or nil}
        v7.height = v6 and UDim.new(0, 26) or nil
        v7.AutomaticSize = Enum.AutomaticSize.Y
        v7.BackgroundTransparency = 1
        v7.LayoutOrder = a1.props.layoutOrder
        v7[Roact.Ref] = a1.props.frameRef
        v7.SelectionImageObject = a1.props.SelectionImageObject
        v7.FillDirection = v6 and Enum.FillDirection.Horizontal or nil
        v7.VerticalAlignment = v6 and Enum.VerticalAlignment.Center or nil
        v7.contentPadding = v6 and UDim.new(0, 8) or nil
        v7.NextSelectionLeft = a1.props.NextSelectionLeft
        v7.NextSelectionRight = a1.props.NextSelectionRight
        v7.NextSelectionUp = a1.props.NextSelectionUp
        v7.NextSelectionDown = a1.props.NextSelectionDown
        v7.inputBindings = if not a1.props.isRoactGamepadEnabled then
            nil
        else
            {
                Activated = RoactGamepad.Input.onBegin(Enum.KeyCode.ButtonA, a1.props.onActivated),
            }
        local v8 = {}
        local v9 = not v6
            and Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 8),
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            )
            or nil
        v8.HorizontalLayout = v9
        v9 = not v6 and Roact.createElement(
            "UIPadding",
            {PaddingLeft = UDim.new(0, 8)}
        )
            or nil
        v8.Padding = v9
        local createElement_4 = Roact.createElement
        local v10 = {}
        local v11 = {component = ImageSetComponent.Button}
        local v12 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 26, 0, 26),
            Image = a1.props.image,
            ImageTransparency = a1.props.transparency,
            ScaleType = a1.props.buttonSliceType,
            SliceCenter = a1.props.buttonSliceCenter,
            ImageColor3 = a1.state.outerImageColor,
        }
        v12[Roact.Event.Activated] = a1.props.onActivated
        v12.LayoutOrder = 1
        v11.props = v12
        v11.children = {
            InputFillImage = fillImage
                and Roact.createElement(
                    ImageSetComponent.Label,
                    {
                        BackgroundTransparency = 1,
                        Size = a1.props.fillImageSize,
                        Image = fillImage,
                        ImageTransparency = a1.props.transparency,
                        ImageColor3 = a1.props.fillImageColor,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                    }
                ),
        }
        v10.controlComponent = v11
        v10.isDisabled = a1.props.isDisabled

        function v10.onStateChanged(a1_2, a2) -- Line: 201; upvalues: a1 (upval)
            a1.changeSprite(a2)
        end

        v8.InputButtonImage = createElement_4(Controllable, v10)
        v9 = false

        if a1.props.text ~= "" then
            v9 = Roact.createElement(
                Controllable,
                {
                    controlComponent = {component = v2, props = v4},
                    isDisabled = a1.props.isDisabled,
                    onStateChanged = function(a1_2, a2) -- Line: 212; upvalues: a1 (upval)
                        a1.changeSprite(a2)
                    end,
                }
            )
        end

        v8.InputButtonText = v9

        return createElement(v1, v7, v8)
    end)
end

return Roact.forwardRef(function(a1, a2) -- Line: 221; upvalues: Roact (val), u59 (val), Cryo (val)
    return Roact.createElement(
        u59,
        Cryo.Dictionary.join(
            a1,
            {frameRef = a2}
        )
    )
end)