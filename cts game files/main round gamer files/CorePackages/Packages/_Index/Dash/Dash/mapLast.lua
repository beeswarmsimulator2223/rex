-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.mapLast
-- Decompile time: 0.64 ms

return function(a1, a2) -- Line: 12; types: a1: table, a2: function
    local v1

    for i = #a1, 1, -1 do
        v1 = a2(a1[i], i)

        if v1 ~= nil then
            return v1
        end
    end

    return nil
end