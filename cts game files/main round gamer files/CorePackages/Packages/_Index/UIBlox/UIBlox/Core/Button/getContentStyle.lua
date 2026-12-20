-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Button.getContentStyle
-- Decompile time: 1.00 ms

local Parent = script.Parent.Parent
local ControlState = require(Parent.Control.Enum.ControlState)

return function(a1, a2, a3) -- Line: 6; upvalues: ControlState (val)
    local v1 = a1[a2] or a1[ControlState.Default]
    local v2 = {
        Color = a3.Theme[v1].Color,
        Transparency = a3.Theme[v1].Transparency,
    }

    if a2 == ControlState.Disabled or a2 == ControlState.Pressed then
        v2.Transparency = 0.5 * v2.Transparency + 0.5
    end

    return v2
end