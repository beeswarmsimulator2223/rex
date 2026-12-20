-- Script path: game:GetService("CorePackages").Packages._Index.SceneUnderstanding.SceneUnderstanding.options.RangeQueryOptions
-- Decompile time: 0.49 ms

local u0 = {maxDistance = 100, limit = (1 / 0)}
return {
    new = function(a1) -- Line: 30; upvalues: u0 (val); types: a1: table?
        local v1 = table.clone(u0)

        if a1 then
            for i, j in a1 do
                v1[i] = j
            end
        end

        return v1
    end,
}