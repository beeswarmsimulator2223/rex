-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.cache.inmemory.readFromStore
-- Decompile time: 27.02 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local Boolean = LuauPolyfill.Boolean
local Set = LuauPolyfill.Set
local WeakMap = LuauPolyfill.WeakMap
local HttpService = game:GetService("HttpService")
local NULL = require(Parent_2.utilities).NULL
local assertSelectionSetForIdValue = nil
local v1 = {}

require(Parent.GraphQL)

local wrap = (require(Parent_2.optimism)).wrap
local invariant_2 = require(Parent_2.jsutils.invariant)
local invariant = invariant_2.invariant
local InvariantError = invariant_2.InvariantError
local utilities = require(script.Parent.Parent.Parent.utilities)
local isField = utilities.isField
local resultKeyNameFromField = utilities.resultKeyNameFromField
local isReference = utilities.isReference
local makeReference = utilities.makeReference
local createFragmentMap = utilities.createFragmentMap
local shouldInclude = utilities.shouldInclude
local addTypenameToDocument = utilities.addTypenameToDocument
local getDefaultValues = utilities.getDefaultValues
local getFragmentDefinitions = utilities.getFragmentDefinitions
local getMainDefinition = utilities.getMainDefinition
local getQueryDefinition = utilities.getQueryDefinition
local mergeDeepArray = utilities.mergeDeepArray
local getFragmentFromSelection = utilities.getFragmentFromSelection
local maybeDeepFreeze = utilities.maybeDeepFreeze
local isNonNullObject = utilities.isNonNullObject
local canUseWeakMap = utilities.canUseWeakMap

require(script.Parent.Parent.core.types.Cache)
require(script.Parent.types)

local entityStore = require(script.Parent.entityStore)
local maybeDependOnExistenceOfEntity = entityStore.maybeDependOnExistenceOfEntity
local supportsResultCaching = entityStore.supportsResultCaching
local getTypenameFromStoreObject = require(script.Parent.helpers).getTypenameFromStoreObject

require(script.Parent.policies)

local MissingFieldError = (require(script.Parent.Parent.core.types.common)).MissingFieldError
local v2 = require(script.Parent["object-canon"])
local canonicalStringify = v2.canonicalStringify
local ObjectCanon = v2.ObjectCanon

local function missingFromInvariant(a1, a2) -- Line: 114; upvalues: MissingFieldError (val), Array (val)
    return MissingFieldError.new(a1.message, Array.slice(a2.path), a2.query, a2.variables)
end

local function execSelectionSetKeyArgs(a1) -- Line: 147; types: a1: table
    return {
        a1.selectionSet,
        a1.objectOrReference,
        a1.context,
        a1.context.canonizeResults,
    }
end

local u109 = {}
u109.__index = u109

function u109.resetCanon(a1) -- Line: 195; upvalues: ObjectCanon (val)
    a1.canon = ObjectCanon.new()
end

local function makeSelectionSetCacheKey(a1, a2, a3, a4, a5)
    -- Line: 200
    -- upvalues: supportsResultCaching (val), isReference (val)
    if supportsResultCaching(a4.store) then
        return a4.store:makeCacheKey(a2, isReference(a3) and a3.__ref or a3, a4.varString, a5)
    end

    return nil
end

local function makeSubSelectedCacheKey(a1, a2) -- Line: 212; upvalues: supportsResultCaching (val)
    local field = a2.field
    local array = a2.array
    local context = a2.context

    if supportsResultCaching(context.store) then
        return context.store:makeCacheKey(field, array, context.varString)
    end

    return nil
end

