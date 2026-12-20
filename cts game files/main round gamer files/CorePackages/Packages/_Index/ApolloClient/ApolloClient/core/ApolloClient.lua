-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.core.ApolloClient
-- Decompile time: 15.39 ms

local v1 = {}
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local setTimeout = LuauPolyfill.setTimeout
local Promise = require(Parent.Promise)

require(Parent.GraphQL)

local invariant_2 = require(Parent_2.jsutils.invariant)
local invariant = invariant_2.invariant
local InvariantError = invariant_2.InvariantError
local core = require(script.Parent.Parent.link.core)
local ApolloLink = core.ApolloLink
local execute = core.execute

require(script.Parent.Parent.cache)

local compact = (require(script.Parent.Parent.utilities)).compact
local version = require(script.Parent.Parent.version).version
local HttpLink = (require(script.Parent.Parent.link.http)).HttpLink
local QueryManager = require(script.Parent.QueryManager).QueryManager

require(script.Parent.ObservableQuery_types)
require(Parent_2.core.types)
require(script.Parent.watchQueryOptions_types)
require(script.Parent.watchQueryOptions)

local LocalState = (require(script.Parent.LocalState)).LocalState
require(script.Parent.ApolloClient_types)

local function mergeOptions(a1, a2) -- Line: 133; upvalues: compact (val), Boolean (val), Object (val)
    return compact(
        a1,
        a2,
        Boolean.toJSBoolean(a2.variables)
            and {
                variables = Object.assign(
                    {},
                    a1.variables,
                    a2.variables
                ),
            }
            or a2.variables
    )
end

v1.mergeOptions = mergeOptions
local u98 = {}
u98.__index = u98

function u98.new(a1)
    -- Line: 189
    -- upvalues: u98 (val), Boolean (val), HttpLink (val), ApolloLink (val), InvariantError (val), setTimeout (val)
    -- upvalues: version (val), LocalState (val), QueryManager (val)
    -- types: a1: table
    local connectToDevTools
    local u4 = setmetatable(
        {},
        u98
    )
    u4.defaultOptions = {}
    u4.resetStoreCallbacks = {}
    u4.clearStoreCallbacks = {}
    local uri = a1.uri
    local credentials = a1.credentials
    local headers = a1.headers
    local cache = a1.cache
    local defaultOptions = a1.defaultOptions
    local resolvers = a1.resolvers
    local typeDefs = a1.typeDefs
    local fragmentMatcher = a1.fragmentMatcher
    local name = a1.name
    local version_2 = a1.version
    local ssrMode = if a1.ssrMode ~= nil then a1.ssrMode else false
    local ssrForceFetchDelay = if a1.ssrForceFetchDelay ~= nil then a1.ssrForceFetchDelay else 0

    if a1.connectToDevTools ~= nil then
        connectToDevTools = a1.connectToDevTools
    else
        local __DEV__ = false

        if typeof(_G) == "table" then
            __DEV__ = not Boolean.toJSBoolean(_G.__APOLLO_CLIENT__) and _G.__DEV__
        end

        connectToDevTools = __DEV__
    end

    local queryDeduplication = if a1.queryDeduplication ~= nil then a1.queryDeduplication else true
    local assumeImmutableResults = if a1.assumeImmutableResults ~= nil then
        a1.assumeImmutableResults
    else
        false
    local link = a1.link

    if not Boolean.toJSBoolean(link) then
        link = if not Boolean.toJSBoolean(uri) then
            ApolloLink.empty()
        else
            HttpLink.new({uri = uri, credentials = credentials, headers = headers})
    end

    if not Boolean.toJSBoolean(cache) then
        error(InvariantError.new("To initialize Apollo Client, you must specify a 'cache' property in the options object. \nFor more information, please visit: https://go.apollo.dev/c/docs"))
    end

    u4.link = link
    u4.cache = cache
    u4.disableNetworkFetches = Boolean.toJSBoolean(ssrMode) and ssrMode or ssrForceFetchDelay > 0
    u4.queryDeduplication = queryDeduplication
    u4.defaultOptions = Boolean.toJSBoolean(defaultOptions) and defaultOptions or {}
    u4.typeDefs = typeDefs

    if Boolean.toJSBoolean(ssrForceFetchDelay) then
        setTimeout(
            function() -- Line: 271; upvalues: u4 (val)
                u4.disableNetworkFetches = false
                return u4.disableNetworkFetches
            end,
            ssrForceFetchDelay
        )
    end

    u4.version = version
    u4.localState = LocalState.new({cache = cache, client = u4, resolvers = resolvers, fragmentMatcher = fragmentMatcher})
    u4.queryManager = QueryManager.new({
        cache = u4.cache,
        link = u4.link,
        queryDeduplication = queryDeduplication,
        ssrMode = ssrMode,
        clientAwareness = {name = name, version = version_2},
        localState = u4.localState,
        assumeImmutableResults = assumeImmutableResults,
        onBroadcast = if not connectToDevTools then
            nil
        else
            function() -- Line: 425
            end,
    })

    return u4
