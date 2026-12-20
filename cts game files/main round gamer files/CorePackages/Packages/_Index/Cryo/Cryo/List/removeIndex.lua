-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.List.removeIndex
-- Decompile time: 0.56 ms

return function(a1, a2) -- Line: 4
    local v1 = {}
    local v2 = 0
    local v3 = #a1
    local v4, v5 = a2, a1

    for i = 1, v3 do
        if i ~= v4 then
            v1[i - v2] = v5[i]
        else
            v2 = 1
        end
    end

    return v1
end