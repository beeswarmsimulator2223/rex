-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.rightPad
-- Decompile time: 0.94 ms

return function(a1, a2, a3) -- Line: 23; types: a1: string, a2: number, a3: string?
    local v1 = a3 or " "
    local v2 = a2 - a1:len()
    local v3 = v2 % v1:len()

    return a1 .. (string.rep(a3 or " ", (v2 - v3) / v1:len())) .. v1:sub(1, v3)
end