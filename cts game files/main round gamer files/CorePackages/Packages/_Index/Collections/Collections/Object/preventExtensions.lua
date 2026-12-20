-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Object.preventExtensions
-- Decompile time: 0.90 ms

local Parent_3 = script.Parent.Parent.Parent
require(Parent_3.ES7Types)

return function(a1) -- Line: 26
    local u3 = tostring(a1)
    return (setmetatable(
        a1,
        {
            __metatable = false,
            __newindex = function(a1, a2, a3) -- Line: 31; upvalues: u3 (val)
                error(("%q (%s) is not a valid member of %s"):format(tostring(a2), typeof(a2), u3), 2)
            end,
        }
    ))
end