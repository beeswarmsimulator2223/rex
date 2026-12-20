-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.core.QueryInfo
-- Decompile time: 18.81 ms

local v1 = {}
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local clearTimeout = LuauPolyfill.clearTimeout
local Map = LuauPolyfill.Map
local Object = LuauPolyfill.Object
local Set = LuauPolyfill.Set
local setTimeout = LuauPolyfill.setTimeout
local WeakMap = LuauPolyfill.WeakMap

require(Parent.GraphQL)

local equal = require(Parent_2.jsutils.equal)
require(Parent_2.cache)
require(script.Parent.watchQueryOptions_types)
require(script.Parent.ObservableQuery_types)
require(script.Parent.Parent.link.core)

local utilities = require(script.Parent.Parent.utilities)
local isNonEmptyArray = utilities.isNonEmptyArray
local graphQLResultHasError = utilities.graphQLResultHasError
local canUseWeakMap = utilities.canUseWeakMap
local networkStatus = require(script.Parent.networkStatus)
local NetworkStatus = networkStatus.NetworkStatus
local isNetworkRequestInFlight = networkStatus.isNetworkRequestInFlight

require(script.Parent.Parent.errors)

local u64 = {FORBID = 0, OVERWRITE = 1, MERGE = 2}
v1.CacheWriteBehavior = u64
local u69 = if not canUseWeakMap then Map.new(nil) else WeakMap.new()

local function wrapDestructiveCacheMethod(a1, a2) -- Line: 98; upvalues: u69 (val); types: a2: string
    local u2 = a1[a2]

    if typeof(u2) == "function" then
        a1[a2] = function(...) -- Line: 105; upvalues: u69 (upval), a1 (val), u2 (val)
            u69:set(a1, ((u69:get(a1)) + 1) % 1e+15)
            return u2(...)
        end
    end
end

local function cancelNotifyTimeout(a1) -- Line: 119; upvalues: Boolean (val), clearTimeout (val); types: a1: table
    if Boolean.toJSBoolean(a1.notifyTimeout) then
        clearTimeout(a1.notifyTimeout)

        a1.notifyTimeout = nil
    end
end

local u75 = {}
u75.__index = u75

function u75.new(a1) -- Line: 204; upvalues: Set (val), u69 (val), u75 (val)
    local v1 = {
        listeners = Set.new(),
        document = nil,
        lastRequestId = 1,
        subscriptions = Set.new(),
        stopped = false,
        cache = a1,
        dirty = false,
        observableQuery = nil,
    }

    if not u69:has(a1) then
        u69:set(a1, 0)

        local evict = a1.evict

        if typeof(evict) == "function" then
            function a1.evict(...) -- Line: 105; upvalues: u69 (upval), a1 (val), evict (val)
                u69:set(a1, ((u69:get(a1)) + 1) % 1e+15)
                return evict(...)
            end
        end

        local modify = a1.modify

        if typeof(modify) == "function" then
            function a1.modify(...) -- Line: 105; upvalues: u69 (upval), a1 (val), modify (val)
                u69:set(a1, ((u69:get(a1)) + 1) % 1e+15)
                return modify(...)
            end
        end

        local reset = a1.reset

        if typeof(reset) == "function" then
            function a1.reset(...) -- Line: 105; upvalues: u69 (upval), a1 (val), reset (val)
                u69:set(a1, ((u69:get(a1)) + 1) % 1e+15)
                return reset(...)
            end
        end
    end

    return (setmetatable(v1, u75))
end

function u75.init(a1, a2)
    -- Line: 230
    -- upvalues: Boolean (val), NetworkStatus (val), equal (val), Object (val)
    -- types: a1: table, a2: table
    local networkStatus = Boolean.toJSBoolean(a2.networkStatus) and a2.networkStatus
        or NetworkStatus.loading

    if Boolean.toJSBoolean(a1.variables)
        and a1.networkStatus ~= NetworkStatus.loading
        and not equal(a1.variables, a2.variables) then
        networkStatus = NetworkStatus.setVariables
    end

    if not equal(a2.variables, a1.variables) then
        a1.lastDiff = nil
    end

    local assign = Object.assign
    local v1 = {document = a2.document, variables = a2.variables, networkError = Object.None}
    v1.graphQLErrors = Boolean.toJSBoolean(a1.graphQLErrors) and a1.graphQLErrors or {}
    v1.networkStatus = networkStatus

    assign(a1, v1)

    if Boolean.toJSBoolean(a2.observableQuery) then
        a1:setObservableQuery(a2.observableQuery)
    end

    if Boolean.toJSBoolean(a2.lastRequestId) then
        a1.lastRequestId = a2.lastRequestId
    end

    return a1
end

function u75:reset() -- Line: 271; upvalues: Boolean (val), clearTimeout (val)
    if Boolean.toJSBoolean(self.notifyTimeout) then
        clearTimeout(self.notifyTimeout)

        self.notifyTimeout = nil
    end

    self.lastDiff = nil
    self.dirty = false
