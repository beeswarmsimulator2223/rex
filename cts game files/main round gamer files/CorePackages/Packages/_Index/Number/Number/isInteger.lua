-- Script path: game:GetService("CorePackages").Packages._Index.Number.Number.isInteger
-- Decompile time: 0.53 ms

return function(a1) -- Line: 17
    local v1 = false

    if type(a1) == "number" then
        v1 = false

        if a1 ~= (1 / 0) then
            v1 = a1 == math.floor(a1)
        end
    end

    return v1
end