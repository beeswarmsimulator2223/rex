-- Script path: game:GetService("CorePackages").Packages._Index.Shared.Shared.invariant
-- Decompile time: 0.44 ms

local Parent_2 = script.Parent.Parent
local Error = require(Parent_2.LuauPolyfill).Error

return function(a1, a2, ...) -- Line: 25; upvalues: Error (val)
    if not a1 then
        error(Error(string.format(a2, ...)))
    end
end