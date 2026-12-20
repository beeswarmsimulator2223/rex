-- Script path: game:GetService("CorePackages").Packages._Index.RoactFitComponents.RoactFitComponents.FitFrameVertical
-- Decompile time: 1.33 ms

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
                axis = FitFrameOnAxis.Axis.Vertical,
                minimumSize = UDim2.new(v1.width, UDim.new(0, 0)),
                [if not isRoact17() then Roact.Ref else "forwardedRef"] = a2,
                ["width"] = Cryo.None,
            }
        ))
    )
end)