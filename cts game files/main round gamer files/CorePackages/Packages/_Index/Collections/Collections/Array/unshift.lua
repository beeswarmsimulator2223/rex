-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Array.unshift
-- Decompile time: 0.89 ms

local __DEV__ = _G.__DEV__
local Parent = script.Parent
local Parent_3 = Parent.Parent.Parent
local isArray = require(Parent.isArray)

require(Parent_3.ES7Types)

return function(a1, ...) -- Line: 23; upvalues: __DEV__ (val), isArray (val)
    if __DEV__ and not isArray(a1) then
        error(string.format("Array.unshift called on non-array %s", (typeof(a1))))
    end

    local v1 = select("#", ...)

    if v1 > 0 then
        for i = v1, 1, -1 do
            table.insert(a1, 1, (select(i, ...)))
        end
    end

    return #a1
end