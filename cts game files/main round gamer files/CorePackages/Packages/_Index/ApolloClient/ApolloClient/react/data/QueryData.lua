-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.react.data.QueryData
-- Decompile time: 24.69 ms

local v1 = {}
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Promise = require(Parent.Promise)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local hasOwnProperty = require(Parent_2.luaUtils.hasOwnProperty)
local equal = require(Parent_2.jsutils.equal)
local ApolloError = (require(Parent_2.errors)).ApolloError
local NetworkStatus = require(script.Parent.Parent.Parent.core).NetworkStatus

require(Parent_2.utilities)

local DocumentType = require(script.Parent.Parent.parser).DocumentType
require(script.Parent.Parent.types.types)

local OperationData = require(script.Parent.OperationData).OperationData
local v2 = {__index = OperationData}
local u60 = setmetatable(
    {},
    v2
)
u60.__index = u60

function u60.new(a1) -- Line: 114; upvalues: OperationData (val), Boolean (val), u60 (val); types: a1: table
    local options = a1.options
    local context = a1.context
    local onNewData = a1.onNewData
    local u8 = OperationData.new(options, context)
    u8.runLazy = false
    u8.previous = {}
    u8.onNewData = onNewData

    function u8.runLazyQuery(a1) -- Line: 133; upvalues: u8 (val)
        u8:cleanup()

        u8.runLazy = true
        u8.lazyOptions = a1

        u8:onNewData()
    end

    function u8.obsRefetch(a1, a2) -- Line: 140; upvalues: Boolean (upval), u8 (val); types: a2: table?
        if Boolean.toJSBoolean(u8.currentObservable) then
            return u8.currentObservable:refetch(a2)
        end

        return nil
    end

    function u8.obsFetchMore(a1, a2) -- Line: 147; upvalues: u8 (val)
        if u8.currentObservable then
            return (u8.currentObservable:fetchMore(a2))
        end

        return nil
    end

    function u8.obsUpdateQuery(a1, a2) -- Line: 161; upvalues: u8 (val); types: a2: function
        if u8.currentObservable then
            return (u8.currentObservable:updateQuery(a2))
        end

        return nil
    end

    function u8.obsStartPolling(a1, a2) -- Line: 168; upvalues: u8 (val); types: a2: number
        if u8.currentObservable then
            return (u8.currentObservable:startPolling(a2))
        end

        return nil
    end

    function u8.obsStopPolling(a1) -- Line: 172; upvalues: u8 (val)
        if u8.currentObservable then
            return (u8.currentObservable:stopPolling())
        end

        return nil
    end

    function u8.obsSubscribeToMore(a1) -- Line: 187; upvalues: u8 (val)
        if u8.currentObservable then
            return (u8.currentObservable:subscribeToMore(a1))
        end

        return nil
    end

    return (setmetatable(u8, u60))
end

function u60:execute() -- Line: 200; upvalues: Boolean (val)
    self:refreshClient()

    local v1 = self:getOptions()
    local skip = v1.skip
    local query = v1.query

    if skip or query ~= self.previous.query then
        self:removeQuerySubscription()
        self:removeObservable(not (Boolean.toJSBoolean(skip)))

        self.previous.query = query
    end

    self:updateObservableQuery()

    return self:getExecuteSsrResult() or self:getExecuteResult()
end

function u60.executeLazy(a1) -- Line: 214; upvalues: Boolean (val), NetworkStatus (val)
    if not Boolean.toJSBoolean(a1.runLazy) then
        return table.pack(
            a1.runLazyQuery,
            {loading = false, called = false, networkStatus = NetworkStatus.ready}
        )
    end

    return table.pack(a1.runLazyQuery, a1:execute())
end

function u60.fetchData(a1) -- Line: 226; upvalues: Boolean (val), Promise (val)
    local v1 = a1:getOptions()
    local toJSBoolean = Boolean.toJSBoolean

    if toJSBoolean(Boolean.toJSBoolean(v1.skip) and v1.skip or v1.ssr == false) then
        return false
    end

    return Promise.new(function(a1_2) -- Line: 231; upvalues: a1 (val)
        return a1:startQuerySubscription(a1_2)
    end)
end

