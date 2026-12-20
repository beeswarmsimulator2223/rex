-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.some
-- Decompile time: 0.52 ms

return function(a1, a2) -- Line: 12; types: a1: table, a2: function
    for i, j in a1 do
        if a2(j, i) then
            return true
        end
    end

    return false
end