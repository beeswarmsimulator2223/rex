-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Array.from.fromArray
-- Decompile time: 0.85 ms

local Parent_4 = script.Parent.Parent.Parent.Parent
require(Parent_4.ES7Types)

return function(a1, a2, a3) -- Line: 25; types: a2: function?
    if not a2 then
        return (table.clone(a1))
    end

    local v1 = #a1
    local v2 = table.create(v1)
    local v3, v4, v5 = a3, a2, a1

    for i = 1, v1 do
        if v3 == nil then
            v2[i] = (v4(v5[i], i))
        else
            v2[i] = (v4(v3, v5[i], i))
        end
    end

    return v2
end