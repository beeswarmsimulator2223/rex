-- Script path: game:GetService("CorePackages").Packages._Index.tutils.tutils.tableDifference
-- Decompile time: 1.27 ms

return function(a1, a2) -- Line: 5
    local v1 = {}

    for k, v in pairs(a1) do
        if a2[k] ~= a1[k] then
            v1[k] = v
        end
    end

    for k2, i in pairs(a2) do
        if a2[k2] ~= a1[k2] then
            v1[k2] = i
        end
    end

    return v1
end