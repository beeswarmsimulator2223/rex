-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.TransparencyUtil
-- Decompile time: 0.82 ms

return {
    transformTriangleToWorld = function(a1, a2, a3, a4, a5) -- Line: 8; types: a1: vector, a2: vector, a3: vector, a4: userdata, a5: vector
        local v1 = a4 * (a1 * a5)
        local v2 = a4 * (a2 * a5)
        local v3 = a4 * (a3 * a5)

        return v1, v2, v3, (v2 - v1):Cross(v3 - v1).Unit
    end,
}