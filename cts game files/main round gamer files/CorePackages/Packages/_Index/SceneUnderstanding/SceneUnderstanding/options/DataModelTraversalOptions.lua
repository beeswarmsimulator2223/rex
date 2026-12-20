-- Script path: game:GetService("CorePackages").Packages._Index.SceneUnderstanding.SceneUnderstanding.options.DataModelTraversalOptions
-- Decompile time: 1.17 ms

local u0 = {instanceProcessingLimit = 1000}
return {
    new = function(a1) -- Line: 24; upvalues: u0 (val); types: a1: table?
        local v1 = table.clone(u0)

        if a1 then
            for i, j in a1 do
                v1[i] = j
            end
        end

        return v1
    end,
}