-- Script path: game:GetService("CorePackages").Packages._Index.Number.Number.isNaN
-- Decompile time: 0.43 ms

return function(a1) -- Line: 17
    local v1 = false

    if type(a1) == "number" then
        v1 = a1 ~= a1
    end

    return v1
end