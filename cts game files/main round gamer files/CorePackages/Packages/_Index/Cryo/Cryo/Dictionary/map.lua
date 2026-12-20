-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.Dictionary.map
-- Decompile time: 0.68 ms

return function(a1, a2) -- Line: 8; types: a1: table, a2: function
    local v1, v2, v3
    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in a1, v5, v6 do
        v2, v3 = a2(j, i)
        v1 = if v3 ~= nil then v3 else i

        if v2 ~= nil then
            v4[v1] = v2
        end
    end

    return v4
end