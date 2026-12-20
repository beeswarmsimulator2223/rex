-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.forEachArgs
-- Decompile time: 0.36 ms

return function(a1, ...) -- Line: 9; types: a1: function
    for i = 1, (select("#", ...)) do
        a1(select(i, ...), i)
    end
end