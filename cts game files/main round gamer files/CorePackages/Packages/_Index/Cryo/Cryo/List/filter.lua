-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.List.filter
-- Decompile time: 0.75 ms

return function(a1, a2) -- Line: 5
    local v1
    local v2 = {}
    local v3 = 1
    local v4 = #a1
    local v5, v6 = a1, a2

    for i = 1, v4 do
        v1 = v5[i]

        if v6(v1, i) then
            v2[v3] = v1
            v3 = v3 + 1
        end
    end

    return v2
end