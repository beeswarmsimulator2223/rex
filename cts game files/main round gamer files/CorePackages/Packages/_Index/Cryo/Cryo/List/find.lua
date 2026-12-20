-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.List.find
-- Decompile time: 0.47 ms

return function(a1, a2) -- Line: 5
    local v1 = #a1

    for i = 1, v1 do
        if a1[i] == a2 then
            return i
        end
    end

    return nil
end