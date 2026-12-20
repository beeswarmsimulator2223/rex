-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.collectSet
-- Decompile time: 1.25 ms

require(script.Parent.Types)
return function(a1, a2) -- Line: 16; types: a1: table, a2: function?
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5 = a2

    for i, j in a1, v3, v4 do
        v1 = if v5 ~= nil then v5(i, j) else j

        if v1 ~= nil then
            v2[v1] = true
        end
    end

    return v2
end