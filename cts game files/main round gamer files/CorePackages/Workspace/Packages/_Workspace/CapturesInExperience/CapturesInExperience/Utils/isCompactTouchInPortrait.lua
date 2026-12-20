-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.isCompactTouchInPortrait
-- Decompile time: 1.05 ms

local Parent = script.Parent.Parent.Parent
local Responsive = require(Parent.Responsive)

return function(a1, a2) -- Line: 13; upvalues: Responsive (val); types: a1: string, a2: userdata
    if a1 ~= Responsive.Input.Touch then
        return false
    end

    local v1 = math.min(a2.X, a2.Y)
    local v2 = false

    if v1 > 0 then
        v2 = v1 < 600
    end

    return v2
end