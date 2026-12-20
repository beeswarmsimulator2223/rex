-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Array.join
-- Decompile time: 0.78 ms

local Parent = script.Parent
local Parent_3 = Parent.Parent.Parent

require(Parent_3.ES7Types)

local map = require(Parent.map)

return function(a1, a2) -- Line: 22; upvalues: map (val); types: a2: string?
    if #a1 == 0 then
        return ""
    end

    return table.concat(
        map(
            a1,
            function(a1) -- Line: 27
                return (tostring(a1))
            end
        ),
        a2 or ","
    )
end