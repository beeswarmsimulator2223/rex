-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Components.SlotNumbers
-- Decompile time: 2.45 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)
local v1 = Roact.PureComponent:extend("SlotNumbers")

function v1.render(a1) -- Line: 13; upvalues: Constants (val), Roact (val)
    local SlotNumberSize, createElement, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
    local v14 = Constants.Layouts[a1.props.layout]
    local v15 = {}
    local EmotesPerPage = Constants.EmotesPerPage

    for i = 1, EmotesPerPage do
        v11 = 360 / Constants.EmotesPerPage * (i - 1) + Constants.SegmentsStartRotation
        v12 = Constants.InnerCircleSizeRatio / 2
        SlotNumberSize = Constants.SlotNumberSize
        v13 = SlotNumberSize / 2
        v1 = math.cos((math.rad(v11)))
        v2 = v12 * v1
        v3 = v13 * v1
        v4 = 0.5 + v2 + v3
        v5 = math.sin((math.rad(v11)))
        v6 = v12 * v5
        v7 = v13 * v5
        v8 = 0.5 + v6 + v7
        createElement = Roact.createElement
        v9 = {
            BackgroundTransparency = 1,
            TextScaled = true,
            ZIndex = 2,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(v4, 0, v8, 0),
            Size = UDim2.new(SlotNumberSize, 0, SlotNumberSize, 0),
            TextSize = v14.SlotNumberTextSize,
            TextColor3 = Constants.Colors.White,
            Text = i,
            Font = v14.SlotNumberFont,
        }
        v10 = {
            TextSizeConstraint = Roact.createElement(
                "UITextSizeConstraint",
                {MaxTextSize = v14.SlotNumberTextSize}
            ),
        }
        v15[i] = (createElement("TextLabel", v9, v10))
    end

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
        v15
    )
end

return RoactRodux.connect(
    function(a1) -- Line: 61
        return {layout = a1.layout}
    end,
    nil
)(v1)