end

function u98:stop() -- Line: 438
    self.queryManager:stop()
end

function u98:watchQuery(a2) -- Line: 461; upvalues: Boolean (val), mergeOptions (val), Object (val)
    if Boolean.toJSBoolean(self.defaultOptions.watchQuery) then
        a2 = mergeOptions(self.defaultOptions.watchQuery, a2)
    end

    if self.disableNetworkFetches then
        if a2.fetchPolicy == "network-only" or a2.fetchPolicy == "cache-and-network" then
            a2 = Object.assign(
                {},
                a2,
                {fetchPolicy = "cache-first"}
            )
        end
    end

    return self.queryManager:watchQuery(a2)
end

function u98:query(a2) -- Line: 486; upvalues: Boolean (val), mergeOptions (val), invariant (val), Object (val)
    if Boolean.toJSBoolean(self.defaultOptions.query) then
        a2 = mergeOptions(self.defaultOptions.query, a2)
    end

    invariant(a2.fetchPolicy ~= "cache-and-network", "The cache-and-network fetchPolicy does not work with client.query, because client.query can only return a single result. Please use client.watchQuery to receive multiple results from the cache and the network, or consider using a different fetchPolicy, such as cache-first or network-only.")

    if self.disableNetworkFetches and a2.fetchPolicy == "network-only" then
        a2 = Object.assign(
            {},
            a2,
            {fetchPolicy = "cache-first"}
        )
    end

    return self.queryManager:query(a2)
end

function u98:mutate(a2) -- Line: 513; upvalues: Boolean (val), mergeOptions (val)
    if Boolean.toJSBoolean(self.defaultOptions.mutate) then
        a2 = mergeOptions(self.defaultOptions.mutate, a2)
    end

    return self.queryManager:mutate(a2)
end

function u98.subscribe(a1, a2) -- Line: 526
    return a1.queryManager:startGraphQLSubscription(a2)
end

function u98:readQuery(a2, a3) -- Line: 539; types: self: table, a3: boolean?
    if a3 == nil then
        a3 = false
    end

    return self.cache:readQuery(a2, a3)
end

function u98:readFragment(a2, a3) -- Line: 560; types: self: table, a3: boolean?
    if a3 == nil then
        a3 = false
    end

    return self.cache:readFragment(a2, a3)
end

function u98:writeQuery(a2) -- Line: 572
    self.cache:writeQuery(a2)
    self.queryManager:broadcastQueries()
end

function u98:writeFragment(a2) -- Line: 588
    self.cache:writeFragment(a2)
    self.queryManager:broadcastQueries()
end

function u98.__actionHookForDevTools(a1, a2) -- Line: 593; types: a1: table, a2: function
    a1.devToolsHookCb = a2
end

function u98.__requestRaw(a1, a2) -- Line: 597; upvalues: execute (val)
    return execute(a1.link, a2)
end

