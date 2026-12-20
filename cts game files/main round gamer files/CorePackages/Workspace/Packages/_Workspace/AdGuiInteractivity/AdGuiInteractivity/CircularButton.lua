-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdGuiInteractivity.AdGuiInteractivity.CircularButton
-- Decompile time: 3.75 ms

local Parent = script.Parent.Parent
local Roact = require(Parent.Roact)
local ImageSetLabel = require(Parent.UIBlox).Core.ImageSet.ImageSetLabel
local v1 = Roact.Component:extend("CircularButton")

function v1.render(a1) -- Line: 10; upvalues: Roact (val), ImageSetLabel (val)
    local v1 = if typeof(a1.props.Transparency) ~= "table" then
        a1.props.Visible and a1.props.Transparency < 1
    else
        a1.props.Transparency:map(function(a1_2) -- Line: 13; upvalues: a1 (val)
            local Visible = false

            if a1_2 < 1 then
                Visible = a1.props.Visible
            end

            return Visible
        end)
    local createElement = Roact.createElement
    local v2 = {
        Size = UDim2.fromScale(a1.props.HorizontalScale, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Position = a1.props.Position,
        AnchorPoint = a1.props.AnchorPoint,
        BackgroundColor3 = Color3.fromRGB(17, 18, 19),
        Transparency = a1.props.Transparency,
        Text = "",
        Visible = v1,
        AutoButtonColor = a1.props.AutoButtonColor,
    }
    v2[Roact.Event.Activated] = a1.props.onActivated

    return createElement(
        "TextButton",
        v2,
        {
            UIAspectRatioConstraint = Roact.createElement(
                "UIAspectRatioConstraint",
                {AspectRatio = 1, AspectType = Enum.AspectType.ScaleWithParentSize}
            ),
            UICorner = Roact.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0.5, 0)}
            ),
            ImageLabel = Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    Size = a1.props.ImageSize,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Image = a1.props.Image,
                    ImageTransparency = a1.props.Transparency,
                }
            ),
        }
    )
end

return v1