-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UnifiedEventEnums.UnifiedEventEnums.EnumHelpers
-- Decompile time: 0.85 ms

return {
    nameTyped = function(a1) -- Line: 9; types: a1: table
        return a1
    end,
    validator = function(a1) -- Line: 15; types: a1: table
        local u1 = {}

        for i, j in a1 do
            u1[j] = true
        end

        return function(a1) -- Line: 20; upvalues: u1 (val); types: a1: number?
            if type(a1) == "number" and u1[a1] then
                return a1
            end

            return nil
        end
    end,
}