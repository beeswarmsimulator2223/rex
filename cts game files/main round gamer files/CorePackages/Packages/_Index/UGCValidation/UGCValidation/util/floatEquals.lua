-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.floatEquals
-- Decompile time: 0.40 ms

return function(a1, a2, a3) -- Line: 3; types: a1: number, a2: number, a3: number?
    return math.abs(a1 - a2) <= (a3 or 1e-12)
end