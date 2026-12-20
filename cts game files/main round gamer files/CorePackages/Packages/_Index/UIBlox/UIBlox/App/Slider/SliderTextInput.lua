-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Slider.SliderTextInput
-- Decompile time: 7.72 ms

local UserInputService = game:GetService("UserInputService")
local Parent = script.Parent.Parent.Parent.Parent
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local EventConnection = (require(Parent.ReactUtils)).EventConnection
local ImageSetComponent = require(Parent.UIBlox.Core.ImageSet.ImageSetComponent)
local Images = require(Parent.UIBlox.App.ImageSet.Images)
local withStyle = require(Parent.UIBlox.Core.Style.withStyle)
local divideTransparency = require(Parent.UIBlox.Utility.divideTransparency)
local v1 = Roact.PureComponent:extend("SliderTextInput")
v1.validateProps = t.strictInterface({
    position = t.optional(t.union(t.UDim2, t.table)),
    anchorPoint = t.optional(t.Vector2),
    value = t.number,
    min = t.number,
    max = t.number,
    disabled = t.optional(t.boolean),
    stepInterval = t.numberPositive,
    onValueChanged = t.callback,
    layoutOrder = t.optional(t.integer),
})
v1.defaultProps = {disabled = false}

function v1.init(a1) -- Line: 39; upvalues: Roact (val)
    a1.textBoxRef = Roact.createRef()
end

function v1.render(a1)
    -- Line: 43
    -- upvalues: withStyle (val), divideTransparency (val), Roact (val), ImageSetComponent (val), Images (val)
    -- upvalues: normalizeFontFace (val), EventConnection (val), UserInputService (val)
    return withStyle(function(a1_2)
        -- Line: 44
        -- upvalues: a1 (val), divideTransparency (upval), Roact (upval), ImageSetComponent (upval), Images (upval)
        -- upvalues: normalizeFontFace (upval), EventConnection (upval), UserInputService (upval)
        local v1 = if not a1.props.disabled then 1 else 2
        local v2 = divideTransparency(a1_2.Theme.TextDefault.Transparency, v1)
        local v3 = divideTransparency(a1_2.Theme.Divider.Transparency, v1)
        local v4 = divideTransparency(a1_2.Theme.BackgroundUIContrast.Transparency, v1)
        local createElement = Roact.createElement
        local Label = ImageSetComponent.Label
        local v5 = {
            BackgroundTransparency = 1,
            Image = Images["component_assets/circle_16"],
            ImageColor3 = a1_2.Theme.BackgroundUIContrast.Color,
            ImageTransparency = v4,
            Position = a1.props.position,
            AnchorPoint = a1.props.anchorPoint,
            ScaleType = Enum.ScaleType.Slice,
            Size = UDim2.fromOffset(56, 36),
            SliceCenter = Rect.new(8, 8, 8, 8),
            LayoutOrder = a1.props.layoutOrder,
        }
        local v6 = {
            Border = Roact.createElement(
                ImageSetComponent.Label,
                {
                    BackgroundTransparency = 1,
                    Image = Images["component_assets/circle_17_stroke_1"],
                    ImageColor3 = a1_2.Theme.Divider.Color,
                    ImageTransparency = v3,
                    ScaleType = Enum.ScaleType.Slice,
                    Size = UDim2.fromScale(1, 1),
                    SliceCenter = Rect.new(8, 8, 8, 8),
                }
            ),
        }
        local createElement_3 = Roact.createElement
        local v7 = {}
        v7[Roact.Ref] = a1.textBoxRef
        v7.BackgroundTransparency = 1
        v7.ClearTextOnFocus = false
        v7.FontFace = normalizeFontFace(a1_2.Font.Body.Font)
        v7.TextSize = a1_2.Font.Body.RelativeSize * a1_2.Font.BaseSize
        v7.TextColor3 = a1_2.Theme.TextDefault.Color
        v7.TextTransparency = v2
        v7.Size = UDim2.fromScale(1, 1)
        v7.Text = tostring(a1.props.value)
        v7.TextScaled = true
        v7.TextEditable = not a1.props.disabled
        v7.ZIndex = 2
        local Focused = Roact.Event.Focused
        v7[Focused] = a1.props.disabled
            and function(a1) -- Line: 88
                a1:ReleaseFocus()
            end
            or nil

        v7[Roact.Event.FocusLost] = function(a1_2, a2) -- Line: 91; upvalues: a1 (upval)
            local v1 = tonumber(a1_2.Text)

            if v1 == nil then
                a1_2.Text = tostring(a1.props.value)
                return
            end

            v1 = math.clamp((math.floor(v1 / a1.props.stepInterval + 0.5)) * a1.props.stepInterval, a1.props.min, a1.props.max)
            a1.props.onValueChanged(v1)
        end

        v6.TextBox = createElement_3(
            "TextBox",
            v7,
            {
                TextSizeConstraint = Roact.createElement(
                    "UITextSizeConstraint",
                    {
                        MinTextSize = a1_2.Font.Body.RelativeMinSize * a1_2.Font.BaseSize,
                        MaxTextSize = a1_2.Font.Body.RelativeSize * a1_2.Font.BaseSize,
                    }
                ),
            }
        )
        v6.UserInputConnection = not a1.props.disabled
            and Roact.createElement(
                EventConnection,
                {
                    event = UserInputService.InputBegan,
                    callback = function(a1_2, a2) -- Line: 115; upvalues: UserInputService (upval), a1 (upval)
                        if a1_2.UserInputType ~= Enum.UserInputType.Keyboard
                            or (UserInputService:GetFocusedTextBox()) ~= a1.textBoxRef.current then
                            return
                        end

                        local v1 = 0

                        if a1_2.KeyCode == Enum.KeyCode.Up then
                            v1 = 1
                        elseif a1_2.KeyCode == Enum.KeyCode.Down then
                            v1 = -1
                        end

                        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
                            or UserInputService:IsKeyDown(Enum.KeyCode.RightShift) then
                            v1 = v1 * 10
                        end

                        if v1 ~= 0 then
                            local v2 = math.clamp((math.floor((a1.props.value + a1.props.stepInterval * v1) / a1.props.stepInterval + 0.5)) * a1.props.stepInterval, a1.props.min, a1.props.max)

                            if v2 ~= a1.props.value then
                                a1.props.onValueChanged(v2)
                            end
                        end
                    end,
                }
            )

        return createElement(Label, v5, v6)
    end)
end

function v1.didMount(a1) -- Line: 156
    pcall(function() -- Line: 159; upvalues: a1 (val)
        a1.textBoxRef.current.TextInputType = Enum.TextInputType.Number
    end)
end

return v1