-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.startsWith
-- Decompile time: 0.39 ms

return function(a1, a2) -- Line: 16; types: a1: string, a2: string
    return a1:sub(1, (a2:len())) == a2
end