-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.cache.inmemory.inMemoryCache
-- Decompile time: 17.26 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Map = LuauPolyfill.Map
local Object = LuauPolyfill.Object
local Set = LuauPolyfill.Set
local instanceof = LuauPolyfill.instanceof
local NULL = require(Parent_2.utilities).NULL
local Promise = require(Parent.Promise)
local v1 = {}

require(Parent.GraphQL)

local wrap = (require(Parent_2.optimism)).wrap
local equal = require(Parent_2.jsutils.equal)
local ApolloCache = require(script.Parent.Parent.core.cache).ApolloCache

require(script.Parent.Parent.core.types.Cache)

local MissingFieldError = (require(script.Parent.Parent.core.types.common)).MissingFieldError
local utilities = require(script.Parent.Parent.Parent.utilities)
local addTypenameToDocument = utilities.addTypenameToDocument
local isReference = utilities.isReference

require(script.Parent.types)

local StoreReader = (require(script.Parent.readFromStore)).StoreReader
local StoreWriter = (require(script.Parent.writeToStore)).StoreWriter
local entityStore = require(script.Parent.entityStore)
local EntityStore_Root = entityStore.EntityStore_Root
local supportsResultCaching = entityStore.supportsResultCaching
local reactiveVars = require(script.Parent.reactiveVars)
local makeVar = reactiveVars.makeVar
local forgetCache = reactiveVars.forgetCache
local recallCache = reactiveVars.recallCache
local policies = require(script.Parent.policies)
local defaultDataIdFromObject = policies.defaultDataIdFromObject
local Policies = policies.Policies
local hasOwn = require(script.Parent.helpers).hasOwn
local canonicalStringify = require(script.Parent["object-canon"]).canonicalStringify
local u116 = {addTypename = true, resultCaching = true, dataIdFromObject = defaultDataIdFromObject}
u116.typePolicies = {}
local v2 = {__index = ApolloCache}
local u121 = setmetatable(
    {},
    v2
)
u121.__index = u121

function u121.new(a1)
    -- Line: 199
    -- upvalues: ApolloCache (val), u121 (val), Set (val), Map (val), makeVar (val), Object (val), u116 (val)
    -- upvalues: Policies (val)
    local v1 = ApolloCache.new()
    local v2 = setmetatable(v1, u121)

    if a1 == nil then
        a1 = {}
    end

    v2.watches = Set.new()
    v2.typenameDocumentCache = Map.new(nil)
    v2.makeVar = makeVar
    v2.txCount = 0
    v2.config = Object.assign(
        {},
        u116,
        a1
    )
    v2.addTypename = v2.config.addTypename
    v2.policies = Policies.new({
        cache = v2,
        dataIdFromObject = v2.config.dataIdFromObject,
        possibleTypes = v2.config.possibleTypes,
        typePolicies = v2.config.typePolicies,
    })

    v2:init()

    return v2
end

function u121:init() -- Line: 227; upvalues: EntityStore_Root (val)
    self.data = EntityStore_Root.new({policies = self.policies, resultCaching = self.config.resultCaching})
    self.optimisticData = self.data.stump

    self:resetResultCache()
end

function u121:resetResultCache(a2)
    -- Line: 247
    -- upvalues: StoreReader (val), StoreWriter (val), wrap (val), supportsResultCaching (val), canonicalStringify (val)
    -- upvalues: Set (val)
    -- types: self: table, a2: boolean?
    local storeReader = self.storeReader
    local new = StoreReader.new
    local v1 = {
        cache = self,
        addTypename = self.addTypename,
        resultCacheMaxSize = self.config.resultCacheMaxSize,
        canon = if not a2 then if not storeReader then nil else storeReader.canon else nil,
    }
    self.storeReader = new(v1)
    self.storeWriter = StoreWriter.new(self, self.storeReader)
    local v2 = {
        max = self.config.resultCacheMaxSize,
        makeCacheKey = function(a1, a2) -- Line: 268; upvalues: self (ref), supportsResultCaching (upval), canonicalStringify (upval)
            local optimisticData = if not a2.optimistic then self.data else self.optimisticData

            if not supportsResultCaching(optimisticData) then
                return
            end

            local optimistic = a2.optimistic
            local rootId = a2.rootId
            local variables = a2.variables

            return optimisticData:makeCacheKey(
                a2.query,
                a2.callback,
                (canonicalStringify({optimistic = optimistic, rootId = rootId, variables = variables}))
            )
        end,
    }
    self.maybeBroadcastWatch = wrap(
        function(a1, a2, a3) -- Line: 264; upvalues: self (ref)
            return self:broadcastWatch(a2, a3)
        end,
        v2,
        self
    )

    Set.new({self.data.group, self.optimisticData.group}):forEach(function(a1) -- Line: 304
        return a1:resetCaching()
    end)
end

