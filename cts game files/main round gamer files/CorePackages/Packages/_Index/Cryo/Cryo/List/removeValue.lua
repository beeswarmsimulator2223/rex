-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.List.removeValue
-- Decompile time: 0.77 ms

return function(a1, a2) -- Line: 4
    local v1 = {}
    local v2 = 1
    local v3 = #a1
    local v4, v5 = a1, a2

    for i = 1, v3 do
        if v4[i] ~= v5 then
            v1[v2] = v4[i]
            v2 = v2 + 1
        end
    end

    return v1
end