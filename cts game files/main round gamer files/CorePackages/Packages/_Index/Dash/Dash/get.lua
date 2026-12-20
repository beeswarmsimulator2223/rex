-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.get
-- Decompile time: 0.77 ms

return function(a1, a2, a3) -- Line: 22; types: a1: table, a2: table
    if a1 == nil then
        return a3
    end

    local v1 = a1

    for i, j in a2 do
        if type(v1) ~= "table" then
            return a3
        end

        v1 = v1[j]

        if v1 == nil then
            return a3
        end
    end

    return v1
end