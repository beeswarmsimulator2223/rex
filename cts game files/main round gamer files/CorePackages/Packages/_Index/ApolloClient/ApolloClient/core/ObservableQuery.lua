-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.core.ObservableQuery
-- Decompile time: 29.60 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local v1 = {}
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local Set = LuauPolyfill.Set
local setTimeout = LuauPolyfill.setTimeout
local clearTimeout = LuauPolyfill.clearTimeout
local isCallable = require(Parent_2.luaUtils.isCallable)
local Promise = require(Parent.Promise)
local invariant = require(Parent_2.jsutils.invariant).invariant
local equal = require(Parent_2.jsutils.equal)
local networkStatus = require(script.Parent.networkStatus)
local NetworkStatus = networkStatus.NetworkStatus
local isNetworkRequestInFlight = networkStatus.isNetworkRequestInFlight
local utilities = require(script.Parent.Parent.utilities)
local compact = utilities.compact
local cloneDeep = utilities.cloneDeep
local getOperationDefinition = utilities.getOperationDefinition
local Observable = utilities.Observable
local iterateObserversSafely = utilities.iterateObserversSafely
local isNonEmptyArray = utilities.isNonEmptyArray
local fixObservableSubclass = utilities.fixObservableSubclass
local ApolloError = (require(script.Parent.Parent.errors)).ApolloError

require(script.Parent.types)
require(script.Parent.watchQueryOptions_types)
require(script.Parent.QueryInfo)
require(script.Parent.ObservableQuery_types)

local defaultSubscriptionObserverErrorCallback = nil
local u77 = false
local v2 = {__index = Observable}
local u81 = setmetatable(
    {},
    v2
)

function u81.__index(a1, a2) -- Line: 89; upvalues: u81 (val)
    if a2 == "variables" then
        return a1.options.variables
    end

    if rawget(a1, a2) then
        return (rawget(a1, a2))
    end

    if rawget(u81, a2) then
        return (rawget(u81, a2))
    end

    return getmetatable(u81).__index[a2]
end

function u81.__newindex(a1, a2, a3) -- Line: 103
    if a2 == "variables" then
        error("setting getter-only property 'variables'")
    end

    rawset(a1, a2, a3)
end

function u81.new(a1)
    -- Line: 110
    -- upvalues: Observable (val), Boolean (val), defaultSubscriptionObserverErrorCallback (ref), u81 (val), Set (val)
    -- upvalues: iterateObserversSafely (val), Object (val), NetworkStatus (val), getOperationDefinition (val)
    -- types: a1: table
    local queryManager = a1.queryManager
    local queryInfo = a1.queryInfo
    local options = a1.options
    local u4 = nil
    local v1 = Observable.new(function(a1)
        -- Line: 120
        -- upvalues: Boolean (upval), defaultSubscriptionObserverErrorCallback (upval), u4 (ref)
        xpcall(
            function()
                -- Line: 123
                -- upvalues: a1 (val), Boolean (upval), defaultSubscriptionObserverErrorCallback (upval)
                local _observer = a1._subscription._observer

                if Boolean.toJSBoolean(_observer)
                    and not Boolean.toJSBoolean(_observer.error) then
                    _observer.error = defaultSubscriptionObserverErrorCallback
                end
            end,
            function() -- Line: 128
            end
        )

        local v1 = not Boolean.toJSBoolean(u4.observers.size)
        u4.observers:add(a1)

        if not Boolean.toJSBoolean(u4.lastError) then
            if Boolean.toJSBoolean(u4.lastResult) and Boolean.toJSBoolean(a1.next) then
                a1:next(u4.lastResult)
            end
        elseif Boolean.toJSBoolean(a1.error) then
            a1:error(u4.lastError)
        end

        if v1 then
            u4:reobserve():catch(function() -- Line: 151
            end)
        end

        return function() -- Line: 154; upvalues: u4 (upval), a1 (val), Boolean (upval)
            if u4.observers:delete(a1) and not Boolean.toJSBoolean(u4.observers.size) then
                u4:tearDownQuery()
            end
        end
    end)
    u4 = setmetatable(v1, u81)
    u4.observers = Set.new()
    u4.subscriptions = Set.new()
    local v2 = {
        next = function(a1, a2) -- Line: 167; upvalues: Boolean (upval), u4 (ref), iterateObserversSafely (upval)
            if Boolean.toJSBoolean(u4.lastError) or u4:isDifferentFromLastResult(a2) then
                u4:updateLastResult(a2)
                iterateObserversSafely(u4.observers, "next", a2)
            end
        end,
        error = function(a1, a2)
            -- Line: 173
            -- upvalues: u4 (ref), Object (upval), NetworkStatus (upval), iterateObserversSafely (upval)
            u4:updateLastResult(
                (Object.assign(
                    {},
                    u4.lastResult,
                    {
                        error = a2,
                        errors = a2.graphQLErrors,
                        networkStatus = NetworkStatus.error,
                        loading = false,
                    }
                ))
            )

            u4.lastError = a2
            iterateObserversSafely(u4.observers, "error", u4.lastError)
        end,
    }
    u4.observer = v2
    u4.isTornDown = false
    u4.options = options
    u4.queryId = queryManager:generateQueryId()
    v2 = getOperationDefinition(options.query)

    if not Boolean.toJSBoolean(v2) then
        u4.queryName = v2
    elseif Boolean.toJSBoolean(v2.name) then
        u4.queryName = v2.name.value
    else
        u4.queryName = v2.name
    end

    local fetchPolicy = Boolean.toJSBoolean(options.fetchPolicy) and options.fetchPolicy
        or "cache-first"
    u4.initialFetchPolicy = fetchPolicy
    u4.queryManager = queryManager
    u4.queryInfo = queryInfo

    return u4
