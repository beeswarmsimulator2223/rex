-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Components.WheelBackground
-- Decompile time: 2.38 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Colors = UIBlox.App.Style.Colors
local withStyle = UIBlox.Style.withStyle
local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Constants = require(Parent.Constants)
local SelectionGradient = require(Parent_2.SelectionGradient)
local SelectionEffect = require(Parent_2.SelectionEffect)
local WheelText = require(Parent_2.WheelText)
local v1 = Roact.PureComponent:extend("WheelBackground")

function v1:renderContent(a2)
    -- Line: 20
    -- upvalues: Constants (val), Roact (val), Colors (val), SelectionGradient (val), SelectionEffect (val)
    -- upvalues: WheelText (val)
    local v1 = Constants.Layouts[self.props.layout]
    local createElement = Roact.createElement
    local v2 = {}
    local v3 = if not a2 then
        Roact.createElement(
            "ImageLabel",
            {
                BackgroundTransparency = 1,
                ZIndex = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.new(1, 0, 1, 0),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Image = v1.CircleBackground,
            }
        )
    else
        Roact.createElement(
            "Frame",
            {
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Colors.Flint:Lerp(Color3.new(0, 0, 0), a2),
                BackgroundTransparency = Constants.WheelBackgroundTransparency * a2,
            },
            {
                Roact.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0.5, 0)}
                ),
            }
        )
    v2.BackgroundCircleOverlay = v3
    v2.BackgroundGradient = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.new(1, 0, 1, 0)},
        {SelectionGradient = Roact.createElement(SelectionGradient)}
    )
    v2.BackgroundImage = Roact.createElement(
        "ImageLabel",
        {
            BackgroundTransparency = 1,
            ZIndex = 3,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Image = v1.SegmentedCircle,
        }
    )
    v2.Selection = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, ZIndex = 4, Size = UDim2.new(1, 0, 1, 0)},
        {SelectionEffect = Roact.createElement(SelectionEffect)}
    )
    v2.BackgroundText = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, ZIndex = 5, Size = UDim2.new(1, 0, 1, 0)},
        {MiddleText = Roact.createElement(WheelText)}
    )

    return createElement(
        "Folder",
        {},
        v2
    )
end

function v1.render(a1) -- Line: 78; upvalues: withStyle (val)
    return withStyle(function(a1_2) -- Line: 79; upvalues: a1 (val)
        return a1:renderContent(a1_2.Settings.PreferredTransparency)
    end)
end

return RoactRodux.connect(
    function(a1) -- Line: 84
        return {layout = a1.layout}
    end,
    nil
)(v1)