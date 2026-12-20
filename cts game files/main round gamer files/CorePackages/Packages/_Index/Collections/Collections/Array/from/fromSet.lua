-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Array.from.fromSet
-- Decompile time: 0.65 ms

local Parent_4 = script.Parent.Parent.Parent.Parent
require(Parent_4.ES7Types)

return function(a1, a2, a3) -- Line: 25; types: a2: function?
    if not a2 then
        return (table.clone(a1._array))
    end

    local v1 = {}

    for i, j in a1 do
        if a3 == nil then
            v1[i] = (a2(j, i))
        else
            v1[i] = (a2(a3, j, i))
        end
    end

    return v1
end