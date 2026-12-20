-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Array.find
-- Decompile time: 0.91 ms

local Parent_3 = script.Parent.Parent.Parent
require(Parent_3.ES7Types)

return function(a1, a2) -- Line: 22; types: a2: function
    local v1
    local v2 = #a1

    for i = 1, v2 do
        v1 = a1[i]

        if a2(v1, i, a1) then
            return v1
        end
    end

    return nil
end