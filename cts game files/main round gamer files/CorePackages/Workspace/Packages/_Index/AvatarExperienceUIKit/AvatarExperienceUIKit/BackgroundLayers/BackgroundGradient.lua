-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.BackgroundLayers.BackgroundGradient
-- Decompile time: 1.76 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local u12 = {rotation = 90}
u12.offset = Vector2.new()
u12.transparency = NumberSequence.new(0)

return function(a1) -- Line: 22; upvalues: Dash (val), u12 (val), React (val); types: a1: table
    local v1 = Dash.join(u12, a1)
    local createElement = React.createElement
    local v2 = {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 0,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        ZIndex = v1.ZIndex,
    }
    v2[React.Tag] = v1.tag

    return createElement(
        "Frame",
        v2,
        {
            CornerRadius = React.createElement(
                "UICorner",
                {CornerRadius = v1.cornerRadius}
            ),
            UIGradient = React.createElement(
                "UIGradient",
                {
                    Color = v1.colorSequence,
                    Offset = v1.offset,
                    Rotation = v1.rotation,
                    Transparency = v1.transparency,
                }
            ),
        }
    )
end