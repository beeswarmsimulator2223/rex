-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdGuiInteractivity.AdGuiInteractivity.AdLabel
-- Decompile time: 2.88 ms

local Parent = script.Parent.Parent
local Roact = require(Parent.Roact)
local u12 = require(Parent.RobloxTranslator):FormatByKey("Feature.NativeAds.Label.Ad")
local UIBlox = require(Parent.UIBlox)
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local Images = UIBlox.App.ImageSet.Images
local u22 = Images["icons/menu/more_on"]
local u23 = Images["icons/menu/more_off"]
local v1 = Roact.Component:extend("AdLabel")

function v1.render(a1) -- Line: 19; upvalues: Roact (val), u12 (val), ImageSetButton (val), u22 (val), u23 (val)
    local createElement = Roact.createElement
    local v1 = {
        BorderSizePixel = 0,
        Position = UDim2.fromScale(0.995, 0.995),
        BackgroundColor3 = Color3.new(0, 0, 0),
        AnchorPoint = Vector2.new(1, 1),
        Size = UDim2.fromScale(0.11447368421, 0.10108771929),
        Visible = a1.props.Visible,
    }
    local v2 = {
        Label = Roact.createElement(
            "TextLabel",
            {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                TextSize = 100,
                TextScaled = true,
                TextWrapped = false,
                Text = u12,
                TextColor3 = Color3.new(1, 1, 1),
                Font = Enum.Font.Gotham,
                Position = UDim2.fromScale(0.134084726, 0.5),
                AnchorPoint = Vector2.new(0, 0.5),
                Size = UDim2.fromScale(0.40808394869, 0.77610536218),
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v3 = {
        LayoutOrder = 2,
        Image = a1.props.isMenuOpen and u22 or u23,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.4, 0),
        Position = UDim2.fromScale(0.76, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
    }
    v3[Roact.Event.Activated] = a1.props.onActivated
    v2.MenuButton = createElement_3(
        ImageSetButton,
        v3,
        {
            UIAspectRatioConstraint = Roact.createElement(
                "UIAspectRatioConstraint",
                {AspectRatio = 1, AspectType = Enum.AspectType.ScaleWithParentSize}
            ),
        }
    )

    return createElement("Frame", v1, v2)
end

return v1