function u121.restore(a1, a2) -- Line: 309
    a1:init()

    if a2 then
        a1.data:replace(a2)
    end

    return a1
end

function u121:extract(a2) -- Line: 322; types: self: table, a2: boolean?
    if a2 == nil then
        a2 = false
    end

    if a2 then
        return self.optimisticData:extract()
    end

    return self.data:extract()
end

function u121.read(a1, a2) -- Line: 334; upvalues: Object (val), NULL (val), instanceof (val), MissingFieldError (val)
    local returnPartialData = if a2.returnPartialData ~= nil then a2.returnPartialData else false
    local success, err = pcall(function()
        -- Line: 349
        -- upvalues: a1 (val), Object (upval), a2 (val), returnPartialData (ref), NULL (upval)
        local storeReader = a1.storeReader
        local assign = Object.assign
        local v1 = {}
        local optimisticData = a2.optimistic and a1.optimisticData or a1.data
        v1.store = optimisticData
        v1.config = a1.config
        v1.returnPartialData = returnPartialData

        return storeReader:diffQueryAgainstStore(
            (assign(
                {},
                a2,
                v1
            ))
        ).result or NULL
    end)

    if not success then
        if instanceof(err, MissingFieldError) then
            return NULL
        end

        error(err)
    end

    return err
end

function u121.write(a1, a2) -- Line: 374
    local success, err = pcall(function() -- Line: 376; upvalues: a1 (ref), a2 (val)
        local v1 = a1
        v1.txCount = v1.txCount + 1

        return a1.storeWriter:writeToStore(a1.data, a2)
    end)
    a1.txCount = a1.txCount - 1

    if a1.txCount == 0 and a2.broadcast ~= false then
        a1:broadcastWatches()
    end

    if not success then
        error(err)
    end

    return err
end

function u121:modify(a2) -- Line: 394; upvalues: hasOwn (val)
    if hasOwn(a2, "id") and not a2.id then
        return false
    end

    local optimisticData = if not a2.optimistic then self.data else self.optimisticData
    local success, err = pcall(function() -- Line: 419; upvalues: self (ref), optimisticData (ref), a2 (val)
        local v1 = self
        v1.txCount = v1.txCount + 1

        return optimisticData:modify(a2.id or "ROOT_QUERY", a2.fields)
    end)
    self.txCount = self.txCount - 1

    if self.txCount == 0 and a2.broadcast ~= false then
        self:broadcastWatches()
    end

    if not success then
        error(err)
    end

    return err
end

function u121:diff(a2) -- Line: 439; upvalues: Object (val)
    local storeReader = self.storeReader
    local assign = Object.assign
    local v1 = {}
    local optimisticData = a2.optimistic and self.optimisticData or self.data
    v1.store = optimisticData
    v1.rootId = a2.id or "ROOT_QUERY"
    v1.config = self.config

    return storeReader:diffQueryAgainstStore(
        (assign(
            {},
            a2,
            v1
        ))
    )
end

function u121.watch(a1, a2) -- Line: 449; upvalues: recallCache (val), forgetCache (val)
    if a1.watches.size == 0 then
        recallCache(a1)
    end

    a1.watches:add(a2)

    if a2.immediate then
        a1:maybeBroadcastWatch(a2)
    end

    return function() -- Line: 470; upvalues: a1 (ref), a2 (val), forgetCache (upval)
        if a1.watches:delete(a2) and a1.watches.size == 0 then
            forgetCache(a1)
        end

        a1.maybeBroadcastWatch:forget(a2)
    end
end

function u121:gc(a2) -- Line: 486; upvalues: canonicalStringify (val); types: self: table, a2: table?
    canonicalStringify:reset()

    local v1 = self.optimisticData:gc()

    if a2 and self.txCount == 0 then
        if a2.resetResultCache then
            self:resetResultCache(a2.resetResultIdentities)
            return v1
        end

        if a2.resetResultIdentities then
            self.storeReader:resetCanon()
        end
    end

    return v1
end

function u121:retain(a2, a3) -- Line: 518; types: self: table, a2: string, a3: boolean?
    if a3 then
        return self.optimisticData:retain(a2)
    end

    return self.data:retain(a2)
end

function u121:release(a2, a3) -- Line: 533; types: self: table, a2: string, a3: boolean?
    if a3 then
        return self.optimisticData:release(a2)
    end

    return self.data:release(a2)
end

function u121:identify(a2) -- Line: 549; upvalues: isReference (val)
    if isReference(a2) then
        return a2.__ref
    end

    return self.policies:identify(a2)[1]
end

