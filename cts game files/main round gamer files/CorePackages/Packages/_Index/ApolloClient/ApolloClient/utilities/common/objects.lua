-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.common.objects
-- Decompile time: 0.36 ms

return {
    isNonNullObject = function(a1) -- Line: 9
        local v1 = false

        if a1 ~= nil then
            v1 = type(a1) == "table"
        end

        return v1
    end,
}