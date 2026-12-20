-- Script path: game:GetService("CorePackages").Packages._Index.Number.Number.isFinite
-- Decompile time: 0.56 ms

return function(a1) -- Line: 16
    local v1 = false

    if typeof(a1) == "number" then
        v1 = false

        if a1 == a1 then
            v1 = false

            if a1 ~= (1 / 0) then
                v1 = a1 ~= (-1 / 0)
            end
        end
    end

    return v1
end