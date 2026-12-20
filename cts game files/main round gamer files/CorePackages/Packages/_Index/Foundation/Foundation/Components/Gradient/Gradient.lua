-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Gradient.Gradient
-- Decompile time: 2.17 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 11; upvalues: React (val); types: a1: table
    return React.createElement(
        "UIGradient",
        {
            Rotation = if a1.fillDirection ~= Enum.FillDirection.Vertical then 0 else 90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, if not a1.top then 1 else 0),
                NumberSequenceKeypoint.new(0.5, if not a1.top then 1 else 0),
                NumberSequenceKeypoint.new(0.50001, if not a1.top then 0 else 1),
                (NumberSequenceKeypoint.new(1, if not a1.top then 0 else 1)),
            }),
        }
    )
end