end

function u81.result(a1) -- Line: 215; upvalues: Promise (val), Boolean (val), setTimeout (val)
    return Promise.new(function(a1_2, a2) -- Line: 216; upvalues: a1 (val), Boolean (upval), setTimeout (upval)
        local u2 = nil
        local u3 = nil
        u3 = {
            next = function(a1_3, a2)
                -- Line: 225
                -- upvalues: a1_2 (val), a1 (upval), u3 (ref), Boolean (upval), setTimeout (upval), u2 (ref)
                a1_2(a2)

                local v1 = u3
                a1.observers:delete(v1)

                if not Boolean.toJSBoolean(a1.observers.size) then
                    a1.queryManager:removeQuery(a1.queryId)
                end

                setTimeout(
                    function() -- Line: 242; upvalues: u2 (upval)
                        u2:unsubscribe()
                    end,
                    0
                )
            end,
            error = function(a1, a2_2) -- Line: 246; upvalues: a2 (val)
                a2(a2_2)
            end,
        }
        u2 = (a1:subscribe(u3))
    end)
end

function u81:getCurrentResult(a2)
    -- Line: 255
    -- upvalues: Boolean (val), NetworkStatus (val), Object (val), isNetworkRequestInFlight (val), ApolloError (val)
    -- types: self: table, a2: boolean?
    if a2 == nil then
        a2 = true
    end

    local lastResult = self.lastResult
    local fetchPolicy = if self.options.fetchPolicy ~= nil then
        self.options.fetchPolicy
    else
        "cache-first"
    local networkStatus = if not Boolean.toJSBoolean(self.queryInfo.networkStatus) then
        if not Boolean.toJSBoolean(lastResult) then
            NetworkStatus.ready
        else
            if not Boolean.toJSBoolean(lastResult.networkStatus) then
                NetworkStatus.ready
            else
                lastResult.networkStatus
    else
        self.queryInfo.networkStatus
    local v1 = Object.assign(
        {},
        lastResult,
        {loading = isNetworkRequestInFlight(networkStatus), networkStatus = networkStatus}
    )

    if not self.queryManager:transform(self.options.query).hasForcedResolvers then
        local v2 = self.queryInfo:getDiff()

        if Boolean.toJSBoolean(v2.complete) then
            v1.data = v2.result
        elseif not Boolean.toJSBoolean(self.options.returnPartialData) then
            v1.data = nil
        else
            v1.data = v2.result
        end

        if Boolean.toJSBoolean(v2.complete) then
            if v1.networkStatus == NetworkStatus.loading then
                if fetchPolicy == "cache-first" or fetchPolicy == "cache-only" then
                    v1.networkStatus = NetworkStatus.ready
                    v1.loading = false
                end
            end

            v1.partial = nil
        elseif fetchPolicy ~= "no-cache" then
            v1.partial = true
        end

        if not Boolean.toJSBoolean(v2.complete)
            and not Boolean.toJSBoolean(self.options.partialRefetch)
            and not Boolean.toJSBoolean(v1.loading)
            and not Boolean.toJSBoolean(v1.data)
            and not Boolean.toJSBoolean(v1.error) then
            v1.error = ApolloError.new({clientErrors = v2.missing})
        end
    end

    if a2 then
        self:updateLastResult(v1)
    end

    return v1
