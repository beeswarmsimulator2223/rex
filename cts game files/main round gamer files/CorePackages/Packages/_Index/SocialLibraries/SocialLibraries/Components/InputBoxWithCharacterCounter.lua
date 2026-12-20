-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.InputBoxWithCharacterCounter
-- Decompile time: 5.78 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Cryo = dependencies.Cryo
local Roact = dependencies.Roact
local TestStyle = require(SocialLibraries.Components.Style.TestStyle)
local CallbackInputBox = require(script.Parent.CallbackInputBox)
local getTextBoundsAsync = dependencies.Foundation.Utility.getTextBoundsAsync
local normalizeFontFace = dependencies.Foundation.Utility.normalizeFontFace
local v1 = Roact.PureComponent:extend("InputBoxWithCharacterCounter")
v1.defaultProps = {
    initialInputText = "",
    validInputTextTransparency = 0,
    invalidInputTextTransparency = 0,
    counterTextPadding = 0,
    characterLimit = 150,
    validInputTextColor3 = Color3.fromRGB(0, 255, 0),
    invalidInputTextColor3 = Color3.fromRGB(255, 0, 0),
    style = TestStyle,
}

function v1.init(a1) -- Line: 27; upvalues: getTextBoundsAsync (val)
    a1.state = {inputText = a1.props.initialInputText}

    function a1.textChangedCallback(a1_2) -- Line: 32; upvalues: a1 (val); types: a1_2: string
        a1:setState({inputText = a1_2})
    end

    a1.isMounted = false
    a1.measurementId = 0

    function a1.measureText() -- Line: 41; upvalues: a1 (val), getTextBoundsAsync (upval)
        local style = a1.props.style
        local u11 = #a1.state.inputText .. "/" .. a1.props.characterLimit
        local Font = style.Font.CaptionSubHeader.Font
        local u20 = style.Font.BaseSize * style.Font.CaptionSubHeader.RelativeSize

        if a1.measuredText == u11
            and a1.measuredFont == Font
            and a1.measuredFontSize == u20 then
            return
        end

        a1.measuredText = u11
        a1.measuredFont = Font
        a1.measuredFontSize = u20
        local v1 = a1
        v1.measurementId = v1.measurementId + 1
        local measurementId = a1.measurementId

        task.spawn(function()
            -- Line: 56
            -- upvalues: getTextBoundsAsync (upval), u11 (val), Font (val), u20 (val), a1 (upval), measurementId (val)
            local v1 = getTextBoundsAsync(u11, Font, u20)

            if a1.isMounted and a1.measurementId == measurementId then
                a1:setState({textBounds = v1})
            end
        end)
    end
end

function v1.didMount(a1) -- Line: 67
    a1.isMounted = true
    a1.measureText()
end

function v1.didUpdate(a1) -- Line: 72
    a1.measureText()
end

function v1.willUnmount(a1) -- Line: 76
    a1.isMounted = false
    a1.measurementId = a1.measurementId + 1
end

function v1.render(a1) -- Line: 81; upvalues: Cryo (val), Roact (val), CallbackInputBox (val), normalizeFontFace (val)
    local validInputTextColor3, validInputTextTransparency
    local style = a1.props.style
    local v1 = #a1.state.inputText
    local v2 = v1 .. "/" .. a1.props.characterLimit
    local Font = style.Font.CaptionSubHeader.Font
    local v3 = style.Font.BaseSize * style.Font.CaptionSubHeader.RelativeSize
    local textBounds = a1.state.textBounds or Vector2.new(0, v3)
    local Y = textBounds.Y

    if not (v1 <= a1.props.characterLimit) then
        validInputTextColor3 = a1.props.invalidInputTextColor3
        validInputTextTransparency = a1.props.invalidInputTextTransparency
    else
        validInputTextColor3 = a1.props.validInputTextColor3
        validInputTextTransparency = a1.props.validInputTextTransparency
    end

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
        {
            layout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
            inputBoxContainer = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 1, -Y),
                },
                {
                    border = Roact.createElement(
                        "ImageLabel",
                        {
                            BackgroundTransparency = 1,
                            Image = "rbxasset://textures/ui/LuaChat/9-slice/input-default.png",
                            Size = UDim2.new(1, 0, 1, 0),
                            ScaleType = Enum.ScaleType.Slice,
                            SliceCenter = Rect.new(3, 3, 4, 4),
                        }
                    ),
                    inputBox = Roact.createElement(
                        CallbackInputBox,
                        (Cryo.Dictionary.join(
                            a1.props,
                            {
                                inputText = a1.state.inputText,
                                textChangedCallback = a1.textChangedCallback,
                            }
                        ))
                    ),
                }
            ),
            characterCounter = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, LayoutOrder = 2, Size = UDim2.new(1, 0, 0, Y)},
                {
                    layout = Roact.createElement(
                        "UIListLayout",
                        {
                            VerticalAlignment = Enum.VerticalAlignment.Bottom,
                            HorizontalAlignment = Enum.HorizontalAlignment.Right,
                        }
                    ),
                    padding = Roact.createElement(
                        "UIPadding",
                        {PaddingRight = UDim.new(0, a1.props.counterTextPadding)}
                    ),
                    characterCountLabel = Roact.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            Size = UDim2.new(1, 0, 1, 0),
                            Text = v2,
                            TextColor3 = validInputTextColor3,
                            TextTransparency = validInputTextTransparency,
                            TextSize = v3,
                            TextXAlignment = Enum.TextXAlignment.Right,
                            TextYAlignment = Enum.TextYAlignment.Top,
                            FontFace = normalizeFontFace(Font),
                        }
                    ),
                }
            ),
        }
    )
end

return v1