function u109.new(a1)
    -- Line: 221
    -- upvalues: u109 (val), WeakMap (val), Object (val), ObjectCanon (val), wrap (val)
    -- upvalues: maybeDependOnExistenceOfEntity (val), makeSelectionSetCacheKey (val), makeSubSelectedCacheKey (val)
    -- types: a1: table
    local u4 = setmetatable(
        {},
        u109
    )
    u4.knownResults = WeakMap.new()
    u4.config = Object.assign(
        table.clone(a1),
        {addTypename = a1.addTypename ~= false}
    )
    local canon = a1.canon or ObjectCanon.new()
    u4.canon = canon
    local v1 = {
        max = u4.config.resultCacheMaxSize,
        keyArgs = function(a1, ...) -- Line: 271
            local v1 = ...
            return {
                v1.selectionSet,
                v1.objectOrReference,
                v1.context,
                v1.context.canonizeResults,
            }
        end,
        makeCacheKey = makeSelectionSetCacheKey,
    }
    u4.executeSelectionSet = wrap(
        function(a1, a2) -- Line: 236; upvalues: u4 (val), Object (upval), maybeDependOnExistenceOfEntity (upval)
            local canonizeResults = a2.context.canonizeResults
            local v1 = {
                a2.selectionSet,
                a2.objectOrReference,
                a2.context,
                a2.context.canonizeResults,
            }
            v1[4] = not canonizeResults
            local v2 = u4.executeSelectionSet:peek((table.unpack(v1)))

            if v2 == nil then
                maybeDependOnExistenceOfEntity(a2.context.store, a2.enclosingRef.__ref)
                return u4:execSelectionSetImpl(a2)
            end

            if canonizeResults then
                return Object.assign(
                    table.clone(v2),
                    {result = u4.canon:admit(v2.result)}
                )
            end

            return v2
        end,
        v1,
        u4
    )
    v1 = {max = u4.config.resultCacheMaxSize, makeCacheKey = makeSubSelectedCacheKey}
    u4.executeSubSelectedArray = wrap(
        function(a1, a2) -- Line: 281; upvalues: maybeDependOnExistenceOfEntity (upval), u4 (val); types: a2: table
            maybeDependOnExistenceOfEntity(a2.context.store, a2.enclosingRef.__ref)
            return u4:execSubSelectedArrayImpl(a2)
        end,
        v1,
        u4
    )

    return u4
end

function u109.diffQueryAgainstStore(a1, a2)
    -- Line: 301
    -- upvalues: Object (val), getDefaultValues (val), getQueryDefinition (val), makeReference (val)
    -- upvalues: getMainDefinition (val), canonicalStringify (val), createFragmentMap (val)
    -- upvalues: getFragmentDefinitions (val)
    local store = a2.store
    local query = a2.query
    local rootId = a2.rootId
    local variables = a2.variables
    local returnPartialData = a2.returnPartialData
    local canonizeResults = a2.canonizeResults

    if rootId == nil then
        rootId = "ROOT_QUERY"
    end

    if returnPartialData == nil then
        returnPartialData = true
    end

    if canonizeResults == nil then
        canonizeResults = true
    end

    local policies = a1.config.cache.policies
    local v1 = Object.assign(
        {},
        getDefaultValues(getQueryDefinition(query)),
        variables
    )
    local v2 = makeReference(rootId)
    local v3 = a1:executeSelectionSet({
        selectionSet = getMainDefinition(query).selectionSet,
        objectOrReference = v2,
        enclosingRef = v2,
        context = {
            store = store,
            query = query,
            policies = policies,
            variables = v1,
            varString = canonicalStringify(v1),
            canonizeResults = canonizeResults,
            fragmentMap = createFragmentMap(getFragmentDefinitions(query)),
            path = {},
        },
    })
    local missing = v3.missing and #v3.missing > 0

    if missing and not returnPartialData then
        error(v3.missing[1])
    end

    return {result = v3.result, missing = v3.missing, complete = not missing}
end

function u109.isFresh(a1, a2, a3, a4, a5)
    -- Line: 349
    -- upvalues: supportsResultCaching (val)
    -- types: a1: table, a2: table
    if supportsResultCaching(a5.store) and a1.knownResults:get(a2) == a4 then
        local v1 = a1.executeSelectionSet:peek(a4, a3, a5, (a1.canon:isKnown(a2)))

        if v1 and a2 == v1.result then
            return true
        end
    end

    return false
