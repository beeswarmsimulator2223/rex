-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Array.indexOf
-- Decompile time: 0.79 ms

local Parent_3 = script.Parent.Parent.Parent
require(Parent_3.ES7Types)

return function(a1, a2, a3) -- Line: 27; types: a3: number?
    local v1 = a3 or 1
    local v2 = #a1

    if v1 < 1 then
        v1 = math.max(v2 - math.abs(v1), 1)
    end

    for i = v1, v2 do
        if a1[i] == a2 then
            return i
        end
    end

    return -1
end