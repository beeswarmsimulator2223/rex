-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.core.QueryManager
-- Decompile time: 56.91 ms

local v1 = {}
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local instanceof = LuauPolyfill.instanceof
local Map = LuauPolyfill.Map
local Object = LuauPolyfill.Object
local Set = LuauPolyfill.Set
local WeakMap = LuauPolyfill.WeakMap
local Promise = require(Parent.Promise)
local HttpService = game:GetService("HttpService")
local isCallable = require(Parent_2.luaUtils.isCallable)
local toJSBoolean = require(Parent_2.utilities.globals.null).toJSBoolean

require(Parent.GraphQL)

local invariant_2 = require(Parent_2.jsutils.invariant)
local invariant = invariant_2.invariant
local InvariantError = invariant_2.InvariantError
local equal = require(Parent_2.jsutils.equal)
local execute = (require(script.Parent.Parent.link.core)).execute
local canonicalStringify = (require(script.Parent.Parent.cache)).canonicalStringify
local utilities = require(script.Parent.Parent.utilities)
local getDefaultValues = utilities.getDefaultValues
local getOperationDefinition = utilities.getOperationDefinition
local getOperationName = utilities.getOperationName
local hasClientExports = utilities.hasClientExports
local graphQLResultHasError = utilities.graphQLResultHasError
local removeConnectionDirectiveFromDocument = utilities.removeConnectionDirectiveFromDocument
local canUseWeakMap = utilities.canUseWeakMap
local Observable = utilities.Observable
local asyncMap = utilities.asyncMap
local isNonEmptyArray = utilities.isNonEmptyArray
local Concast = utilities.Concast
local makeUniqueId = utilities.makeUniqueId
local isDocumentNode = utilities.isDocumentNode
local isNonNullObject = utilities.isNonNullObject
local errors = require(script.Parent.Parent.errors)
local ApolloError = errors.ApolloError
local isApolloError = errors.isApolloError

require(script.Parent.watchQueryOptions_types)

local ObservableQuery_2 = require(script.Parent.ObservableQuery)
require(script.Parent.ObservableQuery_types)

local ObservableQuery = ObservableQuery_2.ObservableQuery
local applyNextFetchPolicy = ObservableQuery_2.applyNextFetchPolicy
local networkStatus = require(script.Parent.networkStatus)
local NetworkStatus = networkStatus.NetworkStatus
local isNetworkRequestInFlight = networkStatus.isNetworkRequestInFlight

require(script.Parent.types)

local LocalState = (require(script.Parent.LocalState)).LocalState
local QueryInfo_2 = require(script.Parent.QueryInfo)
local QueryInfo = QueryInfo_2.QueryInfo
local shouldWriteResult = QueryInfo_2.shouldWriteResult
local CacheWriteBehavior = QueryInfo_2.CacheWriteBehavior
local hasOwnProperty = require(Parent_2.luaUtils.hasOwnProperty)
local u136 = {}
u136.__index = u136

function u136.new(a1)
    -- Line: 310
    -- upvalues: u136 (val), Map (val), WeakMap (val), LocalState (val), Boolean (val)
    -- types: a1: table
    local cache = a1.cache
    local link = a1.link
    local queryDeduplication = a1.queryDeduplication
    local onBroadcast = a1.onBroadcast
    local ssrMode = a1.ssrMode
    local clientAwareness = a1.clientAwareness
    local localState = a1.localState
    local assumeImmutableResults = a1.assumeImmutableResults

    if queryDeduplication == nil then
        queryDeduplication = false
    end

    if ssrMode == nil then
        ssrMode = false
    end

    if clientAwareness == nil then
        clientAwareness = {}
    end

    local v1 = setmetatable(
        {},
        u136
    )
    v1.clientAwareness = {}
    v1.queries = Map.new()
    v1.fetchCancelFns = Map.new()
    v1.transformCache = WeakMap.new()
    v1.queryIdCounter = 1
    v1.requestIdCounter = 1
    v1.mutationIdCounter = 1
    v1.inFlightLinkObservables = Map.new()
    v1.cache = cache
    v1.link = link
    v1.queryDeduplication = queryDeduplication
    v1.clientAwareness = clientAwareness
    v1.localState = localState or LocalState.new({cache = cache})
    v1.ssrMode = ssrMode
    v1.assumeImmutableResults = Boolean.toJSBoolean(assumeImmutableResults)
    v1.onBroadcast = onBroadcast

    if Boolean.toJSBoolean(v1.onBroadcast) then
        v1.mutationStore = {}
    end

    return v1
end

function u136:stop() -- Line: 390; upvalues: InvariantError (val)
    self.queries:forEach(function(a1, a2) -- Line: 391; upvalues: self (val)
        self:stopQueryNoBroadcast(a2)
    end)

    self:cancelPendingFetches((InvariantError.new("QueryManager stopped while query was in flight")))
end

function u136:cancelPendingFetches(a2) -- Line: 398
    self.fetchCancelFns:forEach(function(a1) -- Line: 399; upvalues: a2 (val)
        return a1(a2)
    end)

    self.fetchCancelFns:clear()
end