end

function u109:execSelectionSetImpl(a2)
    -- Line: 375
    -- upvalues: missingFromInvariant (val), InvariantError (val), NULL (val), Set (val), shouldInclude (val)
    -- upvalues: isField (val), resultKeyNameFromField (val), addTypenameToDocument (val), isReference (val)
    -- upvalues: HttpService (val), Array (val), invariant (val), getFragmentFromSelection (val), mergeDeepArray (val)
    -- upvalues: maybeDeepFreeze (val)
    -- types: self: table, a2: table
    local result_2, v1, v2, v3, v4
    local selectionSet = a2.selectionSet
    local objectOrReference = a2.objectOrReference
    local enclosingRef = a2.enclosingRef
    local context = a2.context

    if objectOrReference.__ref
        and not context.policies.rootTypenamesById[objectOrReference.__ref]
        and not context.store:has(objectOrReference.__ref) then
        return {
            result = self.canon.empty,
            missing = {
                missingFromInvariant(InvariantError.new(("Dangling reference to missing %s object"):format(objectOrReference.__ref)), context),
            },
        }
    end

    local variables = context.variables
    local policies = context.policies
    local store_2 = context.store
    local v5 = {}
    local u433 = {result = NULL}
    local v6 = store_2:getFieldValue(objectOrReference, "__typename")

    if self.config.addTypename
        and type(v6) == "string"
        and not policies.rootIdsByTypename[v6] then
        table.insert(
            v5,
            {__typename = v6}
        )
    end

    local function getMissing() -- Line: 412; upvalues: u433 (val)
        if not u433.missing then
            u433.missing = {}
        end

        return u433.missing
    end

    local function handleMissing(a1) -- Line: 421; upvalues: u433 (val); types: a1: table
        if a1.missing then
            if not u433.missing then
                u433.missing = {}
            end

            for i, j in a1.missing do
                table.insert(u433.missing, j)
            end
        end

        return a1.result
    end

    local v7 = Set.new(selectionSet.selections)
    local v8 = nil
    local v9 = nil
    local v10 = self

    for i, j in v7, v8, v9 do
        if shouldInclude(j, variables) then
            if not isField(j) then
                v1 = getFragmentFromSelection(j, context.fragmentMap)

                if v1 and policies:fragmentMatches(v1, v6) then
                    Array.forEach(v1.selectionSet.selections, v7.add, v7)
                end
            else
                v3 = {
                    fieldName = j.name.value,
                    field = j,
                    variables = context.variables,
                    from = objectOrReference,
                }
                result_2 = policies:readField(v3, context)
                v2 = resultKeyNameFromField(j)

                table.insert(context.path, v2)

                if result_2 ~= nil then
                    if Array.isArray(result_2) then
                        v3 = v10:executeSubSelectedArray({
                            field = j,
                            array = result_2,
                            enclosingRef = enclosingRef,
                            context = context,
                        })

                        if v3.missing then
                            if not u433.missing then
                                u433.missing = {}
                            end

                            for m, i5 in v3.missing do
                                table.insert(u433.missing, i5)
                            end
                        end

                        result_2 = v3.result
                    elseif j.selectionSet then
                        if result_2 ~= NULL then
                            v4 = {selectionSet = j.selectionSet, objectOrReference = result_2}
                            v4.enclosingRef = isReference(result_2) and result_2 or enclosingRef
                            v4.context = context
                            v3 = v10:executeSelectionSet(v4)

                            if v3.missing then
                                if not u433.missing then
                                    u433.missing = {}
                                end

                                for k, n in v3.missing do
                                    table.insert(u433.missing, n)
                                end
                            end

                            result_2 = v3.result
                        end
                    elseif context.canonizeResults then
                        result_2 = v10.canon:pass(result_2)
                    end
                elseif not addTypenameToDocument:added(j) then
                    if not u433.missing then
                        u433.missing = {}
                    end

                    table.insert(u433.missing, (missingFromInvariant(InvariantError.new(("Can't find field '%s' on %s"):format(j.name.value, isReference(objectOrReference) and objectOrReference.__ref .. " object" or "object " .. HttpService:JSONEncode(objectOrReference))), context)))
                end

                if result_2 ~= nil then
                    table.insert(
                        v5,
                        {[v2] = result_2}
                    )
                end

                v3 = table.remove(context.path) == v2

                if not v3 then
                    invariant(v3)
                end
            end
        end
    end

    local v11 = mergeDeepArray(v5)

    if not context.canonizeResults then
        u433.result = maybeDeepFreeze(v11)
    else
        u433.result = v10.canon:admit(v11)
    end

    v10.knownResults:set(u433.result, selectionSet)

    return u433
