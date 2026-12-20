-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Components.SelectionGradient
-- Decompile time: 1.29 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)
local v1 = Roact.PureComponent:extend("SelectionGradient")

function v1.render(a1) -- Line: 13; upvalues: Constants (val), Roact (val)
    local v1 = Constants.Layouts[a1.props.layout]
    local focusedSegmentIndex = a1.props.emotesWheel.focusedSegmentIndex

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(1, 0, 1, 0),
            Rotation = 360 / Constants.EmotesPerPage * (focusedSegmentIndex - 1)
                + Constants.SegmentsStartRotation,
            Visible = focusedSegmentIndex ~= 0,
        },
        {
            SelectedGradient = Roact.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(0.5, 0, 1, 0),
                    ImageTransparency = Constants.GradientTransparency,
                    Image = v1.SelectedGradient,
                },
                {
                    AsspectRatioConstraint = Roact.createElement(
                        "UIAspectRatioConstraint",
                        {
                            AspectRatio = v1.SelectedGradientImageSize.X / v1.SelectedGradientImageSize.Y,
                        }
                    ),
                    SizeConstraint = Roact.createElement(
                        "UISizeConstraint",
                        {MaxSize = v1.SelectedGradientImageSize}
                    ),
                }
            ),
        }
    )
end

return RoactRodux.connect(
    function(a1) -- Line: 47
        return {emotesWheel = a1.emotesWheel, layout = a1.layout}
    end,
    nil
)(v1)