function u60.afterExecute(a1, a2) -- Line: 236; upvalues: Boolean (val); types: a1: table, a2: table?
    local v1 = if not a2 then {} else a2
    local lazy = if not v1.lazy then false else v1.lazy
    a1.isMounted = true
    local v2 = a1:getOptions()
    local v3 = v2.ssr == false

    if Boolean.toJSBoolean(a1.currentObservable)
        and not Boolean.toJSBoolean(v3)
        and not Boolean.toJSBoolean(a1:ssrInitiated()) then
        a1:startQuerySubscription()
    end

    if not Boolean.toJSBoolean(lazy) or Boolean.toJSBoolean(a1.runLazy) then
        a1:handleErrorOrCompleted()
    end

    a1.previousOptions = v2

    return function(...) -- Line: 254; upvalues: a1 (val)
        return a1:unmount(...)
    end
end

function u60:cleanup() -- Line: 259
    self:removeQuerySubscription()
    self:removeObservable(true)

    self.previous.result = nil
end

function u60:getOptions() -- Line: 265; upvalues: Boolean (val), Object (val)
    local v1 = getmetatable(self)
    v1 = getmetatable(v1).__index.getOptions(self)

    if Boolean.toJSBoolean(self.lazyOptions) then
        v1.variables = Object.assign(
            {},
            v1.variables,
            self.lazyOptions.variables
        )
        v1.context = Object.assign(
            {},
            v1.context,
            self.lazyOptions.context
        )
    end

    if Boolean.toJSBoolean(self.runLazy) then
        self.options.skip = nil
    end

    return v1
end

function u60:ssrInitiated() -- Line: 281; upvalues: Boolean (val)
    if Boolean.toJSBoolean(self.context) then
        return self.context.renderPromises
    end

    return self.context
end

function u60:getExecuteSsrResult() -- Line: 289; upvalues: Object (val), NetworkStatus (val), Boolean (val)
    local v1
    local v2 = self:getOptions()
    local ssr = v2.ssr
    local skip = v2.skip
    local v3 = ssr == false
    local disableNetworkFetches = (self:refreshClient()).client.disableNetworkFetches
    local v4 = Object.assign(
        {},
        {
            loading = true,
            called = true,
            stale = false,
            networkStatus = NetworkStatus.loading,
            client = self.client,
        },
        self:observableQueryFields()
    )

    if not Boolean.toJSBoolean(v3) then
        if Boolean.toJSBoolean(self:ssrInitiated()) then
            v1 = Boolean.toJSBoolean(self:getExecuteResult()) and self:getExecuteResult() or v4

            if Boolean.toJSBoolean(v1.loading) and not Boolean.toJSBoolean(skip) then
                self.context.renderPromises:addQueryPromise(
                    self,
                    function() -- Line: 315
                        return nil
                    end
                )
            end

            return v1
        end

        return nil
    end

    if not Boolean.toJSBoolean(self:ssrInitiated())
        and not Boolean.toJSBoolean(disableNetworkFetches) then
        if not Boolean.toJSBoolean(self:ssrInitiated()) then
            return nil
        end

        v1 = Boolean.toJSBoolean(self:getExecuteResult()) and self:getExecuteResult() or v4

        if Boolean.toJSBoolean(v1.loading) and not Boolean.toJSBoolean(skip) then
            self.context.renderPromises:addQueryPromise(
                self,
                function() -- Line: 315
                    return nil
                end
            )
        end

        return v1
    end

    self.previous.result = v4

    return v4
end

function u60:prepareObservableQueryOptions() -- Line: 325; upvalues: DocumentType (val), Boolean (val), Object (val)
    local v1 = self:getOptions()
    self:verifyDocumentType(v1.query, DocumentType.Query)

    local displayName = Boolean.toJSBoolean(v1.displayName) and v1.displayName or "Query"

    if Boolean.toJSBoolean(self:ssrInitiated()) then
        if v1.fetchPolicy == "network-only" or v1.fetchPolicy == "cache-and-network" then
            v1.fetchPolicy = "cache-first"
        end
    end

    return Object.assign(
        {},
        v1,
        {displayName = displayName, context = v1.context}
    )
end

function u60:initializeObservableQuery() -- Line: 341; upvalues: Boolean (val), Object (val)
    if Boolean.toJSBoolean(self:ssrInitiated()) then
        self.currentObservable = self.context.renderPromises:getSSRObservable((self:getOptions()))
    end

    if not Boolean.toJSBoolean(self.currentObservable) then
        local v1 = self:prepareObservableQueryOptions()
        self.previous.observableQueryOptions = Object.assign(
            {},
            v1,
            {children = Object.None}
        )
        self.currentObservable = (self:refreshClient()).client:watchQuery(
            (Object.assign(
                {},
                v1
            ))
        )

        if Boolean.toJSBoolean(self:ssrInitiated()) then
            self.context.renderPromises:registerSSRObservable(self.currentObservable, v1)
        end
    end