end

function u81:isDifferentFromLastResult(a2) -- Line: 335; upvalues: equal (val)
    return not equal(self.lastResultSnapshot, a2)
end

function u81.getLastResult(a1) -- Line: 341
    return a1.lastResult
end

function u81.getLastError(a1) -- Line: 345
    return a1.lastError
end

function u81.resetLastResults(a1) -- Line: 349
    a1.lastResult = nil
    a1.lastResultSnapshot = nil
    a1.lastError = nil
    a1.isTornDown = false
end

function u81.resetQueryStoreErrors(a1) -- Line: 356
    a1.queryManager:resetErrors(a1.queryId)
end

function u81.refetch(a1, a2) -- Line: 367; upvalues: Boolean (val), equal (val), Object (val), NetworkStatus (val)
    local v1 = {pollInterval = 0}
    local fetchPolicy = a1.options.fetchPolicy

    if fetchPolicy == "no-cache" then
        v1.fetchPolicy = "no-cache"
    elseif fetchPolicy ~= "cache-and-network" then
        v1.fetchPolicy = "network-only"
    end

    if Boolean.toJSBoolean(a2) and not equal(a1.options.variables, a2) then
        a1.options.variables = Object.assign(
            {},
            a1.options.variables,
            a2
        )
        v1.variables = a1.options.variables
    end

    a1.queryInfo:resetLastWrite()

    return a1:reobserve(v1, NetworkStatus.refetch)
end

function u81.fetchMore(a1, a2)
    -- Line: 393
    -- upvalues: Object (val), Boolean (val), NetworkStatus (val), u77 (ref), invariant (val)
    local u28 = Object.assign(
        {},
        if not Boolean.toJSBoolean(a2.query) then
            Object.assign(
                {},
                a1.options,
                a2,
                {
                    variables = Object.assign(
                        {},
                        a1.options.variables,
                        a2.variables
                    ),
                }
            )
        else
            a2,
        {fetchPolicy = "no-cache"}
    )
    local u33 = a1.queryManager:generateQueryId()

    if Boolean.toJSBoolean(u28.notifyOnNetworkStatusChange) then
        a1.queryInfo.networkStatus = NetworkStatus.fetchMore
        a1:observe()
    end

    return (((a1.queryManager:fetchQuery(u33, u28, NetworkStatus.fetchMore)):andThen(function(a1_2)
        -- Line: 431
        -- upvalues: a2 (val), Boolean (upval), u77 (upval), invariant (upval), a1 (val), u28 (val)
        local data = a1_2.data
        local updateQuery = a2.updateQuery

        if not Boolean.toJSBoolean(updateQuery) then
            a1.queryManager.cache:writeQuery({query = u28.query, variables = u28.variables, data = data})
            return a1_2
        end

        if _G.__DEV__ then
            if not u77 or not _G.__WARNED_ABOUT_OBSERVABLE_QUERY_UPDATE_QUERY__ then
                invariant.warn("The updateQuery callback for fetchMore is deprecated, and will be removed\nin the next major version of Apollo Client.\n\nPlease convert updateQuery functions to field policies with appropriate\nread and merge functions, or use/adapt a helper function (such as\nconcatPagination, offsetLimitPagination, or relayStylePagination) from\n@apollo/client/utilities.\n\nThe field policy system handles pagination more effectively than a\nhand-written updateQuery function, and you only need to define the policy\nonce, rather than every time you call fetchMore.")

                u77 = true
                _G.__WARNED_ABOUT_OBSERVABLE_QUERY_UPDATE_QUERY__ = u77
            end
        end

        a1:updateQuery(function(a1) -- Line: 456; upvalues: updateQuery (val), a2 (upval), data (val), u28 (upval)
            return updateQuery(
                a2,
                a1,
                {fetchMoreResult = data, variables = u28.variables}
            )
        end)

        return a1_2
    end)):andThen(function(a1_2) -- Line: 479; upvalues: a1 (val), u33 (val)
        a1.queryManager:stopQuery(u33)
        a1:reobserve()

        return a1_2
    end)):catch(function(a1_2) -- Line: 484; upvalues: a1 (val), u33 (val)
        a1.queryManager:stopQuery(u33)
        a1:reobserve()
        error(a1_2)
    end)
