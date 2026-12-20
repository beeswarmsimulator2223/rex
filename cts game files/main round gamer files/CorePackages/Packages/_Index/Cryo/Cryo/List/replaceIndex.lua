-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.List.replaceIndex
-- Decompile time: 0.89 ms

return function(a1, a2, a3) -- Line: 5
    local v1 = {}
    local v2 = #a1

    assert(a2 <= v2, "index must be less or equal than the list length")

    local v3, v4, v5 = a2, a3, a1

    for i = 1, v2 do
        if i ~= v3 then
            v1[i] = v5[i]
        else
            v1[i] = v4
        end
    end

    return v1
end