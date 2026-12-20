-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Responsive.Responsive.getIsCompactTouch
-- Decompile time: 1.18 ms

local Parent = script.Parent
local StandardBreakpoints = require(Parent.CommonConfigs.StandardBreakpoints)
local InputMode = require(Parent.InputMode)

return function(a1, a2)
    -- Line: 5
    -- upvalues: StandardBreakpoints (val), InputMode (val)
    -- types: a1: userdata, a2: string?
    local maxWidth = StandardBreakpoints.sizes[StandardBreakpoints.Enum.Small].maxWidth
    local v1 = a1.X < a1.Y
    local v2 = false

    if a1.X <= maxWidth then
        v2 = v1 and a2 == InputMode.Enum.Touch
    end

    return v2
end