function u98.resetStore(a1) -- Line: 617; upvalues: Promise (val), Array (val)
    return (((Promise.delay(0)):andThen(function() -- Line: 619; upvalues: a1 (val)
        return a1.queryManager:clearStore()
    end)):andThen(function() -- Line: 622; upvalues: Promise (upval), Array (upval), a1 (val)
        return Promise.all(
            Array.map(
                a1.resetStoreCallbacks,
                function(a1) -- Line: 623
                    return a1()
                end
            )
        )
    end)):andThen(function() -- Line: 627; upvalues: a1 (val)
        return a1:reFetchObservableQueries()
    end)
end

function u98.clearStore(a1) -- Line: 636; upvalues: Promise (val), Array (val)
    return ((Promise.delay(0)):andThen(function() -- Line: 638; upvalues: a1 (val)
        return a1.queryManager:clearStore()
    end)):andThen(function() -- Line: 641; upvalues: Promise (upval), Array (upval), a1 (val)
        return Promise.all(
            Array.map(
                a1.clearStoreCallbacks,
                function(a1) -- Line: 642
                    return a1()
                end
            )
        )
    end)
end

function u98.onResetStore(a1, a2) -- Line: 653; upvalues: Array (val); types: a1: table, a2: function
    table.insert(a1.resetStoreCallbacks, a2)
    return function() -- Line: 655; upvalues: a1 (val), Array (upval), a2 (val)
        a1.resetStoreCallbacks = Array.filter(
            a1.resetStoreCallbacks,
            function(a1) -- Line: 656; upvalues: a2 (upval)
                return a1 ~= a2
            end
        )
    end
end

function u98.onClearStore(a1, a2) -- Line: 667; upvalues: Array (val); types: a1: table, a2: function
    table.insert(a1.clearStoreCallbacks, a2)
    return function() -- Line: 669; upvalues: a1 (val), Array (upval), a2 (val)
        a1.clearStoreCallbacks = Array.filter(
            a1.clearStoreCallbacks,
            function(a1) -- Line: 670; upvalues: a2 (upval)
                return a1 ~= a2
            end
        )
    end
end

function u98:reFetchObservableQueries(a2) -- Line: 688; types: self: table, a2: boolean?
    return self.queryManager:reFetchObservableQueries(a2)
end

function u98:refetchQueries(a2) -- Line: 703; upvalues: Promise (val), invariant (val)
    local v1 = self.queryManager:refetchQueries(a2)
    local u7 = {}
    local u8 = {}

    v1:forEach(function(a1, a2) -- Line: 708; upvalues: u7 (val), u8 (val)
        table.insert(u7, a2)
        table.insert(u8, a1)
    end)

    local v2 = Promise.all(u8)
    v2.queries = u7
    v2.results = u8

    v2:catch(function(a1) -- Line: 723; upvalues: invariant (upval)
        invariant.debug(("In client.refetchQueries, Promise.all promise rejected with error %s"):format(a1.message))
    end)

    return v2
end

function u98:getObservableQueries(a2) -- Line: 738
    if a2 == nil then
        a2 = "active"
    end

    return self.queryManager:getObservableQueries(a2)
end

function u98:extract(a2) -- Line: 748; types: self: table, a2: boolean?
    return self.cache:extract(a2)
end

function u98:restore(a2) -- Line: 759
    return self.cache:restore(a2)
end

function u98:addResolvers(a2) -- Line: 766
    self.localState:addResolvers(a2)
end

function u98:setResolvers(a2) -- Line: 773
    self.localState:setResolvers(a2)
end

function u98:getResolvers() -- Line: 780
    return self.localState:getResolvers()
end

function u98.setLocalStateFragmentMatcher(a1, a2) -- Line: 787
    a1.localState:setFragmentMatcher(a2)
end

function u98.setLink(a1, a2) -- Line: 794
    a1.queryManager.link = a2
    a1.link = a1.queryManager.link
end

v1.ApolloClient = u98

return v1