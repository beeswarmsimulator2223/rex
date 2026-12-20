-- Script path: game:GetService("CorePackages").Packages._Index.tutils.tutils.equalKey
-- Decompile time: 0.38 ms

return function(a1, a2, a3) -- Line: 5
    if a1
        and a2
        and a3
        and a3 ~= ""
        and a1[a3]
        and a2[a3]
        and a1[a3] == a2[a3] then
        return true
    end

    return false
end