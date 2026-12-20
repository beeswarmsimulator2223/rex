-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.link.http.createHttpLink
-- Decompile time: 9.39 ms

local Parent = script.Parent.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local Set = LuauPolyfill.Set
local v1 = {}
local visit = (require(Parent.GraphQL)).visit
local ApolloLink = require(script.Parent.Parent.core).ApolloLink
local Observable = require(script.Parent.Parent.Parent.utilities).Observable
local serializeFetchParameter = require(script.Parent.serializeFetchParameter).serializeFetchParameter
local selectURI = require(script.Parent.selectURI).selectURI
local parseAndCheckHttpResponse = require(script.Parent.parseAndCheckHttpResponse).parseAndCheckHttpResponse
local checkFetcher = require(script.Parent.checkFetcher).checkFetcher
local selectHttpOptionsAndBody_2 = require(script.Parent.selectHttpOptionsAndBody)
local selectHttpOptionsAndBody = selectHttpOptionsAndBody_2.selectHttpOptionsAndBody
local fallbackHttpConfig = selectHttpOptionsAndBody_2.fallbackHttpConfig
local createSignalIfSupported = require(script.Parent.createSignalIfSupported).createSignalIfSupported
local rewriteURIForGET = require(script.Parent.rewriteURIForGET).rewriteURIForGET
local fromError = (require(script.Parent.Parent.utils)).fromError

