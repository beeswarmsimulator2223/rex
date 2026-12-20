-- Script path: game:GetService("CorePackages").Packages._Index.RoactRodux.RoactRodux.shallowEqual
-- Decompile time: 0.80 ms

return function(a1, a2) -- Line: 1
    if a1 == nil then
        return a2 == nil
    end

    if a2 == nil then
        return a1 == nil
    end

    for k, v in pairs(a1) do
        if v ~= a2[k] then
            return false
        end
    end

    for k2, i in pairs(a2) do
        if i ~= a1[k2] then
            return false
        end
    end

    return true
end