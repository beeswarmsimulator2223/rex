-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.jsutils.isIteratableObject
-- Decompile time: 0.39 ms

return {
    isIteratableObject = function(a1) -- Line: 27
        if typeof(a1) ~= "table" then
            return false
        end

        if next(a1) == nil then
            return true
        end

        if #a1 == 0 then
            return false
        end

        return true
    end,
}