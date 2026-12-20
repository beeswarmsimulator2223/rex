-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.endsWith
-- Decompile time: 0.37 ms

return function(a1, a2) -- Line: 14; types: a1: string, a2: string
    return a1:sub(-(a2:len())) == a2
end