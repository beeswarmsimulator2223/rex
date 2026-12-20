-- Script path: game:GetService("CorePackages").Packages._Index.Rodux.Rodux.combineReducers
-- Decompile time: 0.88 ms

return function(a1) -- Line: 4
    return function(a1_2, a2) -- Line: 5; upvalues: a1 (val)
        if a1_2 == nil then
            a1_2 = {}
        end

        local v1 = {}

        for k, v in pairs(a1) do
            v1[k] = (v(a1_2[k], a2))
        end

        return v1
    end
end