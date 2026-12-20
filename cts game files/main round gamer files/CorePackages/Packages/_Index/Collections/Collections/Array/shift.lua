-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Array.shift
-- Decompile time: 0.62 ms

local __DEV__ = _G.__DEV__
local Parent = script.Parent
local Parent_3 = Parent.Parent.Parent
local isArray = require(Parent.isArray)

require(Parent_3.ES7Types)

return function(a1) -- Line: 23; upvalues: __DEV__ (val), isArray (val)
    if __DEV__ and not isArray(a1) then
        error(string.format("Array.shift called on non-array %s", (typeof(a1))))
    end

    if #a1 > 0 then
        return table.remove(a1, 1)
    end

    return nil
end