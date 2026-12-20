-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.WeakMap
-- Decompile time: 1.38 ms

local Parent = script.Parent.Parent
require(Parent.ES7Types)

local u6 = {}
u6.__index = u6

function u6.new() -- Line: 37; upvalues: u6 (val)
    return (setmetatable(
        {
            _weakMap = setmetatable(
                {},
                {__mode = "k"}
            ),
        },
        u6
    ))
end

function u6.get(a1, a2) -- Line: 42
    return a1._weakMap[a2]
end

function u6.set(a1, a2, a3) -- Line: 46
    a1._weakMap[a2] = a3
    return a1
end

function u6.has(a1, a2) -- Line: 51
    return a1._weakMap[a2] ~= nil
end

return u6