function v1.createHttpLink(a1)
    -- Line: 41
    -- upvalues: Object (val), checkFetcher (val), Boolean (val), ApolloLink (val), selectURI (val)
    -- upvalues: selectHttpOptionsAndBody (val), fallbackHttpConfig (val), Set (val), visit (val)
    -- upvalues: createSignalIfSupported (val), Array (val), rewriteURIForGET (val), fromError (val)
    -- upvalues: serializeFetchParameter (val), Observable (val), parseAndCheckHttpResponse (val)
    local includeUnusedVariables, uri
    local v1 = a1

    if v1 == nil then
        v1 = {}
    end

    if v1.uri == nil then
        uri = "/graphql"
    else
        uri = v1.uri

        if not uri then
            uri = "/graphql"
        end
    end

    local fetch = v1.fetch
    local includeExtensions = v1.includeExtensions
    local useGETForQueries = v1.useGETForQueries

    if v1.includeUnusedVariables == nil then
        includeUnusedVariables = false
    else
        includeUnusedVariables = v1.includeUnusedVariables

        if not includeUnusedVariables then
            includeUnusedVariables = false
        end
    end

    local v2 = Object.assign(
        {},
        v1,
        {
            uri = Object.None,
            fetch = Object.None,
            includeExtensions = Object.None,
            useGETForQueries = Object.None,
            includeUnusedVariables = Object.None,
        }
    )
    checkFetcher(fetch)

    if not Boolean.toJSBoolean(fetch) then
        fetch = _G.fetch
    end

    local u44 = {
        http = {includeExtensions = includeExtensions},
        options = v2.fetchOptions,
        credentials = v2.credentials,
        headers = v2.headers,
    }

    return (ApolloLink.new(function(a1, a2)
        -- Line: 78
        -- upvalues: selectURI (upval), uri (val), Boolean (upval), Object (upval), selectHttpOptionsAndBody (upval)
        -- upvalues: fallbackHttpConfig (upval), u44 (val), includeUnusedVariables (val), Set (upval), visit (upval)
        -- upvalues: createSignalIfSupported (upval), useGETForQueries (val), Array (upval), rewriteURIForGET (upval)
        -- upvalues: fromError (upval), serializeFetchParameter (upval), Observable (upval), fetch (ref)
        -- upvalues: parseAndCheckHttpResponse (upval)
        local u5 = selectURI(a2, uri)
        local v1 = a2:getContext()
        local v2 = {}

        if Boolean.toJSBoolean(v1.clientAwareness) then
            local name = v1.clientAwareness.name
            local version = v1.clientAwareness.version

            if Boolean.toJSBoolean(name) then
                v2["apollographql-client-name"] = name
            end

            if Boolean.toJSBoolean(version) then
                v2["apollographql-client-version"] = version
            end
        end

        local v3 = {
            http = v1.http,
            options = v1.fetchOptions,
            credentials = v1.credentials,
            headers = Object.assign(
                {},
                v2,
                v1.headers
            ),
        }
        local v4 = selectHttpOptionsAndBody(a2, fallbackHttpConfig, u44, v3)
        local options = v4.options
        local body = v4.body

        if body.variables ~= nil and not includeUnusedVariables then
            local u59 = Set.new(Object.keys(body.variables))
            visit(
                a2.query,
                {
                    Variable = function(a1, a2, a3, a4) -- Line: 122; upvalues: Boolean (upval), u59 (val)
                        if Boolean.toJSBoolean(a4) and a4.kind ~= "VariableDefinition" then
                            u59:delete(a2.name.value)
                        end
                    end,
                }
            )

            if Boolean.toJSBoolean(u59.size) then
                body.variables = Object.assign(
                    {},
                    body.variables
                )
                u59:forEach(function(a1) -- Line: 139; upvalues: body (val)
                    body.variables[a1] = nil
                end)
            end
        end

        local u88 = nil

        if not Boolean.toJSBoolean(options.signal) then
            local v5 = createSignalIfSupported()
            local controller = v5.controller
            local signal = v5.signal

            if Boolean.toJSBoolean(controller) then
                options.signal = signal
            end
        end

        if Boolean.toJSBoolean(useGETForQueries)
            and not Array.some(
                a2.query.definitions,
                function(a1) -- Line: 156
                    local v1 = false

                    if a1.kind == "OperationDefinition" then
                        if a1.operation == "mutation" then
                            v1 = true
                        else
                            v1 = false
                        end
                    end

                    return v1
                end
            ) then
            options.method = "GET"
        end

        if options.method ~= "GET" then
            local success, err = pcall(function()
                -- Line: 174
                -- upvalues: options (val), serializeFetchParameter (upval), body (val)
                options.body = serializeFetchParameter(body, "Payload")
            end)

            if not success then
                return (fromError(err))
            end

            return (Observable.new(function(a1)
                -- Line: 181
                -- upvalues: fetch (upval), u5 (ref), options (val), a2 (val), parseAndCheckHttpResponse (upval)
                -- upvalues: Boolean (upval), u88 (ref)
                ((((fetch(u5, options)):andThen(function(a1) -- Line: 183; upvalues: a2 (upval)
                    a2:setContext({response = a1})
                    return a1
                end)):andThen((parseAndCheckHttpResponse(a2)))):andThen(function(a1_2)
                    -- Line: 188
                    -- upvalues: a1 (val)
                    a1:next(a1_2)
                    a1:complete()

                    return a1_2
                end)):catch(function(a1_2) -- Line: 194; upvalues: Boolean (upval), a1 (val)
                    if a1_2.name == "AbortError" then
                        return
                    end

                    if Boolean.toJSBoolean(a1_2.result)
                        and Boolean.toJSBoolean(a1_2.result.errors)
                        and Boolean.toJSBoolean(a1_2.result.data) then
                        a1:next(a1_2.result)
                    end

                    a1:error(a1_2)
                end)
                return function() -- Line: 241; upvalues: Boolean (upval), u88 (upval)
                    if Boolean.toJSBoolean(u88) then
                        u88:abort()
                    end
                end
            end))
        end

        local v6 = rewriteURIForGET(u5, body)
        local newURI = v6.newURI
        local parseError = v6.parseError

        if Boolean.toJSBoolean(parseError) then
            return (fromError(parseError))
        end

        u5 = newURI

        return (Observable.new(function(a1)
            -- Line: 181
            -- upvalues: fetch (upval), u5 (ref), options (val), a2 (val), parseAndCheckHttpResponse (upval)
            -- upvalues: Boolean (upval), u88 (ref)
            ((((fetch(u5, options)):andThen(function(a1) -- Line: 183; upvalues: a2 (upval)
                a2:setContext({response = a1})
                return a1
            end)):andThen((parseAndCheckHttpResponse(a2)))):andThen(function(a1_2) -- Line: 188; upvalues: a1 (val)
                a1:next(a1_2)
                a1:complete()

                return a1_2
            end)):catch(function(a1_2) -- Line: 194; upvalues: Boolean (upval), a1 (val)
                if a1_2.name == "AbortError" then
                    return
                end

                if Boolean.toJSBoolean(a1_2.result)
                    and Boolean.toJSBoolean(a1_2.result.errors)
                    and Boolean.toJSBoolean(a1_2.result.data) then
                    a1:next(a1_2.result)
                end

                a1:error(a1_2)
            end)
            return function() -- Line: 241; upvalues: Boolean (upval), u88 (upval)
                if Boolean.toJSBoolean(u88) then
                    u88:abort()
                end
            end
        end))
    end))
end

return v1