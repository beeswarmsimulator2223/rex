-- Script path: game:GetService("CorePackages").Packages._Index.tutils.tutils.shallowEqual
-- Decompile time: 0.51 ms

return function(a1, a2, a3) -- Line: 5
    if a1 and a2 then
        if a1 == a2 then
            return true
        end

        if not a3 then
            a3 = {}
        end

        for k, v in pairs(a1) do
            if a2[k] ~= v and not a3[k] then
                return false
            end
        end

        for k2, i in pairs(a2) do
            if a1[k2] ~= i and not a3[k2] then
                return false
            end
        end

        return true
    end

    return false
end