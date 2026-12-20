-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.mapOne
-- Decompile time: 0.72 ms

return function(a1, a2) -- Line: 14; types: a1: table, a2: function?
    local v1
    local v2 = nil
    local v3 = nil
    local v4 = a2

    for i, j in a1, v2, v3 do
        v1 = if not v4 then j else v4(j, i)

        if v1 ~= nil then
            return v1
        end
    end

    return nil
end