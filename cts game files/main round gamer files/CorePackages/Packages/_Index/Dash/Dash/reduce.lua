-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.reduce
-- Decompile time: 1.05 ms

return function(a1, a2, a3) -- Line: 14; types: a1: table, a2: function
    local v1 = a3

    for i, j in a1 do
        v1 = a2(v1, j, i)
    end

    return v1
end