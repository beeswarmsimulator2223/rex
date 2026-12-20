-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Selectors.filterByKeys
-- Decompile time: 0.62 ms

return function(a1, a2) -- Line: 1; types: a1: table, a2: table
    local v1, v2
    local v3 = {}

    for k, v in pairs(a1) do
        v1 = tostring(v)
        v2 = a2[v1]

        if v2 then
            v3[v1] = v2
        end
    end

    return v3
end