function u136.mutate(a1, a2)
    -- Line: 405
    -- upvalues: Promise (val), invariant (val), Boolean (val), asyncMap (val), Object (val)
    -- upvalues: graphQLResultHasError (val), ApolloError (val), isCallable (val), instanceof (val)
    return (Promise.resolve()):andThen(function()
        -- Line: 408
        -- upvalues: a2 (val), invariant (upval), Boolean (upval), a1 (val), Promise (upval), asyncMap (upval)
        -- upvalues: Object (upval), graphQLResultHasError (upval), ApolloError (upval), isCallable (upval)
        -- upvalues: instanceof (upval)
        local mutationStore
        local mutation = a2.mutation
        local variables = a2.variables
        local optimisticResponse = a2.optimisticResponse
        local updateQueries = a2.updateQueries
        local refetchQueries = a2.refetchQueries
        local awaitRefetchQueries = a2.awaitRefetchQueries
        local update = a2.update
        local onQueryUpdated = a2.onQueryUpdated
        local errorPolicy = a2.errorPolicy
        local fetchPolicy = a2.fetchPolicy
        local keepRootFields = a2.keepRootFields
        local context = a2.context
        local u25 = if refetchQueries ~= nil then refetchQueries else {}

        if awaitRefetchQueries == nil then
            awaitRefetchQueries = false
        end

        if errorPolicy == nil then
            errorPolicy = "none"
        end

        invariant(mutation, "mutation option is required. You must specify your GraphQL document in the mutation option.")
        invariant(not Boolean.toJSBoolean(fetchPolicy) or fetchPolicy == "no-cache", "Mutations only support a 'no-cache' fetchPolicy. If you don't want to disable the cache, remove your fetchPolicy setting to proceed with the default mutation behavior.")

        local u56 = a1:generateMutationId()
        local document = a1:transform(mutation).document
        local u96 = a1:getVariables(document, variables)
        local v1 = document

        if a1:transform(v1).hasClientExports then
            local v2 = u96
            u96 = a1.localState:addExportedVariables(document, v2, context):expect()
        end

        if not Boolean.toJSBoolean(a1.mutationStore) then
            mutationStore = a1.mutationStore
        else
            a1.mutationStore[u56] = {loading = true, mutation = document, variables = u96}
            mutationStore = a1.mutationStore[u56]
        end

        if Boolean.toJSBoolean(optimisticResponse) then
            a1:markMutationOptimistic(
                optimisticResponse,
                {
                    mutationId = u56,
                    document = document,
                    variables = u96,
                    fetchPolicy = fetchPolicy,
                    errorPolicy = errorPolicy,
                    context = context,
                    updateQueries = updateQueries,
                    update = update,
                    keepRootFields = keepRootFields,
                }
            )
        end

        a1:broadcastQueries()

        local u164 = a1

        return (Promise.new(function(a1_2, a2)
            -- Line: 486
            -- upvalues: asyncMap (upval), a1 (upval), document (ref), Object (upval), context (val)
            -- upvalues: optimisticResponse (val), u96 (ref), graphQLResultHasError (upval), errorPolicy (ref)
            -- upvalues: ApolloError (upval), Boolean (upval), mutationStore (ref), isCallable (upval), u25 (ref)
            -- upvalues: u56 (val), fetchPolicy (val), update (val), updateQueries (val), awaitRefetchQueries (ref)
            -- upvalues: onQueryUpdated (val), keepRootFields (val), u164 (val), instanceof (upval)
            return (asyncMap(
                a1:getObservableFromLink(
                    document,
                    Object.assign(
                        {},
                        context,
                        {optimisticResponse = optimisticResponse}
                    ),
                    u96,
                    false
                ),
                function(a1_2)
                    -- Line: 494
                    -- upvalues: graphQLResultHasError (upval), errorPolicy (upval), ApolloError (upval)
                    -- upvalues: Boolean (upval), mutationStore (upval), Object (upval), isCallable (upval), u25 (upval)
                    -- upvalues: a1 (upval), u56 (upval), document (upval), u96 (upval), fetchPolicy (upval)
                    -- upvalues: context (upval), update (upval), updateQueries (upval), awaitRefetchQueries (upval)
                    -- upvalues: optimisticResponse (upval), onQueryUpdated (upval), keepRootFields (upval)
                    if graphQLResultHasError(a1_2) and errorPolicy == "none" then
                        error(
                            ApolloError.new({graphQLErrors = a1_2.errors})
                        )
                    end

                    if Boolean.toJSBoolean(mutationStore) then
                        mutationStore.loading = false
                        mutationStore.error = nil
                    end

                    local v1 = Object.assign(
                        {},
                        a1_2
                    )

                    if isCallable(u25) then
                        u25 = u25(v1)
                    end

                    if errorPolicy == "ignore" and graphQLResultHasError(v1) then
                        v1.errors = nil
                    end

                    local v2 = a1
                    local v3 = {
                        mutationId = u56,
                        result = v1,
                        document = document,
                        variables = u96,
                        fetchPolicy = fetchPolicy,
                        errorPolicy = errorPolicy,
                        context = context,
                        update = update,
                        updateQueries = updateQueries,
                        awaitRefetchQueries = awaitRefetchQueries,
                        refetchQueries = u25,
                    }
                    v3.removeOptimistic = Boolean.toJSBoolean(optimisticResponse) and u56 or nil
                    v3.onQueryUpdated = onQueryUpdated
                    v3.keepRootFields = keepRootFields

                    return v2:markMutationResult(v3)
                end
            )):subscribe({
                next = function(a1, a2) -- Line: 534; upvalues: u164 (upval), a1_2 (val)
                    u164:broadcastQueries()
                    a1_2(a2)
                end,
                error = function(a1, a2_2)
                    -- Line: 544
                    -- upvalues: Boolean (upval), mutationStore (upval), optimisticResponse (upval), u164 (upval)
                    -- upvalues: u56 (upval), a2 (val), instanceof (upval), ApolloError (upval)
                    if Boolean.toJSBoolean(mutationStore) then
                        mutationStore.loading = false
                        mutationStore.error = a2_2
                    end

                    if Boolean.toJSBoolean(optimisticResponse) then
                        local v1 = u56
                        u164.cache:removeOptimistic(v1)
                    end

                    u164:broadcastQueries()

                    a2(
                        instanceof(a2_2, ApolloError) and a2_2
                            or ApolloError.new({networkError = a2_2})
                    )
                end,
            })
        end))
    end)
end

