-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Array.findIndex
-- Decompile time: 0.58 ms

local Parent_3 = script.Parent.Parent.Parent
require(Parent_3.ES7Types)

return function(a1, a2) -- Line: 22; types: a2: function
    local v1 = #a1

    for i = 1, v1 do
        if a2(a1[i], i, a1) then
            return i
        end
    end

    return -1
end