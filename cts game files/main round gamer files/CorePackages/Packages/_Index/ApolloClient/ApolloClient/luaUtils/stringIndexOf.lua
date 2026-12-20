-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.luaUtils.stringIndexOf
-- Decompile time: 0.37 ms

return {
    stringIndexOf = function(a1, a2) -- Line: 11; types: a1: string, a2: string
        local v1 = string.find(a1, a2)

        if v1 == nil then
            return -1
        end

        return v1
    end,
}