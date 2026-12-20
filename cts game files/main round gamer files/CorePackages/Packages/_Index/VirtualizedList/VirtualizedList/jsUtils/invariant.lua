-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.jsUtils.invariant
-- Decompile time: 0.67 ms

local Parent_3 = script.Parent.Parent.Parent
local Error = require(Parent_3.LuauPolyfill).Error

return function(a1, a2, ...) -- Line: 24; upvalues: Error (val)
    if not a1 then
        error(Error(string.format(a2, ...)))
    end
end