end

function u109:execSubSelectedArrayImpl(a2)
    -- Line: 553
    -- upvalues: invariant (val), Array (val), NULL (val), Boolean (val), isReference (val)
    -- upvalues: assertSelectionSetForIdValue (ref)
    -- types: self: table, a2: table
    local field = a2.field
    local array = a2.array
    local enclosingRef = a2.enclosingRef
    local context = a2.context
    local u6 = nil

    local function handleMissing(a1, a2)
        -- Line: 558
        -- upvalues: u6 (ref), invariant (upval), context (val)
        -- types: a1: table, a2: number
        if a1.missing then
            u6 = u6 or {}
            local missing = a1.missing
            local v1 = #missing

            for i = 1, v1 do
                table.insert(u6, missing[i])
            end
        end

        invariant(table.remove(context.path) == a2)

        return a1.result
    end

    if field.selectionSet then
        array = Array.filter(
            array,
            function(a1) -- Line: 577; upvalues: context (val)
                return context.store:canRead(a1)
            end
        )
    end

    local v1 = Array.map(
        array,
        function(a1, a2)
            -- Line: 582
            -- upvalues: NULL (upval), context (val), Array (upval), handleMissing (val), self (val), field (val)
            -- upvalues: enclosingRef (val), Boolean (upval), isReference (upval), assertSelectionSetForIdValue (upval)
            -- upvalues: invariant (upval)
            -- types: a2: number
            if a1 == NULL then
                return NULL
            end

            table.insert(context.path, a2)

            if Array.isArray(a1) and #a1 > 0 then
                return (handleMissing(
                    self:executeSubSelectedArray({field = field, array = a1, enclosingRef = enclosingRef, context = context}),
                    a2
                ))
            end

            if Boolean.toJSBoolean(field.selectionSet) then
                local v1 = {selectionSet = field.selectionSet, objectOrReference = a1}
                v1.enclosingRef = isReference(a1) and a1 or enclosingRef
                v1.context = context

                return (handleMissing(self:executeSelectionSet(v1), a2))
            end

            if _G.__DEV__ then
                assertSelectionSetForIdValue(context.store, field, a1)
            end

            local v2 = table.remove(context.path) == a2

            if not v2 then
                invariant(v2)
            end

            return a1
        end
    )

    return {
        result = if not context.canonizeResults then v1 else self.canon:admit(v1),
        missing = u6,
    }
end

v1.StoreReader = u109

function assertSelectionSetForIdValue(a1, a2, a3)
    -- Line: 643
    -- upvalues: Set (val), isNonNullObject (val), invariant (val), isReference (val), getTypenameFromStoreObject (val)
    -- upvalues: Array (val), Object (val)
    if not a2.selectionSet then
        local v1, value
        local v2 = Set.new({a3})

        for i, j in v2 do
            if isNonNullObject(j) then
                v1 = getTypenameFromStoreObject(a1, j) or "nil"
                value = a2.name.value

                invariant(not isReference(j), ("Missing selection set for object of type %s returned for query field %s"):format(v1, value))
                Array.forEach(Object.values(j), v2.add, v2)
            end
        end
    end
end

return v1