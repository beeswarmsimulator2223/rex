-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.last
-- Decompile time: 0.99 ms

return function(a1, a2) -- Line: 13; types: a1: table, a2: function?
    local v1
    local v2, v3 = a1, a2

    for i = #a1, 1, -1 do
        v1 = v2[i]

        if not v3 then
            return v1
        end

        if v3 and v3(v1, i) then
            return v1
        end
    end

    return nil
end