end

function u60:updateObservableQuery() -- Line: 358; upvalues: Boolean (val), Object (val), equal (val)
    if not Boolean.toJSBoolean(self.currentObservable) then
        self:initializeObservableQuery()
        return
    end

    local v1 = Object.assign(
        {},
        self:prepareObservableQueryOptions(),
        {children = Object.None}
    )

    if Boolean.toJSBoolean(self:getOptions().skip) then
        self.previous.observableQueryOptions = v1
        return
    end

    if not equal(v1, self.previous.observableQueryOptions) then
        self.previous.observableQueryOptions = v1
        ;(self.currentObservable:setOptions(v1)):catch(function() -- Line: 378
        end)
    end
end

function u60:startQuerySubscription(a2)
    -- Line: 388
    -- upvalues: Boolean (val), equal (val), hasOwnProperty (val)
    -- types: self: table, a2: function?
    if a2 == nil then
        a2 = self.onNewData
    end

    if not Boolean.toJSBoolean(self.currentSubscription)
        and not Boolean.toJSBoolean(self:getOptions().skip) then
        self.currentSubscription = self.currentObservable:subscribe({
            next = function(a1, a2_2) -- Line: 396; upvalues: self (val), Boolean (upval), equal (upval), a2 (ref)
                local loading = a2_2.loading
                local networkStatus = a2_2.networkStatus
                local data = a2_2.data
                local result = self.previous.result

                if Boolean.toJSBoolean(result)
                    and result.loading == loading
                    and result.networkStatus == networkStatus
                    and equal(result.data, data) then
                    return
                end

                a2(self)
            end,
            error = function(a1, a2_2)
                -- Line: 412
                -- upvalues: self (val), hasOwnProperty (upval), Boolean (upval), equal (upval), a2 (ref)
                self:resubscribeToQuery()

                if not hasOwnProperty(a2_2, "graphQLErrors") then
                    error(a2_2)
                end

                local result = self.previous.result

                if not Boolean.toJSBoolean(result) then
                    if not equal(a2_2, self.previous.error) then
                        self.previous.error = a2_2
                        a2(self)
                    end
                elseif Boolean.toJSBoolean(result.loading)
                    or not equal(a2_2, self.previous.error) then
                    self.previous.error = a2_2
                    a2(self)
                end
            end,
        })
    end
end

function u60:resubscribeToQuery() -- Line: 429; upvalues: Boolean (val), Object (val)
    self:removeQuerySubscription()

    local currentObservable = self.currentObservable

    if Boolean.toJSBoolean(currentObservable) then
        local v1 = currentObservable:getLastError()
        local v2 = currentObservable:getLastResult()

        currentObservable:resetLastResults()
        self:startQuerySubscription()

        Object.assign(
            currentObservable,
            {lastError = v1, lastResult = v2}
        )
    end
end