function u136:markMutationResult(a2, a3)
    -- Line: 563
    -- upvalues: shouldWriteResult (val), Boolean (val), hasOwnProperty (val), getOperationName (val), Array (val)
    -- upvalues: Object (val), Promise (val), toJSBoolean (val)
    -- types: self: table, a2: table
    if a3 == nil then
        a3 = self.cache
    end

    local result = a2.result
    local u6 = {}
    local u9 = a2.fetchPolicy == "no-cache"

    if not u9 and shouldWriteResult(result, a2.errorPolicy) then
        table.insert(
            u6,
            {
                dataId = "ROOT_MUTATION",
                result = result.data,
                query = a2.document,
                variables = a2.variables,
            }
        )

        local updateQueries = a2.updateQueries

        if updateQueries ~= nil then
            self.queries:forEach(function(a1, a2)
                -- Line: 600
                -- upvalues: Boolean (upval), hasOwnProperty (upval), updateQueries (val), self (val), a3 (ref)
                -- upvalues: result (ref), getOperationName (upval), u6 (val)
                local observableQuery = a1.observableQuery
                local queryName = if not Boolean.toJSBoolean(observableQuery) then
                    observableQuery
                else
                    observableQuery.queryName

                if Boolean.toJSBoolean(queryName) and hasOwnProperty(updateQueries, queryName) then
                    local v1 = updateQueries[queryName]
                    local v2 = self.queries:get(a2)
                    local document = v2.document
                    local variables = v2.variables
                    local v3 = a3:diff({
                        returnPartialData = true,
                        optimistic = false,
                        query = document,
                        variables = variables,
                    })
                    local result_2 = v3.result

                    if v3.complete and Boolean.toJSBoolean(result_2) then
                        local v4
                        local v5 = {mutationResult = result}

                        if not Boolean.toJSBoolean(document) then
                            v4 = nil
                        else
                            local v6 = getOperationName(document)
                            v4 = if not Boolean.toJSBoolean(v6) then nil else v6
                        end

                        v5.queryName = v4
                        v5.queryVariables = variables
                        local v7 = v1(updateQueries, result_2, v5)

                        if Boolean.toJSBoolean(v7) then
                            table.insert(
                                u6,
                                {
                                    dataId = "ROOT_QUERY",
                                    result = v7,
                                    query = document,
                                    variables = variables,
                                }
                            )
                        end
                    end
                end
            end)
        end
    end

    if not (#u6 > 0)
        and not Boolean.toJSBoolean(a2.refetchQueries)
        and not Boolean.toJSBoolean(a2.update)
        and not Boolean.toJSBoolean(a2.onQueryUpdated)
        and not Boolean.toJSBoolean(a2.removeOptimistic) then
        return (Promise.resolve(result))
    end

    local u55 = {}
    local v1 = {
        optimistic = false,
        updateCache = function(a1, a2_2)
            -- Line: 667
            -- upvalues: u9 (val), Array (upval), u6 (val), a2 (val), Boolean (upval), self (val), result (ref)
            -- upvalues: Object (upval)
            if not u9 then
                Array.forEach(
                    u6,
                    function(a1) -- Line: 669; upvalues: a2_2 (val)
                        return a2_2:write(a1)
                    end
                )
            end

            local update = a2.update

            if update ~= nil and Boolean.toJSBoolean(update) then
                if not u9 then
                    local v1 = a2_2:diff({
                        id = "ROOT_MUTATION",
                        optimistic = false,
                        returnPartialData = true,
                        query = self:transform(a2.document).asQuery,
                        variables = a2.variables,
                    })

                    if v1.complete then
                        result = Object.assign(
                            {},
                            result,
                            {data = v1.result}
                        )
                    end
                end

                update(
                    a2,
                    a2_2,
                    result,
                    {context = a2.context, variables = a2.variables}
                )
            end

            if not u9 and not a2.keepRootFields then
                a2_2:modify({
                    id = "ROOT_MUTATION",
                    fields = function(a1, a2, a3) -- Line: 711
                        local fieldName = a3.fieldName
                        local DELETE = a3.DELETE

                        if fieldName == "__typename" then
                            return a2
                        end

                        return DELETE
                    end,
                })
            end
        end,
        include = a2.refetchQueries,
        removeOptimistic = a2.removeOptimistic,
    }
    v1.onQueryUpdated = Boolean.toJSBoolean(a2.onQueryUpdated) and a2.onQueryUpdated or nil

    ;(self:refetchQueries(v1)):forEach(function(a1) -- Line: 737; upvalues: u55 (val)
        return table.insert(u55, a1)
    end)

    if not a2.awaitRefetchQueries and not Boolean.toJSBoolean(a2.onQueryUpdated) then
        return (Promise.resolve(result))
    end

    return ((Promise.all((Array.filter(u55, toJSBoolean)))):andThen(function() -- Line: 746; upvalues: result (ref)
        return result
    end))
end

function u136:markMutationOptimistic(a2, a3)
    -- Line: 755
    -- upvalues: isCallable (val), Object (val), invariant (val)
    -- types: self: table, a3: table
    local u11 = if not isCallable(a2) then a2 else a2(a3.variables)
    local cache = self.cache
    local mutationId = a3.mutationId

    return (cache:recordOptimisticTransaction(
        function(a1) -- Line: 776; upvalues: self (val), Object (upval), a3 (val), u11 (ref), invariant (upval)
            local success, err = pcall(function()
                -- Line: 777
                -- upvalues: self (upval), Object (upval), a3 (upval), u11 (upval), a1 (val)
                self:markMutationResult(
                    Object.assign(
                        {},
                        a3,
                        {result = {data = u11}}
                    ),
                    a1
                )
            end)

            if not success then
                invariant.error(err)
            end
        end,
        mutationId
    ))
end

function u136:fetchQuery(a2, a3, a4) -- Line: 786; types: self: table, a2: string
    return self:fetchQueryObservable(a2, a3, a4).promise
end

function u136.getQueryStore(a1) -- Line: 794
    local u1 = {}
    a1.queries:forEach(function(a1, a2) -- Line: 796; upvalues: u1 (val)
        u1[a2] = {
            variables = a1.variables,
            networkStatus = a1.networkStatus,
            networkError = a1.networkError,
            graphQLErrors = a1.graphQLErrors,
        }
    end)

    return u1
end

function u136.resetErrors(a1, a2) -- Line: 807; upvalues: Boolean (val); types: a1: table, a2: string
    local v1 = a1.queries:get(a2)

    if Boolean.toJSBoolean(v1) then
        v1.networkError = nil
        v1.graphQLErrors = {}
    end
end

function u136:transform(a2)
    -- Line: 815
    -- upvalues: removeConnectionDirectiveFromDocument (val), Boolean (val), hasClientExports (val)
    -- upvalues: getDefaultValues (val), getOperationDefinition (val), Object (val), Array (val)
    local transformCache = self.transformCache

    if not transformCache:has(a2) then
        local v1 = self.cache:transformDocument(a2)
        local v2 = removeConnectionDirectiveFromDocument(self.cache:transformForLink(v1))
        local v3 = self.localState:clientQuery(v1)
        local v4 = if not Boolean.toJSBoolean(v2) then
            v2
        else
            self.localState:serverQuery(v2)
        local u36 = {document = v1}
        u36.hasClientExports = hasClientExports(v1)
        u36.hasForcedResolvers = self.localState:shouldForceResolvers(v1)
        u36.clientQuery = v3
        u36.serverQuery = v4
        u36.defaultVars = getDefaultValues(getOperationDefinition(v1))
        u36.asQuery = Object.assign(
            {},
            v1,
            {
                definitions = Array.map(
                    v1.definitions,
                    function(a1) -- Line: 842; upvalues: Object (upval)
                        if a1.kind == "OperationDefinition" and a1.operation ~= "query" then
                            return (Object.assign(
                                {},
                                a1,
                                {operation = "query"}
                            ))
                        end

                        return a1
                    end
                ),
            }
        )

        local function add(a1) -- Line: 851; upvalues: transformCache (val), u36 (val)
            if a1 ~= nil and not transformCache:has(a1) then
                transformCache:set(a1, u36)
            end
        end

        if a2 ~= nil and not transformCache:has(a2) then
            transformCache:set(a2, u36)
        end

        if v1 ~= nil and not transformCache:has(v1) then
            transformCache:set(v1, u36)
        end

        if v3 ~= nil and not transformCache:has(v3) then
            transformCache:set(v3, u36)
        end

        if v4 ~= nil and not transformCache:has(v4) then
            transformCache:set(v4, u36)
        end
    end

    return transformCache:get(a2)
end

function u136:getVariables(a2, a3) -- Line: 868; upvalues: Object (val)
    return Object.assign(
        {},
        self:transform(a2).defaultVars,
        a3
    )
end

function u136.watchQuery(a1, a2) -- Line: 872; upvalues: Object (val), QueryInfo (val), ObservableQuery (val)
    local v1 = Object.assign(
        {},
        a2,
        {variables = a1:getVariables(a2.query, a2.variables)}
    )

    if typeof(v1.notifyOnNetworkStatusChange) == "nil" then
        v1.notifyOnNetworkStatusChange = false
    end

    local v2 = QueryInfo.new(a1.cache)
    local v3 = ObservableQuery.new({queryManager = a1, queryInfo = v2, options = v1})

    a1.queries:set(v3.queryId, v2)
    v2:init({document = v1.query, observableQuery = v3, variables = v1.variables})

    return v3
end

function u136.query(a1, a2, a3)
    -- Line: 900
    -- upvalues: invariant (val), Boolean (val)
    -- types: a1: table, a3: string?
    if a3 == nil then
        a3 = a1:generateQueryId()
    end

    invariant(a2.query, "query option is required. You must specify your GraphQL document in the query option.")
    invariant(a2.query.kind == "Document", "You must wrap the query string in a \"gql\" tag.")
    invariant(not Boolean.toJSBoolean(a2.returnPartialData), "returnPartialData option only supported on watchQuery.")
    invariant(not Boolean.toJSBoolean(a2.pollInterval), "pollInterval option only supported on watchQuery.")

    return (((a1:fetchQuery(a3, a2)):andThen(function(a1_2) -- Line: 927; upvalues: a1 (val), a3 (ref)
        a1:stopQuery(a3)
        return a1_2
    end)):catch(function(a1_2) -- Line: 931; upvalues: a1 (val), a3 (ref)
        a1:stopQuery(a3)
        error(a1_2)
    end))
end

function u136:generateQueryId() -- Line: 937
    local queryIdCounter = self.queryIdCounter
    self.queryIdCounter = self.queryIdCounter + 1

    return (tostring(queryIdCounter))
end

function u136:generateRequestId() -- Line: 944
    local requestIdCounter = self.requestIdCounter
    self.requestIdCounter = self.requestIdCounter + 1

    return requestIdCounter
end

function u136:generateMutationId() -- Line: 951
    local mutationIdCounter = self.mutationIdCounter
    self.mutationIdCounter = self.mutationIdCounter + 1

    return (tostring(mutationIdCounter))
end

function u136.stopQueryInStore(a1, a2) -- Line: 958; types: a1: table, a2: string
    a1:stopQueryInStoreNoBroadcast(a2)
    a1:broadcastQueries()
end

function u136:stopQueryInStoreNoBroadcast(a2) -- Line: 963; upvalues: Boolean (val); types: self: table, a2: string
    local v1 = self.queries:get(a2)

    if Boolean.toJSBoolean(v1) then
        v1:stop()
    end
end

function u136:clearStore() -- Line: 970; upvalues: InvariantError (val), Boolean (val), NetworkStatus (val)
    self:cancelPendingFetches((InvariantError.new("Store reset while query was in flight (not completed in link chain)")))

    self.queries:forEach(function(a1, a2) -- Line: 978; upvalues: Boolean (upval), NetworkStatus (upval)
        if Boolean.toJSBoolean(a1.observableQuery) then
            a1.networkStatus = NetworkStatus.loading
            return
        end

        a1:stop()
    end)

    if Boolean.toJSBoolean(self.mutationStore) then
        self.mutationStore = {}
    end

    return self.cache:reset()
end

function u136.resetStore(a1) -- Line: 996
    return (a1:clearStore()):andThen(function() -- Line: 1003; upvalues: a1 (val)
        return a1:reFetchObservableQueries()
    end)
end

function u136:getObservableQueries(a2)
    -- Line: 1008
    -- upvalues: Map (val), Set (val), Array (val), isDocumentNode (val), isNonNullObject (val), Boolean (val)
    -- upvalues: makeUniqueId (val), ObservableQuery (val), Object (val), invariant (val), HttpService (val)
    if a2 == nil then
        a2 = "active"
    end

    local u6 = Map.new(nil)
    local u10 = Map.new(nil)
    local u13 = Set.new()

    if Array.isArray(a2) then
        Array.forEach(
            a2,
            function(a1)
                -- Line: 1023
                -- upvalues: u10 (val), isDocumentNode (upval), self (val), isNonNullObject (upval), Boolean (upval)
                -- upvalues: u13 (val)
                if typeof(a1) == "string" then
                    u10:set(a1, false)
                    return
                end

                if isDocumentNode(a1) then
                    u10:set((self:transform(a1)).document, false)
                    return
                end

                if isNonNullObject(a1) and Boolean.toJSBoolean(a1.query) then
                    u13:add(a1)
                end
            end
        )
    end

    self.queries:forEach(function(a1, a2_2) -- Line: 1034; upvalues: Boolean (upval), a2 (ref), u6 (val), u10 (val)
        local observableQuery = a1.observableQuery
        local document = a1.document

        if not Boolean.toJSBoolean(observableQuery) then
            return
        end

        if a2 == "all" then
            u6:set(a2_2, observableQuery)
            return
        end

        local queryName = observableQuery.queryName

        if observableQuery.options.fetchPolicy ~= "standby" and observableQuery:hasObservers() then
            if a2 == "active" then
                u6:set(a2_2, observableQuery)

                if Boolean.toJSBoolean(queryName) then
                    u10:set(queryName, true)
                end

                if Boolean.toJSBoolean(document) then
                    u10:set(document, true)
                end
            elseif not Boolean.toJSBoolean(queryName) then
                if Boolean.toJSBoolean(document) and u10:has(document) then
                    u6:set(a2_2, observableQuery)

                    if Boolean.toJSBoolean(queryName) then
                        u10:set(queryName, true)
                    end

                    if Boolean.toJSBoolean(document) then
                        u10:set(document, true)
                    end
                end
            elseif u10:has(queryName) or Boolean.toJSBoolean(document) and u10:has(document) then
                u6:set(a2_2, observableQuery)

                if Boolean.toJSBoolean(queryName) then
                    u10:set(queryName, true)
                end

                if Boolean.toJSBoolean(document) then
                    u10:set(document, true)
                end
            end
        end
    end)

    if Boolean.toJSBoolean(u13.size) then
        local legacyOneTimeQuery, v1, v2

        for i, j in u13 do
            legacyOneTimeQuery = makeUniqueId("legacyOneTimeQuery")
            v1 = (self:getQuery(legacyOneTimeQuery)):init({document = j.query, variables = j.variables})
            v2 = ObservableQuery.new({
                queryManager = self,
                queryInfo = v1,
                options = Object.assign(
                    {},
                    j,
                    {fetchPolicy = "network-only"}
                ),
            })

            v1:setObservableQuery(v2)
            u6:set(legacyOneTimeQuery, v2)
        end
    end

    if _G.__DEV__ and Boolean.toJSBoolean(u10.size) then
        u10:forEach(function(a1, a2) -- Line: 1086; upvalues: invariant (upval), HttpService (upval)
            if not a1 then
                local warn = invariant.warn
                local v1 = HttpService:JSONEncode(a2)

                warn(("Unknown query %s%s requested in refetchQueries options.include array"):format(if typeof(a2) ~= "string" then "" else "named ", v1))
            end
        end)
    end

    return u6
end

function u136:reFetchObservableQueries(a2)
    -- Line: 1101
    -- upvalues: Boolean (val), Promise (val), Array (val), toJSBoolean (val)
    -- types: self: table, a2: boolean?
    if a2 == nil then
        a2 = false
    end

    local u3 = {}
    ;(self:getObservableQueries(if not Boolean.toJSBoolean(a2) then "active" else "all")):forEach(function(a1, a2_2)
        -- Line: 1109
        -- upvalues: Boolean (upval), a2 (ref), u3 (val), self (val)
        local fetchPolicy = a1.options.fetchPolicy
        a1:resetLastResults()

        if Boolean.toJSBoolean(a2) or fetchPolicy ~= "standby" and fetchPolicy ~= "cache-only" then
            table.insert(u3, (a1:refetch()))
        end

        ;(self:getQuery(a2_2)):setDiff(nil)
    end)

    self:broadcastQueries()

    return (Promise.all((Array.filter(u3, toJSBoolean))))
end

function u136:setObservableQuery(a2) -- Line: 1124
    (self:getQuery(a2.queryId)):setObservableQuery(a2)
end

function u136.startGraphQLSubscription(a1, a2)
    -- Line: 1128
    -- upvalues: shouldWriteResult (val), graphQLResultHasError (val), ApolloError (val), Observable (val)
    local query = a2.query
    local fetchPolicy = a2.fetchPolicy
    local errorPolicy = a2.errorPolicy
    local variables = a2.variables
    local context = a2.context

    if a2.context == nil then
        context = {}
    end

    local document = a1:transform(query).document
    local v1 = a1:getVariables(document, variables)

    local function makeObservable(a1_2)
        -- Line: 1140
        -- upvalues: a1 (val), document (ref), context (ref), fetchPolicy (val), shouldWriteResult (upval)
        -- upvalues: errorPolicy (val), graphQLResultHasError (upval), ApolloError (upval)
        return (a1:getObservableFromLink(document, context, a1_2)):map(function(a1_3)
            -- Line: 1141
            -- upvalues: fetchPolicy (upval), shouldWriteResult (upval), errorPolicy (upval), a1 (upval)
            -- upvalues: document (upval), a1_2 (val), graphQLResultHasError (upval), ApolloError (upval)
            if fetchPolicy ~= "no-cache" then
                if shouldWriteResult(a1_3, errorPolicy) then
                    a1.cache:write({
                        dataId = "ROOT_SUBSCRIPTION",
                        query = document,
                        result = a1_3.data,
                        variables = a1_2,
                    })
                end

                a1:broadcastQueries()
            end

            if graphQLResultHasError(a1_3) then
                error(
                    ApolloError.new({graphQLErrors = a1_3.errors})
                )
            end

            return a1_3
        end)
    end

    local v2 = document

    if not a1:transform(v2).hasClientExports then
        return (makeObservable(v1))
    end

    local v3 = context
    local u42 = (a1.localState:addExportedVariables(document, v1, v3)):andThen(makeObservable)

    return (Observable.new(function(a1) -- Line: 1171; upvalues: u42 (val)
        local u1 = nil
        local error_2 = a1.error

        u42:andThen(
            function(a1_2) -- Line: 1173; upvalues: u1 (ref), a1 (val)
                u1 = a1_2:subscribe(a1)
                return u1
            end,
            error_2
        )

        return function() -- Line: 1177; upvalues: u1 (ref)
            if u1 ~= nil then
                return u1:unsubscribe()
            end

            return u1
        end
    end))
end

function u136:stopQuery(a2) -- Line: 1190; types: self: table, a2: string
    self:stopQueryNoBroadcast(a2)
    self:broadcastQueries()
end

function u136:stopQueryNoBroadcast(a2) -- Line: 1195; types: self: table, a2: string
    self:stopQueryInStoreNoBroadcast(a2)
    self:removeQuery(a2)
end

function u136:removeQuery(a2) -- Line: 1200; types: self: table, a2: string
    self.fetchCancelFns:delete(a2)
    self:getQuery(a2):stop()
    self.queries:delete(a2)
end

function u136:broadcastQueries() -- Line: 1211; upvalues: Boolean (val)
    if Boolean.toJSBoolean(self.onBroadcast) then
        self:onBroadcast()
    end

    self.queries:forEach(function(a1, a2) -- Line: 1216
        return a1:notify()
    end)
end

function u136.getLocalState(a1) -- Line: 1221
    return a1.localState
end

function u136:getObservableFromLink(a2, a3, a4, a5)
    -- Line: 1225
    -- upvalues: Boolean (val), getOperationName (val), Object (val), Map (val), canonicalStringify (val), Concast (val)
    -- upvalues: execute (val), Observable (val), toJSBoolean (val), asyncMap (val)
    -- types: self: table, a5: boolean?
    local context, v1

    if a5 == nil then
        a5 = if not Boolean.toJSBoolean(a3) then
            self.queryDeduplication
        else
            if a3.queryDeduplication == nil then
                self.queryDeduplication
            else
                a3.queryDeduplication
    end

    local serverQuery = self:transform(a2).serverQuery

    if not Boolean.toJSBoolean(serverQuery) then
        v1 = Concast.new({Observable.of({data = {}})})
        context = self:prepareContext(a3)
    else
        local inFlightLinkObservables = self.inFlightLinkObservables
        local link = self.link
        local v2 = {query = serverQuery, variables = a4}
        local v3 = Boolean.toJSBoolean(getOperationName(serverQuery))
            and getOperationName(serverQuery)
            or nil
        v2.operationName = v3
        v2.context = self:prepareContext(
            (Object.assign(
                {},
                a3,
                {forceFetch = not a5}
            ))
        )
        context = v2.context

        if not a5 then
            v1 = Concast.new({(execute(link, v2))})
        else
            local u77
            v3 = inFlightLinkObservables:get(serverQuery)

            if not Boolean.toJSBoolean(v3) then
                u77 = Map.new(nil)
            else
                u77 = v3

                if not u77 then
                    u77 = Map.new(nil)
                end
            end

            inFlightLinkObservables:set(serverQuery, u77)

            local u94 = canonicalStringify(a4)
            v1 = u77:get(u94)

            if not Boolean.toJSBoolean(v1) then
                local v4 = Concast.new({(execute(link, v2))})
                u77:set(u94, v4)

                v4:cleanup(function()
                    -- Line: 1277
                    -- upvalues: Boolean (upval), u77 (val), u94 (val), inFlightLinkObservables (val), serverQuery (val)
                    if Boolean.toJSBoolean(u77:delete(u94)) and u77.size < 1 then
                        inFlightLinkObservables:delete(serverQuery)
                    end
                end)
            end
        end
    end

    local clientQuery = self:transform(a2).clientQuery

    if toJSBoolean(clientQuery) then
        v1 = asyncMap(
            v1,
            function(a1) -- Line: 1298; upvalues: self (val), clientQuery (val), context (ref), a4 (val)
                return self.localState:runResolvers({document = clientQuery, remoteResult = a1, context = context, variables = a4})
            end
        )
    end

    return v1
end

function u136:getResultsFromLink(a2, a3, a4)
    -- Line: 1311
    -- upvalues: asyncMap (val), isNonEmptyArray (val), ApolloError (val), Boolean (val), NetworkStatus (val)
    -- upvalues: isApolloError (val)
    a2.lastRequestId = self:generateRequestId()
    local lastRequestId = a2.lastRequestId

    return asyncMap(
        self:getObservableFromLink(a2.document, a4.context, a4.variables),
        function(a1)
            -- Line: 1321
            -- upvalues: isNonEmptyArray (upval), lastRequestId (val), a2 (val), a4 (val), ApolloError (upval), a3 (val)
            -- upvalues: Boolean (upval), NetworkStatus (upval)
            local v1 = isNonEmptyArray(a1.errors)

            if a2.lastRequestId <= lastRequestId then
                if v1 and a4.errorPolicy == "none" then
                    error(
                        a2:markError(
                            (ApolloError.new({graphQLErrors = a1.errors}))
                        )
                    )
                end

                a2:markResult(a1, a4, a3)
                a2:markReady()
            end

            local v2 = {loading = false, data = a1.data}
            local networkStatus = Boolean.toJSBoolean(a2.networkStatus) and a2.networkStatus
                or NetworkStatus.ready
            v2.networkStatus = networkStatus

            if v1 and a4.errorPolicy ~= "ignore" then
                v2.errors = a1.errors
            end

            return v2
        end,
        function(a1)
            -- Line: 1350
            -- upvalues: isApolloError (upval), ApolloError (upval), lastRequestId (val), a2 (val)
            local v1 = if not isApolloError(a1) then ApolloError.new({networkError = a1}) else a1

            if a2.lastRequestId <= lastRequestId then
                a2:markError(v1)
            end

            error(v1)
        end
    )
end

function u136:fetchQueryObservable(a2, a3, a4)
    -- Line: 1368
    -- upvalues: NetworkStatus (val), Object (val), Promise (val), Concast (val), applyNextFetchPolicy (val)
    -- types: self: table, a2: string
    if a4 == nil then
        a4 = NetworkStatus.loading
    end

    local document = self:transform(a3.query).document
    local v1 = self:getVariables(document, a3.variables)
    local u22 = self:getQuery(a2)
    local fetchPolicy = a3.fetchPolicy
    local errorPolicy = a3.errorPolicy
    local returnPartialData = a3.returnPartialData
    local notifyOnNetworkStatusChange = a3.notifyOnNetworkStatusChange
    local context = a3.context

    if fetchPolicy == nil then
        fetchPolicy = "cache-first"
    end

    if errorPolicy == nil then
        errorPolicy = "none"
    end

    if returnPartialData == nil then
        returnPartialData = false
    end

    if notifyOnNetworkStatusChange == nil then
        notifyOnNetworkStatusChange = false
    end

    if context == nil then
        context = {}
    end

    local u78 = Object.assign(
        {},
        a3,
        {
            query = document,
            variables = v1,
            fetchPolicy = fetchPolicy,
            errorPolicy = errorPolicy,
            returnPartialData = returnPartialData,
            notifyOnNetworkStatusChange = notifyOnNetworkStatusChange,
            context = context,
        }
    )

    local function fromVariables(a1) -- Line: 1417; upvalues: u78 (val), self (val), u22 (val), a4 (ref)
        u78.variables = a1
        return self:fetchQueryByPolicy(u22, u78, a4)
    end

    local u96 = nil

    self.fetchCancelFns:set(
        a2,
        function(a1) -- Line: 1430; upvalues: Promise (upval), u96 (ref)
            (Promise.delay(0)):andThen(function() -- Line: 1433; upvalues: u96 (upval), a1 (val)
                return u96:cancel(a1)
            end)
        end
    )

    u96 = Concast.new(
        (function() -- Line: 1441; upvalues: self (val), u78 (val), fromVariables (val)
            if self:transform(u78.query).hasClientExports then
                return (self.localState:addExportedVariables(u78.query, u78.variables, u78.context)):andThen(fromVariables)
            end

            return fromVariables(u78.variables)
        end)()
    )
    u96:cleanup(function() -- Line: 1458; upvalues: self (val), a2 (val), applyNextFetchPolicy (upval), a3 (val)
        self.fetchCancelFns:delete(a2)
        applyNextFetchPolicy(a3)
    end)

    return u96
end

function u136:refetchQueries(a2)
    -- Line: 1466
    -- upvalues: Boolean (val), makeUniqueId (val), Map (val), instanceof (val), QueryInfo (val)
    local updateCache = a2.updateCache
    local include = a2.include
    local optimistic = a2.optimistic
    local removeOptimistic = a2.removeOptimistic
    local onQueryUpdated = a2.onQueryUpdated

    if optimistic == nil then
        optimistic = false
    end

    if removeOptimistic == nil then
        removeOptimistic = if not Boolean.toJSBoolean(optimistic) then
            nil
        else
            makeUniqueId("refetchQueries")
    end

    local u22 = Map.new(nil)

    if Boolean.toJSBoolean(include) then
        (self:getObservableQueries(include)):forEach(function(a1, a2) -- Line: 1490; upvalues: u22 (val), self (val)
            u22:set(
                a2,
                {oq = a1, lastDiff = self:getQuery(a2):getDiff()}
            )
        end)
    end

    local u42 = Map.new(nil)

    if Boolean.toJSBoolean(updateCache) then
        local cache = self.cache
        local v1 = {update = updateCache}
        v1.optimistic = if not optimistic then
            false
        else
            if not Boolean.toJSBoolean(removeOptimistic) then false else removeOptimistic
        v1.removeOptimistic = removeOptimistic

        function v1.onWatchUpdated(a1, a2_2, a3, a4)
            -- Line: 1545
            -- upvalues: instanceof (upval), QueryInfo (upval), Boolean (upval), onQueryUpdated (val), u22 (val)
            -- upvalues: a2 (val), u42 (val)
            local observableQuery = if not instanceof(a2_2.watcher, QueryInfo) then
                instanceof(a2_2.watcher, QueryInfo)
            else
                a2_2.watcher.observableQuery

            if Boolean.toJSBoolean(observableQuery) then
                if onQueryUpdated then
                    u22:delete(observableQuery.queryId)

                    local v1 = onQueryUpdated(a2, observableQuery, a3, a4)

                    if v1 == true then
                        v1 = observableQuery:refetch()
                    end

                    if v1 ~= false then
                        u42:set(observableQuery, v1)
                    end

                    return false
                end

                if onQueryUpdated then
                    u22:set(
                        observableQuery.queryId,
                        {oq = observableQuery, lastDiff = a4, diff = a3}
                    )
                end
            end

            return nil
        end

        cache:batch(v1)
    end

    if Boolean.toJSBoolean(u22.size) then
        u22:forEach(function(a1, a2_2)
            -- Line: 1593
            -- upvalues: onQueryUpdated (val), a2 (val), u42 (val), self (val)
            -- types: a1: table, a2_2: string
            local oq = a1.oq
            local lastDiff = a1.lastDiff
            local diff = a1.diff
            local v1 = nil

            if onQueryUpdated ~= nil then
                if diff == nil then
                    local queryInfo = oq.queryInfo
                    queryInfo:reset()

                    diff = queryInfo:getDiff()
                end

                v1 = onQueryUpdated(a2, oq, diff, lastDiff)
            end

            if onQueryUpdated == nil or v1 == true then
                v1 = oq:refetch()
            end

            if v1 ~= false then
                u42:set(oq, v1)
            end

            local v2 = string.find(a2_2, "legacyOneTimeQuery")

            if v2 ~= nil and v2 >= 1 then
                self:stopQueryNoBroadcast(a2_2)
            end
        end)
    end

    if Boolean.toJSBoolean(removeOptimistic) then
        self.cache:removeOptimistic(removeOptimistic)
    end

    return u42
end

function u136.fetchQueryByPolicy(a1, a2, a3, a4)
    -- Line: 1653
    -- upvalues: Boolean (val), NetworkStatus (val), isNonEmptyArray (val), equal (val), invariant (val), Array (val)
    -- upvalues: Observable (val), Object (val), isNetworkRequestInFlight (val), CacheWriteBehavior (val)
    local v1
    local query = a3.query
    local variables = a3.variables
    local fetchPolicy = a3.fetchPolicy
    local refetchWritePolicy = a3.refetchWritePolicy
    local errorPolicy = a3.errorPolicy
    local returnPartialData = a3.returnPartialData
    local context = a3.context
    local notifyOnNetworkStatusChange = a3.notifyOnNetworkStatusChange
    local networkStatus = a2.networkStatus

    a2:init({document = query, variables = variables, networkStatus = a4})

    local function readCache() -- Line: 1679; upvalues: a2 (val), variables (val)
        return a2:getDiff(variables)
    end

    local function resultsFromCache(a1_2, a2_2)
        -- Line: 1683
        -- upvalues: Boolean (upval), a2 (val), NetworkStatus (upval), isNonEmptyArray (upval), equal (upval)
        -- upvalues: returnPartialData (val), invariant (upval), Array (upval), Observable (upval), Object (upval)
        -- upvalues: isNetworkRequestInFlight (upval), a1 (val), query (val), context (val), variables (val)
        if a2_2 == nil then
            a2_2 = Boolean.toJSBoolean(a2.networkStatus) and a2.networkStatus
                or NetworkStatus.loading
        end

        local result = a1_2.result

        if _G.__DEV__
            and a1_2.missing ~= nil
            and isNonEmptyArray(a1_2.missing)
            and not equal(
                result,
                {}
            )
            and not Boolean.toJSBoolean(returnPartialData) then
            invariant.debug(
                ("Missing cache result fields: %s"):format(
                    (Array.join(
                        Array.map(
                            a1_2.missing,
                            function(a1) -- Line: 1701; upvalues: Array (upval)
                                return Array.join(a1.path, ".")
                            end
                        ),
                        ", "
                    ))
                ),
                a1_2.missing
            )
        end

        local function fromData(a1)
            -- Line: 1710
            -- upvalues: Observable (upval), Object (upval), isNetworkRequestInFlight (upval), a2_2 (ref)
            -- upvalues: Boolean (upval), a1_2 (val)
            return Observable.of(
                (Object.assign(
                    {},
                    {
                        data = a1,
                        loading = isNetworkRequestInFlight(a2_2),
                        networkStatus = a2_2,
                    },
                    if not Boolean.toJSBoolean(a1_2.complete) then {partial = true} else nil
                ))
            )
        end

        if Boolean.toJSBoolean(result) and a1:transform(query).hasForcedResolvers then
            return ((a1.localState:runResolvers({
                onlyRunForcedResolvers = true,
                document = query,
                remoteResult = {data = result},
                context = context,
                variables = variables,
            })):andThen(function(a1) -- Line: 1737; upvalues: fromData (val), Boolean (upval)
                return fromData(Boolean.toJSBoolean(a1.data) and a1.data or nil)
            end))
        end

        return (fromData(result))
    end

    local FORBID = if fetchPolicy ~= "no-cache" then
        if a4 ~= NetworkStatus.refetch then
            CacheWriteBehavior.MERGE
        else
            if refetchWritePolicy == "merge" then
                CacheWriteBehavior.MERGE
            else
                CacheWriteBehavior.OVERWRITE
    else
        CacheWriteBehavior.FORBID

    local function resultsFromLink()
        -- Line: 1758
        -- upvalues: a1 (val), a2 (val), FORBID (ref), variables (val), context (val), fetchPolicy (val)
        -- upvalues: errorPolicy (val)
        return a1:getResultsFromLink(
            a2,
            FORBID,
            {
                variables = variables,
                context = context,
                fetchPolicy = fetchPolicy,
                errorPolicy = errorPolicy,
            }
        )
    end

    local v2 = notifyOnNetworkStatusChange

    if v2 then
        v2 = false

        if typeof(networkStatus) == "number" then
            v2 = false

            if networkStatus ~= a4 then
                v2 = isNetworkRequestInFlight(a4)
            end
        end
    end

    if fetchPolicy == "cache-first" then
        v1 = a2:getDiff(variables)

        if Boolean.toJSBoolean(v1.complete) then
            return {resultsFromCache(v1, a2:markReady())}
        end

        if not Boolean.toJSBoolean(returnPartialData) and not Boolean.toJSBoolean(v2) then
            return {resultsFromLink()}
        end

        return {resultsFromCache(v1), (resultsFromLink())}
    end

    if fetchPolicy == "cache-and-network" then
        v1 = a2:getDiff(variables)

        if not Boolean.toJSBoolean(v1.complete)
            and not Boolean.toJSBoolean(returnPartialData)
            and not Boolean.toJSBoolean(v2) then
            return {resultsFromLink()}
        end

        return {resultsFromCache(v1), (resultsFromLink())}
    end

    if fetchPolicy == "cache-only" then
        return {(resultsFromCache(a2:getDiff(variables), a2:markReady()))}
    end

    if fetchPolicy == "network-only" then
        if Boolean.toJSBoolean(v2) then
            return {resultsFromCache(readCache()), (resultsFromLink())}
        end

        return {resultsFromLink()}
    end

    if fetchPolicy == "no-cache" then
        if Boolean.toJSBoolean(v2) then
            return {resultsFromCache(a2:getDiff()), (resultsFromLink())}
        end

        return {resultsFromLink()}
    end

    if fetchPolicy == "standby" then
        return {}
    end

    v1 = a2:getDiff(variables)

    if Boolean.toJSBoolean(v1.complete) then
        return {resultsFromCache(v1, a2:markReady())}
    end

    if not Boolean.toJSBoolean(returnPartialData) and not Boolean.toJSBoolean(v2) then
        return {resultsFromLink()}
    end

    return {resultsFromCache(v1), (resultsFromLink())}
end

function u136:getQuery(a2) -- Line: 1834; upvalues: Boolean (val), QueryInfo (val); types: self: table, a2: string
    if Boolean.toJSBoolean(a2) and not self.queries:has(a2) then
        self.queries:set(a2, (QueryInfo.new(self.cache)))
    end

    return self.queries:get(a2)
end

function u136:prepareContext(a2) -- Line: 1841; upvalues: Object (val)
    if a2 == nil then
        a2 = {}
    end

    return Object.assign(
        {},
        self.localState:prepareContext(a2),
        {clientAwareness = self.clientAwareness}
    )
end

v1.QueryManager = u136

return v1