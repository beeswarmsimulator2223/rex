-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.mapFirst
-- Decompile time: 0.39 ms

return function(a1, a2) -- Line: 12; types: a1: table, a2: function
    local v1

    for i, v in ipairs(a1) do
        v1 = a2(v, i)

        if v1 ~= nil then
            return v1
        end
    end

    return nil
end