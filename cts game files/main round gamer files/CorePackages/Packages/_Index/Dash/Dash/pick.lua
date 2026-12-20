-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.pick
-- Decompile time: 0.63 ms

require(script.Parent.Types)
return function(a1, a2) -- Line: 12; types: a1: table, a2: function
    local v1 = {}

    for i, j in a1 do
        if a2(j, i) then
            v1[i] = j
        end
    end

    return v1
end