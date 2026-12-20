-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.common.maybe
-- Decompile time: 0.48 ms

return {
    maybe = function(a1) -- Line: 10; types: a1: function
        local result, v1
        _, result, v1 = xpcall(
            function() -- Line: 12; upvalues: a1 (val)
                return a1(), true
            end,
            function() -- Line: 14
            end
        )

        if v1 then
            return result
        end

        return nil
    end,
}