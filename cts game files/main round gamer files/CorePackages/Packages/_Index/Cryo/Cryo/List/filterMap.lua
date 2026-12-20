-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.List.filterMap
-- Decompile time: 0.76 ms

return function(a1, a2) -- Line: 7
    local v1
    local v2 = {}
    local v3 = 1
    local v4 = #a1
    local v5, v6 = a2, a1

    for i = 1, v4 do
        v1 = v5(v6[i], i)

        if v1 ~= nil then
            v2[v3] = v1
            v3 = v3 + 1
        end
    end

    return v2
end