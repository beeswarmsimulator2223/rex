-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Array.from.fromMap
-- Decompile time: 1.14 ms

local Parent_4 = script.Parent.Parent.Parent.Parent
require(Parent_4.ES7Types)

return function(a1, a2, a3) -- Line: 25; types: a2: function?
    local v1

    if not a2 then
        v1 = {}

        for i, j in a1 do
            v1[i] = j
        end

        return v1
    end

    v1 = {}

    for k, n in a1 do
        if a3 == nil then
            v1[k] = (a2(n, k))
        else
            v1[k] = (a2(a3, n, k))
        end
    end

    return v1
end