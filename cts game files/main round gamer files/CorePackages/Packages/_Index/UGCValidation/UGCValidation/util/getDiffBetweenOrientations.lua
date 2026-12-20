-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getDiffBetweenOrientations
-- Decompile time: 0.27 ms

return function(a1, a2) -- Line: 3; types: a1: userdata, a2: userdata
    local v1
    _, v1 = (a1 * a2:Inverse()):ToAxisAngle()

    return (math.deg(v1))
end