end

function u81.subscribeToMore(a1, a2) -- Line: 494; upvalues: Boolean (val), invariant (val)
    local u15 = (a1.queryManager:startGraphQLSubscription({query = a2.document, variables = a2.variables, context = a2.context})):subscribe({
        next = function(a1_2, a2_2) -- Line: 508; upvalues: a2 (val), Boolean (upval), a1 (val); types: a2_2: table
            local updateQuery = a2.updateQuery

            if Boolean.toJSBoolean(updateQuery) then
                a1:updateQuery(function(a1, a2) -- Line: 511; upvalues: updateQuery (val), a2_2 (val)
                    return updateQuery(
                        a1,
                        {subscriptionData = a2_2, variables = a2.variables}
                    )
                end)
            end
        end,
        error = function(a1, a2_2) -- Line: 520; upvalues: Boolean (upval), a2 (val), invariant (upval)
            if Boolean.toJSBoolean(a2.onError) then
                a2:onError(a2_2)
                return
            end

            invariant.error("Unhandled GraphQL subscription error", a2_2)
        end,
    })
    a1.subscriptions:add(u15)

    return function() -- Line: 531; upvalues: Boolean (upval), a1 (val), u15 (val)
        if Boolean.toJSBoolean(a1.subscriptions:delete(u15)) then
            u15:unsubscribe()
        end
    end
end

function u81.setOptions(a1, a2) -- Line: 538
    return a1:reobserve(a2)
end

function u81.setVariables(a1, a2)
    -- Line: 564
    -- upvalues: equal (val), Boolean (val), Promise (val), NetworkStatus (val)
    if equal(a1.variables, a2) then
        if Boolean.toJSBoolean(a1.observers.size) then
            return a1:result()
        end

        return Promise.resolve()
    end

    a1.options.variables = a2

    if not Boolean.toJSBoolean(a1.observers.size) then
        return Promise.resolve()
    end

    return a1:reobserve(
        {fetchPolicy = a1.initialFetchPolicy, variables = a2},
        NetworkStatus.setVariables
    )
end

function u81:updateQuery(a2) -- Line: 590; upvalues: Boolean (val); types: self: table, a2: function
    local queryManager = self.queryManager
    local cache = queryManager.cache
    local v1 = {
        returnPartialData = true,
        optimistic = false,
        query = self.options.query,
        variables = self.variables,
    }
    v1.previousResult = Boolean.toJSBoolean(self.lastResult) and self.lastResult.data
        or nil
    local v2 = a2(
        cache:diff(v1).result,
        {variables = self.variables}
    )

    if Boolean.toJSBoolean(v2) then
        queryManager.cache:writeQuery({query = self.options.query, data = v2, variables = self.variables})
        queryManager:broadcastQueries()
    end
end

function u81.startPolling(a1, a2) -- Line: 623; types: a1: table, a2: number
    a1.options.pollInterval = a2
    a1:updatePolling()
end

function u81:stopPolling() -- Line: 628
    self.options.pollInterval = 0
    self:updatePolling()
end

function u81:fetch(a2, a3) -- Line: 633
    self.queryManager:setObservableQuery(self)
    return self.queryManager:fetchQueryObservable(self.queryId, a2, a3)
end

function u81:updatePolling()
    -- Line: 642
    -- upvalues: Boolean (val), clearTimeout (val), invariant (val), isNetworkRequestInFlight (val), NetworkStatus (val)
    -- upvalues: setTimeout (val)
    local pollingInfo_2
    local poll = nil

    if Boolean.toJSBoolean(self.queryManager.ssrMode) then
        return
    end

    local pollingInfo = self.pollingInfo
    local pollInterval = self.options.pollInterval

    if not Boolean.toJSBoolean(pollInterval) then
        if Boolean.toJSBoolean(pollingInfo) then
            clearTimeout(pollingInfo.timeout)

            self.pollingInfo = nil
        end

        return
    end

    if Boolean.toJSBoolean(pollingInfo) and pollingInfo.interval == pollInterval then
        return
    end

    invariant(pollInterval, "Attempted to start a polling query without a polling interval.")

    if not Boolean.toJSBoolean(pollingInfo) then
        self.pollingInfo = {}
        pollingInfo_2 = self.pollingInfo
    else
        pollingInfo_2 = pollingInfo

        if not pollingInfo_2 then
            self.pollingInfo = {}
            pollingInfo_2 = self.pollingInfo
        end
    end

    pollingInfo_2.interval = pollInterval

    local function maybeFetch()
        -- Line: 673
        -- upvalues: Boolean (upval), self (val), isNetworkRequestInFlight (upval), NetworkStatus (upval), poll (ref)
        if Boolean.toJSBoolean(self.pollingInfo) then
            if not isNetworkRequestInFlight(self.queryInfo.networkStatus) then
                (self:reobserve(
                    {fetchPolicy = "network-only"},
                    NetworkStatus.poll
                )):andThen(poll, poll)
                return
            end

            poll()
        end
    end

    function poll()
        -- Line: 685
        -- upvalues: self (val), Boolean (upval), clearTimeout (upval), setTimeout (upval), maybeFetch (val)
        local pollingInfo = self.pollingInfo

        if Boolean.toJSBoolean(pollingInfo) then
            if pollingInfo.timeout then
                clearTimeout(pollingInfo.timeout)
            end

            pollingInfo.timeout = setTimeout(maybeFetch, pollingInfo.interval)
        end
    end

    poll()
