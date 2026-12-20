-- Script path: game:GetService("CorePackages").Packages._Index.Rodux.Rodux.createReducer
-- Decompile time: 0.49 ms

return function(a1, a2) -- Line: 1
    return function(a1_2, a2_2) -- Line: 2; upvalues: a1 (val), a2 (val)
        if a1_2 == nil then
            a1_2 = a1
        end

        local v1 = a2[a2_2.type]

        if v1 then
            return v1(a1_2, a2_2)
        end

        return a1_2
    end
end