end

function u75:getDiff(a2) -- Line: 277; upvalues: Boolean (val), equal (val)
    if a2 == nil then
        a2 = self.variables
    end

    local v1 = self:getDiffOptions(a2)

    if Boolean.toJSBoolean(self.lastDiff) and equal(v1, self.lastDiff.options) then
        return self.lastDiff.diff
    end

    self.variables = a2
    self:updateWatch(self.variables)

    local observableQuery = self.observableQuery

    if Boolean.toJSBoolean(observableQuery)
        and observableQuery.options.fetchPolicy == "no-cache" then
        return {complete = false}
    end

    local v2 = self.cache:diff(v1)
    self:updateLastDiff(v2, v1)

    return v2
end

function u75:updateLastDiff(a2, a3) -- Line: 302; upvalues: Boolean (val)
    local v1

    if not Boolean.toJSBoolean(a2) then
        v1 = nil
    else
        v1 = {diff = a2}
        v1.options = Boolean.toJSBoolean(a3) and a3 or self:getDiffOptions()

        if not v1 then
            v1 = nil
        end
    end

    self.lastDiff = v1
end

function u75:getDiffOptions(a2) -- Line: 311; upvalues: Boolean (val)
    if a2 == nil then
        a2 = self.variables
    end

    local observableQuery = self.observableQuery

    return {
        returnPartialData = true,
        optimistic = true,
        query = self.document,
        variables = a2,
        canonizeResults = not Boolean.toJSBoolean(observableQuery)
            or observableQuery.options.canonizeResults ~= false,
    }
end

function u75:setDiff(a2) -- Line: 327; upvalues: Boolean (val), equal (val), setTimeout (val)
    local diff = if not Boolean.toJSBoolean(self.lastDiff) then
        self.lastDiff
    else
        self.lastDiff.diff
    self:updateLastDiff(a2)

    local result = if not Boolean.toJSBoolean(diff) then diff else diff.result
    local result_2 = if not Boolean.toJSBoolean(a2) then a2 else a2.result

    if not self.dirty and not equal(result, result_2) then
        self.dirty = true

        if not Boolean.toJSBoolean(self.notifyTimeout) then
            self.notifyTimeout = setTimeout(
                function() -- Line: 352; upvalues: self (val)
                    return self:notify()
                end,
                0
            )
        end
    end
end

function u75:setObservableQuery(a2) -- Line: 359; upvalues: Boolean (val)
    if a2 == self.observableQuery then
        return
    end

    if Boolean.toJSBoolean(self.oqListener) then
        self.listeners:delete(self.oqListener)
    end

    self.observableQuery = a2

    if Boolean.toJSBoolean(a2) and a2 ~= nil then
        a2.queryInfo = self

        function self.oqListener() -- Line: 373; upvalues: Boolean (upval), self (val), a2 (val)
            if Boolean.toJSBoolean(self:getDiff().fromOptimisticTransaction) then
                a2.observe(a2)
                return
            end

            a2:reobserve()
        end

        self.listeners:add(self.oqListener)

        return
    end

    self.oqListener = nil
end

function u75:notify() -- Line: 391; upvalues: Boolean (val), clearTimeout (val)
    if Boolean.toJSBoolean(self.notifyTimeout) then
        clearTimeout(self.notifyTimeout)

        self.notifyTimeout = nil
    end

    if self:shouldNotify() then
        self.listeners:forEach(function(a1) -- Line: 395; upvalues: self (val)
            return a1(self)
        end)
    end

    self.dirty = false
end

function u75:shouldNotify() -- Line: 402; upvalues: Boolean (val), isNetworkRequestInFlight (val)
    if self.dirty and Boolean.toJSBoolean(self.listeners.size) then
        if isNetworkRequestInFlight(self.networkStatus)
            and Boolean.toJSBoolean(self.observableQuery) then
            local fetchPolicy = self.observableQuery.options.fetchPolicy

            if fetchPolicy ~= "cache-only" and fetchPolicy ~= "cache-and-network" then
                return false
            end
        end

        return true
    end

    return false
end

function u75.stop(a1) -- Line: 416; upvalues: u75 (val), Boolean (val)
    if not a1.stopped then
        a1.stopped = true
        a1:reset()
        a1:cancel()

        a1.cancel = u75.cancel
        a1.subscriptions:forEach(function(a1) -- Line: 426
            return a1:unsubscribe()
        end)

        local observableQuery = a1.observableQuery

        if Boolean.toJSBoolean(observableQuery) then
            observableQuery:stopPolling()
        end
    end
end

function u75.cancel(a1) -- Line: 440
end

