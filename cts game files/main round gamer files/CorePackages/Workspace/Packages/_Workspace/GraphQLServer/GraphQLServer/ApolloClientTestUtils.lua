-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.ApolloClientTestUtils
-- Decompile time: 7.70 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local ApolloClient_2 = require(Parent.ApolloClient)
local ApolloClient = ApolloClient_2.ApolloClient
local HttpLink = ApolloClient_2.HttpLink
local InMemoryCache = ApolloClient_2.InMemoryCache
local typePolicies = (require(Parent.ApolloLocalState)).typePolicies
local Server = require(script.Parent.Server)
local buildFetch = require(Parent.Fetch).buildFetch
local Object = (require(Parent.LuauPolyfill)).Object

require(script.ApolloClientTestUtilsTypes)

return {
    mockApolloClient = function(a1)
        -- Line: 53
        -- upvalues: HttpService (val), Server (val), buildFetch (val), ApolloClient (val), InMemoryCache (val)
        -- upvalues: typePolicies (val), HttpLink (val)
        local u10 = Server.new({
            mockResolvers = a1.mockResolvers,
            fetchImpl = buildFetch({
                RequestInternal = function(a1_2, a2) -- Line: 25; upvalues: a1 (val), HttpService (upval)
                    return {
                        Start = function(a1_2, a2_2) -- Line: 27; upvalues: a1 (upval), a2 (val), HttpService (upval)
                            local v1 = if not a1.responseMap
                                or not a1.responseMap[a2.Url] then
                                a1.defaultResponse or {}
                            else
                                a1.responseMap[a2.Url]
                            a2_2(
                                true,
                                {
                                    Body = HttpService:JSONEncode(v1.Body),
                                    Success = if v1.Success == nil then true else v1.Success,
                                    StatusCode = if not v1.StatusCode then 200 else v1.StatusCode,
                                    StatusMessage = if not v1.StatusMessage then "OK" else v1.StatusMessage,
                                    Headers = if not v1.Headers then {} else v1.Headers,
                                }
                            )

                            if a1.responseSpy then
                                a1.responseSpy(a2)
                            end
                        end,
                    }
                end,
            }),
        })
        return (ApolloClient.new({
            cache = InMemoryCache.new({typePolicies = typePolicies}),
            link = HttpLink.new({
                uri = "/api",
                fetch = function(a1, a2) -- Line: 65; upvalues: u10 (val)
                    return u10:fetchLocal(a2)
                end,
            }),
        }))
    end,
    mockHttpService = function(a1) -- Line: 23; upvalues: HttpService (val)
        return {
            RequestInternal = function(a1_2, a2) -- Line: 25; upvalues: a1 (val), HttpService (upval)
                return {
                    Start = function(a1_2, a2_2) -- Line: 27; upvalues: a1 (upval), a2 (val), HttpService (upval)
                        local v1 = if not a1.responseMap or not a1.responseMap[a2.Url] then
                            a1.defaultResponse or {}
                        else
                            a1.responseMap[a2.Url]
                        a2_2(
                            true,
                            {
                                Body = HttpService:JSONEncode(v1.Body),
                                Success = if v1.Success == nil then true else v1.Success,
                                StatusCode = if not v1.StatusCode then 200 else v1.StatusCode,
                                StatusMessage = if not v1.StatusMessage then "OK" else v1.StatusMessage,
                                Headers = if not v1.Headers then {} else v1.Headers,
                            }
                        )

                        if a1.responseSpy then
                            a1.responseSpy(a2)
                        end
                    end,
                }
            end,
        }
    end,
    appendApolloClientToReducer = function(a1, a2) -- Line: 74; upvalues: Object (val)
        return function(a1_2, a2_2) -- Line: 75; upvalues: a1 (val), Object (upval), a2 (val)
            return (Object.assign(
                table.clone(
                    (a1(
                        a1_2 or {},
                        a2_2
                    ))
                ),
                {ApolloClient = {apolloClient = a2}}
            ))
        end
    end,
}