-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.includes
-- Decompile time: 0.62 ms

return function(a1, a2) -- Line: 10; types: a1: table
    if a2 == nil then
        return false
    end

    for i, j in a1 do
        if j == a2 then
            return true
        end
    end

    return false
end