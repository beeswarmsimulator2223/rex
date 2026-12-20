-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Components.SlotCircularGradientFrame
-- Decompile time: 0.76 ms

local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local ColorGradientCircle = require(Parent.AXCommon).Components.ColorGradientCircle
local React = require(Parent.React)

return function(a1) -- Line: 18; upvalues: React (val), ColorGradientCircle (val); types: a1: table
    return React.createElement(
        ColorGradientCircle,
        {
            hasBorder = true,
            Colors = a1.Colors,
            Size = UDim2.fromScale(0.4, 0.4),
            Position = UDim2.fromScale(0.5, 0.5),
            Rotation = a1.Rotation,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Transparency = a1.Transparency,
            Offset = a1.Offset,
        }
    )
end