-- Script path: game:GetService("CorePackages").Packages._Index.RoactFitComponents.RoactFitComponents.FitFrameHorizontal
-- Decompile time: 1.11 ms

local Parent = script.Parent.Parent
local Cryo = require(Parent.Cryo)
local Roact = require(Parent.Roact)
local FitFrameOnAxis = require(script.Parent.FitFrameOnAxis)
local isRoact17 = require(script.Parent.isRoact17)

return Roact.forwardRef(function(a1, a2)
    -- Line: 10
    -- upvalues: isRoact17 (val), Roact (val), Cryo (val), FitFrameOnAxis (val)
    local v1 = a1 or {}
    return Roact.createElement(
        FitFrameOnAxis,
        (Cryo.Dictionary.join(
            v1,
            {
                axis = FitFrameOnAxis.Axis.Horizontal,
                minimumSize = UDim2.new(UDim.new(0, 0), v1.height),
                [if not isRoact17() then Roact.Ref else "forwardedRef"] = a2,
                ["height"] = Cryo.None,
            }
        ))
    )
end)