function u75:updateWatch(a2) -- Line: 442; upvalues: Boolean (val), Object (val), equal (val)
    if a2 == nil then
        a2 = self.variables
    end

    local observableQuery = self.observableQuery

    if Boolean.toJSBoolean(observableQuery)
        and observableQuery.options.fetchPolicy == "no-cache" then
        return
    end

    local v1 = Object.assign(
        {},
        self:getDiffOptions(a2),
        {
            watcher = self,
            callback = function(a1, a2) -- Line: 461; upvalues: self (val)
                return self:setDiff(a2)
            end,
        }
    )
    local v2 = Object.assign(
        {},
        v1,
        {callback = Object.None}
    )
    local v3 = Object.assign(
        {},
        self.lastWatch,
        {callback = Object.None}
    )

    if not Boolean.toJSBoolean(self.lastWatch) or not equal(v2, v3) then
        self:cancel()

        self.lastWatch = v1
        self.cancel = self.cache:watch(self.lastWatch)
    end
end

function u75.resetLastWrite(a1) -- Line: 477
    a1.lastWrite = nil
end

function u75:shouldWrite(a2, a3)
    -- Line: 481
    -- upvalues: Boolean (val), u69 (val), equal (val)
    -- types: self: table, a3: table
    local lastWrite = self.lastWrite
    local v1 = Boolean.toJSBoolean(lastWrite)

    if v1 then
        v1 = false

        if lastWrite.dmCount == u69:get(self.cache) then
            v1 = equal(a3, lastWrite.variables)
                and equal(a2.data, lastWrite.result.data)
        end
    end

    return not v1
end

local shouldWriteResult = nil

function u75.markResult(a1, a2, a3, a4)
    -- Line: 507
    -- upvalues: isNonEmptyArray (val), u64 (val), shouldWriteResult (ref), u69 (val), Boolean (val)
    -- types: a1: table, a3: table, a4: number
    if not isNonEmptyArray(a2.errors) then
        a1.graphQLErrors = {}
    else
        a1.graphQLErrors = a2.errors
    end

    a1:reset()

    if a3.fetchPolicy == "no-cache" then
        a1:updateLastDiff(
            {complete = true, result = a2.data},
            (a1:getDiffOptions(a3.variables))
        )
        return
    end

    if a4 ~= u64.FORBID then
        if shouldWriteResult(a2, a3.errorPolicy) then
            a1.cache:performTransaction(function(a1_2)
                -- Line: 529
                -- upvalues: a1 (val), a2 (val), a3 (val), a4 (val), u64 (upval), u69 (upval), Boolean (upval)
                local v1, v2

                if a1:shouldWrite(a2, a3.variables) then
                    a1_2:writeQuery({
                        query = a1.document,
                        data = a2.data,
                        variables = a3.variables,
                        overwrite = a4 == u64.OVERWRITE,
                    })

                    a1.lastWrite = {
                        result = a2,
                        variables = a3.variables,
                        dmCount = u69:get(a1.cache),
                    }
                    v1 = a1:getDiffOptions(a3.variables)
                    v2 = a1_2:diff(v1)

                    if not a1.stopped then
                        a1:updateWatch(a3.variables)
                    end

                    a1:updateLastDiff(v2, v1)

                    if Boolean.toJSBoolean(v2.complete) then
                        a2.data = v2.result
                    end

                    return
                end

                if Boolean.toJSBoolean(a1.lastDiff)
                    and Boolean.toJSBoolean(a1.lastDiff.diff.complete) then
                    a2.data = a1.lastDiff.diff.result
                    return
                end

                v1 = a1:getDiffOptions(a3.variables)
                v2 = a1_2:diff(v1)

                if not a1.stopped then
                    a1:updateWatch(a3.variables)
                end

                a1:updateLastDiff(v2, v1)

                if Boolean.toJSBoolean(v2.complete) then
                    a2.data = v2.result
                end
            end)
            return
        end

        a1.lastWrite = nil
    end
end

function u75.markReady(a1) -- Line: 613; upvalues: NetworkStatus (val)
    a1.networkError = nil
    a1.networkStatus = NetworkStatus.ready

    return a1.networkStatus
end

function u75.markError(a1, a2) -- Line: 619; upvalues: NetworkStatus (val), Boolean (val)
    a1.networkStatus = NetworkStatus.error
    a1.lastWrite = nil

    a1:reset()

    if Boolean.toJSBoolean(a2.graphQLErrors) then
        a1.graphQLErrors = a2.graphQLErrors
    end

    if Boolean.toJSBoolean(a2.networkError) then
        a1.networkError = a2.networkError
    end

    return a2
end

v1.QueryInfo = u75

function shouldWriteResult(a1, a2) -- Line: 637; upvalues: graphQLResultHasError (val), Boolean (val)
    if a2 == nil then
        a2 = "none"
    end

    local v1 = true

    if a2 ~= "ignore" then
        v1 = a2 == "all"
    end

    local v2 = not graphQLResultHasError(a1)

    if not v2 and v1 and Boolean.toJSBoolean(a1.data) then
        v2 = true
    end

    return v2
end

v1.shouldWriteResult = shouldWriteResult

return v1