function u60:getExecuteResult()
    -- Line: 449
    -- upvalues: Boolean (val), Object (val), NetworkStatus (val), ApolloError (val)
    local data_2, result
    local v1 = self:observableQueryFields()
    local v2 = self:getOptions()

    if Boolean.toJSBoolean(v2.skip) then
        v1 = Object.assign(
            {},
            v1,
            {
                data = Object.None,
                error = Object.None,
                loading = false,
                networkStatus = NetworkStatus.ready,
                called = true,
            }
        )
        v1.client = self.client

        self:setOptions(v2, true)

        result = self.previous.result

        if not Boolean.toJSBoolean(result) or not Boolean.toJSBoolean(result.loading) then
            self.previous.loading = false
        else
            self.previous.loading = result.loading
        end

        if not Boolean.toJSBoolean(result) then
            v1.previousData = result
        else
            data_2 = Boolean.toJSBoolean(result.data) and result.data
                or result.previousData
            v1.previousData = data_2
        end

        self.previous.result = v1

        if Boolean.toJSBoolean(self.currentObservable) then
            self.currentObservable:resetQueryStoreErrors()
        end

        return v1
    end

    if Boolean.toJSBoolean(self.currentObservable) then
        local v3 = self.currentObservable:getCurrentResult()
        local data = v3.data
        local loading = v3.loading
        local partial = v3.partial
        local networkStatus = v3.networkStatus
        local errors = v3.errors
        local error_2 = v3.error

        if Boolean.toJSBoolean(errors) and #errors > 0 then
            error_2 = ApolloError.new({graphQLErrors = errors})
        end

        local v4 = {
            data = data,
            loading = loading,
            networkStatus = networkStatus,
            error = error_2,
            called = true,
        }
        v1 = Object.assign(
            {},
            v1,
            v4
        )

        if not Boolean.toJSBoolean(loading) then
            if not Boolean.toJSBoolean(error_2) then
                local fetchPolicy = self.currentObservable.options.fetchPolicy

                if Boolean.toJSBoolean(v2.partialRefetch) and Boolean.toJSBoolean(partial) then
                    if Boolean.toJSBoolean(data) and #Object.keys(data) ~= 0 then
                        v1.client = self.client
                        self:setOptions(v2, true)

                        result = self.previous.result

                        if not Boolean.toJSBoolean(result)
                            or not Boolean.toJSBoolean(result.loading) then
                            self.previous.loading = false
                        else
                            self.previous.loading = result.loading
                        end

                        if not Boolean.toJSBoolean(result) then
                            v1.previousData = result
                        else
                            data_2 = Boolean.toJSBoolean(result.data) and result.data
                                or result.previousData
                            v1.previousData = data_2
                        end

                        self.previous.result = v1

                        if Boolean.toJSBoolean(self.currentObservable) then
                            self.currentObservable:resetQueryStoreErrors()
                        end

                        return v1
                    end

                    if fetchPolicy ~= "cache-only" then
                        Object.assign(
                            v1,
                            {loading = true, networkStatus = NetworkStatus.loading}
                        )

                        v1:refetch()

                        return v1
                    end
                end
            else
                local assign_3 = Object.assign
                local v5 = {}
                v4 = self.currentObservable:getLastResult() or {}
                v5.data = v4.data

                assign_3(v1, v5)
            end
        end
    end

    v1.client = self.client
    self:setOptions(v2, true)

    result = self.previous.result

    if not Boolean.toJSBoolean(result) or not Boolean.toJSBoolean(result.loading) then
        self.previous.loading = false
    else
        self.previous.loading = result.loading
    end

    if not Boolean.toJSBoolean(result) then
        v1.previousData = result
    else
        data_2 = Boolean.toJSBoolean(result.data) and result.data
            or result.previousData
        v1.previousData = data_2
    end

    self.previous.result = v1

    if Boolean.toJSBoolean(self.currentObservable) then
        self.currentObservable:resetQueryStoreErrors()
    end

    return v1
end

function u60:handleErrorOrCompleted() -- Line: 554; upvalues: Boolean (val), equal (val)
    if self.currentObservable and self.previous.result then
        local result = self.previous.result
        local data = result.data
        local loading = result.loading
        local error_2 = result.error

        if not Boolean.toJSBoolean(loading) then
            local v1 = self:getOptions()
            local query = v1.query
            local variables = v1.variables
            local onCompleted = v1.onCompleted
            local onError = v1.onError
            local skip = v1.skip

            if Boolean.toJSBoolean(self.previousOptions)
                and not Boolean.toJSBoolean(self.previous.loading)
                and equal(self.previousOptions.query, query)
                and equal(self.previousOptions.variables, variables) then
                return
            end

            if Boolean.toJSBoolean(onCompleted)
                and not Boolean.toJSBoolean(error_2)
                and not Boolean.toJSBoolean(skip) then
                onCompleted(data)
                return
            end

            if Boolean.toJSBoolean(onError) and Boolean.toJSBoolean(error_2) then
                onError(error_2)
            end
        end
    end
end

function u60:removeQuerySubscription() -- Line: 583; upvalues: Boolean (val)
    if Boolean.toJSBoolean(self.currentSubscription) then
        self.currentSubscription:unsubscribe()

        self.currentSubscription = nil
    end
end

function u60:removeObservable(a2) -- Line: 590; upvalues: Boolean (val); types: self: table, a2: boolean
    if Boolean.toJSBoolean(self.currentObservable) then
        self.currentObservable.tearDownQuery(self.currentObservable)

        if Boolean.toJSBoolean(a2) then
            self.currentObservable = nil
        end
    end
end

function u60:observableQueryFields() -- Line: 599; upvalues: Boolean (val)
    return {
        variables = if not Boolean.toJSBoolean(self.currentObservable) then
            nil
        else
            self.currentObservable.variables,
        refetch = self.obsRefetch,
        fetchMore = self.obsFetchMore,
        updateQuery = self.obsUpdateQuery,
        startPolling = self.obsStartPolling,
        stopPolling = self.obsStopPolling,
        subscribeToMore = self.obsSubscribeToMore,
    }
end

v1.QueryData = u60

return v1