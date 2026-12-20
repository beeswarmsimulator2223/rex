-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.List.findWhere
-- Decompile time: 0.36 ms

return function(a1, a2) -- Line: 5
    local v1 = #a1

    for i = 1, v1 do
        if a2(a1[i], i) then
            return i
        end
    end

    return nil
end