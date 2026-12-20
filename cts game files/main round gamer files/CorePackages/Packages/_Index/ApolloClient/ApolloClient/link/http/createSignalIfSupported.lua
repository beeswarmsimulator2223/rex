-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.link.http.createSignalIfSupported
-- Decompile time: 0.56 ms

return {
    createSignalIfSupported = function() -- Line: 11
        local AbortController = _G.AbortController

        if typeof(AbortController) == "nil" then
            return {controller = false, signal = false}
        end

        local v1 = AbortController.new()

        return {controller = v1, signal = v1.signal}
    end,
}