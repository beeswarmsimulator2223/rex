-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursorModular.VirtualCursorModular.Util.processThumbstickInput
-- Decompile time: 2.55 ms

local Parent = script.Parent.Parent
local Properties = require(Parent.Properties)

return function(a1) -- Line: 7; upvalues: Properties (val); types: a1: userdata
    local v1 = 0
    local v2 = 0

    if Properties.ThumbstickDeadzone <= a1.Magnitude then
        local v3 = math.atan2(a1.Y, a1.X)
        local v4 = math.abs((math.cos(v3)) * Properties.ThumbstickDeadzone)
        local v5 = math.abs((math.sin(v3)) * Properties.ThumbstickDeadzone)
        v1 = (math.max(math.abs(a1.X) - v4, 0)) / (1 - v4)
            * math.sign(a1.X)
        v2 = (math.max(math.abs(a1.Y) - v5, 0)) / (1 - v5)
            * math.sign(a1.Y)
    end

    return Vector2.new(v1, -v2)
end