-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.collect
-- Decompile time: 0.81 ms

require(script.Parent.Types)
return function(a1, a2) -- Line: 16; types: a1: table, a2: function
    local v1, v2
    local v3 = {}

    for i, j in a1 do
        v1, v2 = a2(i, j)

        if v1 ~= nil then
            v3[v1] = v2
        end
    end

    return v3
end