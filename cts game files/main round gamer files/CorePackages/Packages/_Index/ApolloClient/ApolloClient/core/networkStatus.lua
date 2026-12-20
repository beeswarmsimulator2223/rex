-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.core.networkStatus
-- Decompile time: 0.73 ms

return {
    NetworkStatus = {
        loading = 1,
        setVariables = 2,
        fetchMore = 3,
        refetch = 4,
        poll = 6,
        ready = 7,
        error = 8,
    },
    isNetworkRequestInFlight = function(a1) -- Line: 65; types: a1: number?
        if a1 then
            return a1 < 7
        end

        return false
    end,
}