-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.find
-- Decompile time: 0.32 ms

return function(a1, a2) -- Line: 13; types: a1: table, a2: function
    for i, j in a1 do
        if a2(j, i) then
            return j
        end
    end

    return nil
end