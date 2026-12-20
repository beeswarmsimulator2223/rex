-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Components.ErrorMessage
-- Decompile time: 3.80 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Parent = script.Parent.Parent
local Actions = Parent.Actions
local HideError = require(Actions.HideError)
local Constants = require(Parent.Constants)
local v1 = Roact.PureComponent:extend("ErrorMessage")

function v1.render(a1) -- Line: 17; upvalues: Constants (val), Roact (val)
    local v1 = Constants.Layouts[a1.props.layout]
    local createElement = Roact.createElement
    local v2 = {
        Size = v1.ErrorFrameSize,
        Position = v1.ErrorFramePosition,
        BackgroundColor3 = Constants.Colors.Black,
        BackgroundTransparency = Constants.ErrorFrameBackgroundTransparency,
        BorderSizePixel = Constants.ErrorFrameBorderSize,
        Selectable = false,
        Visible = a1.props.displayOptions.errorVisible,
    }

    v2[Roact.Event.TouchTap] = function() -- Line: 29; upvalues: a1 (val)
        a1.props.close()
    end

    v2[Roact.Event.InputBegan] = function(a1_2, a2) -- Line: 33; upvalues: a1 (val)
        if a2.UserInputType == Enum.UserInputType.MouseButton1 then
            a1.props.close()
        end
    end

    return createElement(
        "Frame",
        v2,
        {
            AsspectRatioConstraint = Roact.createElement(
                "UIAspectRatioConstraint",
                {AspectRatio = v1.ErrorFrameAspectRatio}
            ),
            SizeConstraint = Roact.createElement(
                "UISizeConstraint",
                {MinSize = v1.ErrorFrameMinSize, MaxSize = v1.ErrorFrameMaxSize}
            ),
            ErrorIcon = Roact.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, v1.ErrorIconOffset, 0.5, 0),
                    Size = UDim2.new(0.2, -v1.ErrorIconOffset * 2, 1, -v1.ErrorIconOffset * 2),
                    Image = v1.ErrorIcon,
                },
                {
                    AsspectRatioConstraint = Roact.createElement(
                        "UIAspectRatioConstraint",
                        {AspectRatio = 1}
                    ),
                }
            ),
            ErrorText = Roact.createElement(
                "TextLabel",
                {
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0.2, -v1.ErrorIconOffset, 0.5, 0),
                    Size = UDim2.new(0.8, 0, 1, 0),
                    Text = a1.props.displayOptions.errorText,
                    TextSize = v1.ErrorTextSize,
                    TextColor3 = Constants.Colors.White,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Font = v1.ErrorTextFont,
                },
                {
                    SizeConstraint = Roact.createElement(
                        "UISizeConstraint",
                        {
                            MaxSize = Vector2.new(v1.ErrorFrameMaxSize.X, v1.ErrorTextSize + Constants.TextPadding),
                        }
                    ),
                    TextSizeConstraint = Roact.createElement(
                        "UITextSizeConstraint",
                        {MaxTextSize = v1.ErrorTextSize}
                    ),
                }
            ),
        }
    )
end

return RoactRodux.connect(
    function(a1) -- Line: 86
        return {displayOptions = a1.displayOptions, layout = a1.layout}
    end,
    function(a1) -- Line: 93; upvalues: HideError (val)
        return {
            close = function() -- Line: 95; upvalues: a1 (val), HideError (upval)
                return a1(HideError())
            end,
        }
    end
)(v1)