function u121:evict(a2) -- Line: 557; upvalues: hasOwn (val), Object (val)
    if not a2.id then
        if hasOwn(a2, "id") then
            return false
        end

        a2 = Object.assign(
            table.clone(a2),
            {id = "ROOT_QUERY"}
        )
    end

    local success, err = pcall(function() -- Line: 572; upvalues: self (ref), a2 (ref)
        local v1 = self
        v1.txCount = v1.txCount + 1
        local v2 = a2

        return self.optimisticData:evict(v2)
    end)
    self.txCount = self.txCount - 1

    if self.txCount == 0 and a2.broadcast ~= false then
        self:broadcastWatches()
    end

    if not success then
        error(err)
    end

    return err
end

function u121:reset() -- Line: 594; upvalues: canonicalStringify (val), Promise (val)
    self:init()
    self:broadcastWatches()
    canonicalStringify:reset()

    return Promise.delay(0)
end

function u121.removeOptimistic(a1, a2) -- Line: 601; types: a1: table, a2: string
    local v1 = a1.optimisticData:removeLayer(a2)

    if v1 ~= a1.optimisticData then
        a1.optimisticData = v1
        a1:broadcastWatches()
    end
end

function u121:batch(a2) -- Line: 609; upvalues: Set (val), Object (val)
    local v1
    local optimistic = if a2.optimistic ~= nil then a2.optimistic else true
    local removeOptimistic = a2.removeOptimistic
    local onWatchUpdated = a2.onWatchUpdated

    local function perform(a1) -- Line: 614; upvalues: self (ref), a2 (val)
        local data = self.data
        local optimisticData = self.optimisticData
        local v1 = self
        v1.txCount = v1.txCount + 1

        if a1 then
            self.optimisticData = a1
            self.data = self.optimisticData
        end

        local success, err = pcall(a2.update, a2, self)
        local v2 = self
        v2.txCount = v2.txCount - 1
        self.data = data
        self.optimisticData = optimisticData

        if not success then
            error(err)
        end
    end

    local u12 = Set.new()

    if onWatchUpdated and self.txCount == 0 then
        v1 = Object.assign(
            table.clone(a2),
            {
                onWatchUpdated = function(a1, a2) -- Line: 651; upvalues: u12 (val)
                    u12:add(a2)
                    return false
                end,
            }
        )
        self:broadcastWatches(v1)
    end

    if typeof(optimistic) == "string" then
        self.optimisticData = self.optimisticData:addLayer(optimistic, perform)
    elseif optimistic ~= false then
        perform()
    else
        perform(self.data)
    end

    if typeof(removeOptimistic) == "string" then
        self.optimisticData = self.optimisticData:removeLayer(removeOptimistic)
    end

    if not onWatchUpdated or not (0 < u12.size) then
        self:broadcastWatches(a2)
    else
        v1 = Object.assign(
            table.clone(a2),
            {
                onWatchUpdated = function(a1, a2, a3) -- Line: 687; upvalues: onWatchUpdated (val), u12 (val)
                    local v1 = onWatchUpdated(a1, a2, a3)

                    if v1 ~= false then
                        u12:delete(a2)
                    end

                    return v1
                end,
            }
        )
        self:broadcastWatches(v1)

        if 0 < u12.size then
            u12:forEach(function(a1) -- Line: 703; upvalues: self (ref)
                return self.maybeBroadcastWatch:dirty(a1)
            end)
        end
    end
end

function u121.performTransaction(a1, a2, a3) -- Line: 724; upvalues: NULL (val); types: a1: table, a2: function
    return a1:batch({
        update = function(a1, ...) -- Line: 727; upvalues: a2 (val)
            return a2(...)
        end,
        optimistic = a3 or a3 ~= NULL,
    })
end

function u121.transformDocument(a1, a2) -- Line: 736; upvalues: addTypenameToDocument (val)
    if not a1.addTypename then
        return a2
    end

    local v1 = a1.typenameDocumentCache:get(a2)

    if not v1 then
        v1 = addTypenameToDocument(a2)
        a1.typenameDocumentCache:set(a2, v1)
        a1.typenameDocumentCache:set(v1, v1)
    end

    return v1
end

function u121:broadcastWatches(a2) -- Line: 752
    if self.txCount == 0 then
        self.watches:forEach(function(a1) -- Line: 755; upvalues: self (val), a2 (val)
            return self:maybeBroadcastWatch(a1, a2)
        end)
    end
end

function u121:broadcastWatch(a2, a3) -- Line: 767; upvalues: equal (val)
    local lastDiff = a2.lastDiff
    local v1 = self:diff({query = a2.query, variables = a2.variables, optimistic = a2.optimistic})

    if a3 then
        if a2.optimistic and typeof(a3.optimistic) == "string" then
            v1.fromOptimisticTransaction = true
        end

        local onWatchUpdated = a3.onWatchUpdated

        if onWatchUpdated and onWatchUpdated(self, a2, v1, lastDiff) == false then
            return
        end
    end

    if not lastDiff or not equal(lastDiff.result, v1.result) then
        a2.lastDiff = v1
        a2:callback(a2.lastDiff, lastDiff)
    end
end

v1.InMemoryCache = u121

return v1