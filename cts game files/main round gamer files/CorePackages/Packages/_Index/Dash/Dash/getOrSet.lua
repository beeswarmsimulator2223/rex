-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.getOrSet
-- Decompile time: 0.35 ms

return function(a1, a2, a3) -- Line: 13; types: a1: table, a3: function
    if a1[a2] == nil then
        a1[a2] = (a3(a1, a2))
    end

    return a1[a2]
end