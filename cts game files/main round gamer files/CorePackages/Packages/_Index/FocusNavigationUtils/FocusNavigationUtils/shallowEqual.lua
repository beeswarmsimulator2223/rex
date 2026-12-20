-- Script path: game:GetService("CorePackages").Packages._Index.FocusNavigationUtils.FocusNavigationUtils.shallowEqual
-- Decompile time: 0.52 ms

return function(a1, a2) -- Line: 4; types: a1: table, a2: table
    for i, j in a1 do
        if a2[i] ~= j then
            return false
        end
    end

    for k, n in a2 do
        if a1[k] ~= n then
            return false
        end
    end

    return true
end