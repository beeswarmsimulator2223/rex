-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Utility.isPositiveVector2
-- Decompile time: 0.54 ms

local Parent = script.Parent.Parent
local t = require(Parent.Parent.t)

return (t.intersection(
    t.Vector2,
    function(a1) -- Line: 7
        if not (a1.X < 0) and not (a1.Y < 0) then
            return true
        end

        return false,
            ("each component of the Vector2 must be >= 0; component values are: %d, %d"):format(a1.X, a1.Y)
    end
))