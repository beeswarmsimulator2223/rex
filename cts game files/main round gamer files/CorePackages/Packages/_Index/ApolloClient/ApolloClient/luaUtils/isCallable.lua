-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.luaUtils.isCallable
-- Decompile time: 0.66 ms

return function(a1) -- Line: 9
    if typeof(a1) == "function" then
        return true
    end

    if typeof(a1) == "table" then
        local v1 = getmetatable(a1)

        if v1 and rawget(v1, "__call") then
            return true
        end

        if a1._isMockFunction then
            return true
        end
    end

    return false
end