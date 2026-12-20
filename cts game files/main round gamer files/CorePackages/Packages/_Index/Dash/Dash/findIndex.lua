-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.findIndex
-- Decompile time: 0.48 ms

return function(a1, a2) -- Line: 10; types: a1: table, a2: function
    for i, v in ipairs(a1) do
        if a2(v, i) then
            return i
        end
    end

    return nil
end