end

function u81:updateLastResult(a2) -- Line: 699; upvalues: Boolean (val), cloneDeep (val), isNonEmptyArray (val)
    local lastResult = self.lastResult
    self.lastResult = a2

    if not Boolean.toJSBoolean(self.queryManager.assumeImmutableResults) then
        self.lastResultSnapshot = cloneDeep(a2)
    else
        self.lastResultSnapshot = a2
    end

    if not isNonEmptyArray(a2.errors) then
        self.lastError = nil
    end

    return lastResult
end

function u81:reobserve(a2, a3)
    -- Line: 715
    -- upvalues: NetworkStatus (val), compact (val), Object (val), Boolean (val), equal (val)
    local setVariables
    self.isTornDown = false
    local v1 = true

    if a3 ~= NetworkStatus.refetch then
        v1 = true

        if a3 ~= NetworkStatus.fetchMore then
            v1 = a3 == NetworkStatus.poll
        end
    end

    local variables = self.options.variables
    local v2 = if not v1 then
        Object.assign(self.options, compact(a2))
    else
        compact(self.options, a2)

    if v1 then
        setVariables = a3
    else
        self:updatePolling()

        if a2 == nil
            or not Boolean.toJSBoolean(a2.variables)
            or Boolean.toJSBoolean(a2.fetchPolicy)
            or equal(a2.variables, variables) then
            setVariables = a3
        else
            v2.fetchPolicy = self.initialFetchPolicy
            setVariables = if a3 ~= nil then a3 else NetworkStatus.setVariables
        end
    end

    local v3 = self:fetch(v2, setVariables)

    if not v1 then
        if self.concast then
            self.concast:removeObserver(self.observer, true)
        end

        self.concast = v3
    end

    v3:addObserver(self.observer)

    return v3.promise
end

function u81:observe() -- Line: 785
    self.observer:next((self:getCurrentResult(false)))
end

function u81.hasObservers(a1) -- Line: 793
    return 0 < a1.observers.size
end

function u81:tearDownQuery() -- Line: 797; upvalues: Boolean (val)
    if Boolean.toJSBoolean(self.isTornDown) then
        return
    end

    if Boolean.toJSBoolean(self.concast) then
        self.concast:removeObserver(self.observer)

        self.concast = nil
    end

    self:stopPolling()

    self.subscriptions:forEach(function(a1) -- Line: 809
        return a1:unsubscribe()
    end)

    self.subscriptions:clear()
    self.queryManager:stopQuery(self.queryId)
    self.observers:clear()

    self.isTornDown = true
end

fixObservableSubclass(u81)

v1.ObservableQuery = u81

function defaultSubscriptionObserverErrorCallback(a1, a2) -- Line: 825; upvalues: invariant (val)
    invariant.error("Unhandled error", a2.message, a2.stack)
end

function v1.applyNextFetchPolicy(a1) -- Line: 833; upvalues: Boolean (val), isCallable (val)
    local fetchPolicy = if a1.fetchPolicy ~= nil then a1.fetchPolicy else "cache-first"
    local nextFetchPolicy = a1.nextFetchPolicy

    if Boolean.toJSBoolean(nextFetchPolicy) then
        if isCallable(nextFetchPolicy) then
            a1.fetchPolicy = nextFetchPolicy(a1, fetchPolicy)
            return
        end

        a1.fetchPolicy = nextFetchPolicy
    end
end

return v1