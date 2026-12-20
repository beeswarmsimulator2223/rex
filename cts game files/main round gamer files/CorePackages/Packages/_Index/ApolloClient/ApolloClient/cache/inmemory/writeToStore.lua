-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.cache.inmemory.writeToStore
-- Decompile time: 30.28 ms

local __DEV__ = _G.__DEV__
local v1 = {}
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local Map = LuauPolyfill.Map
local Set = LuauPolyfill.Set
local Array = LuauPolyfill.Array
local NULL = require(Parent_2.utilities).NULL
local HttpService = game:GetService("HttpService")

require(Parent.GraphQL)

local invariant_2 = require(Parent_2.jsutils.invariant)
local invariant = invariant_2.invariant
local InvariantError = invariant_2.InvariantError
local equal = require(Parent_2.jsutils.equal)
local objectKeysForEach = require(Parent_2.luaUtils.objectKeysForEach)
local utilities = require(Parent_2.utilities)
local createFragmentMap = utilities.createFragmentMap
local getFragmentFromSelection = utilities.getFragmentFromSelection
local getDefaultValues = utilities.getDefaultValues
local getFragmentDefinitions = utilities.getFragmentDefinitions
local getOperationDefinition = utilities.getOperationDefinition
local getTypenameFromResult = utilities.getTypenameFromResult
local makeReference = utilities.makeReference
local isField = utilities.isField
local resultKeyNameFromField = utilities.resultKeyNameFromField
local isReference = utilities.isReference
local shouldInclude = utilities.shouldInclude
local cloneDeep = utilities.cloneDeep
local addTypenameToDocument = utilities.addTypenameToDocument

require(script.Parent.types)

local helpers = require(script.Parent.helpers)
local makeProcessedFieldsMerger = helpers.makeProcessedFieldsMerger
local fieldNameFromStoreName = helpers.fieldNameFromStoreName
local storeValueIsStoreObject = helpers.storeValueIsStoreObject

require(script.Parent.entityStore)
require(script.Parent.Parent.core.types.Cache)

local canonicalStringify = require(script.Parent["object-canon"]).canonicalStringify
require(script.Parent.writeToStore_types)

local warnAboutDataLoss = nil
local getChildMergeTree = nil
local maybeRecycleChildMergeTree = nil
local mergeMergeTrees = nil
local mergeTreeIsEmpty = nil
local u100 = {}
u100.__index = u100

function u100.new(a1, a2) -- Line: 138; upvalues: u100 (val)
    local v1 = setmetatable(
        {},
        u100
    )
    v1.cache = a1
    v1.reader = a2

    return v1
end

function u100.writeToStore(a1, a2, a3)
    -- Line: 145
    -- upvalues: getOperationDefinition (val), makeProcessedFieldsMerger (val), Object (val), getDefaultValues (val)
    -- upvalues: canonicalStringify (val), createFragmentMap (val), getFragmentDefinitions (val), Map (val)
    -- upvalues: isReference (val), InvariantError (val), HttpService (val), makeReference (val), __DEV__ (val)
    -- upvalues: fieldNameFromStoreName (val), Set (val), isField (val), objectKeysForEach (val)
    -- upvalues: warnAboutDataLoss (ref)
    local query = a3.query
    local result = a3.result
    local dataId = a3.dataId
    local variables = a3.variables
    local overwrite = a3.overwrite
    local v1 = getOperationDefinition(query)
    local u12 = makeProcessedFieldsMerger()
    local v2 = Object.assign(getDefaultValues(v1), variables)
    local u21 = {clientOnly = false, store = a2}
    u21.written = {}

    function u21.merge(a1, a2) -- Line: 159; upvalues: u12 (val)
        return u12:merge(a1, a2)
    end

    u21.variables = v2
    u21.varString = canonicalStringify(v2)
    u21.fragmentMap = createFragmentMap(getFragmentDefinitions(query))
    u21.overwrite = overwrite or false
    u21.incomingById = Map.new(nil)
    local v3 = a1:processSelectionSet({
        result = result or {},
        dataId = dataId,
        selectionSet = v1.selectionSet,
        mergeTree = {map = Map.new(nil)},
        context = u21,
    })

    if not isReference(v3) then
        error(InvariantError.new(("Could not identify object %s"):format((HttpService:JSONEncode(result)))))
    end

    u21.incomingById:forEach(function(a1_2, a2_2)
        -- Line: 192
        -- upvalues: makeReference (upval), a1 (val), u21 (val), isReference (upval), __DEV__ (upval)
        -- upvalues: fieldNameFromStoreName (upval), Set (upval), isField (upval), objectKeysForEach (upval)
        -- upvalues: warnAboutDataLoss (upval), a2 (val)
        local fields = a1_2.fields
        local mergeTree = a1_2.mergeTree
        local selections = a1_2.selections
        local u7 = makeReference(a2_2)

        if 0 < mergeTree.map.size then
            local v1 = a1:applyMerges(mergeTree, u7, fields, u21)

            if isReference(v1) then
                return
            end

            fields = v1
        end

        if __DEV__ and not u21.overwrite then
            local u26 = nil

            local function hasSelectionSet(a1)
                -- Line: 215
                -- upvalues: u26 (ref), fieldNameFromStoreName (upval)
                -- types: a1: string
                return u26:has((fieldNameFromStoreName(a1)))
            end

            u26 = Set.new()

            selections:forEach(function(a1) -- Line: 219; upvalues: isField (upval), u26 (ref)
                if isField(a1) and a1.selectionSet then
                    u26:add(a1.name.value)
                end
            end)

            local function hasMergeFunction(a1) -- Line: 227; upvalues: mergeTree (val); types: a1: string
                local v1 = mergeTree.map:get(a1)
                local v2 = false

                if v1 ~= nil then
                    v2 = false

                    if v1.info ~= nil then
                        v2 = v1.info.merge ~= nil
                    end
                end

                return v2
            end

            objectKeysForEach(
                fields,
                function(a1)
                    -- Line: 233
                    -- upvalues: u26 (ref), fieldNameFromStoreName (upval), mergeTree (val), warnAboutDataLoss (upval)
                    -- upvalues: u7 (val), fields (ref), u21 (upval)
                    local v1 = u26

                    if v1:has((fieldNameFromStoreName(a1))) then
                        local v2 = mergeTree.map:get(a1)
                        v1 = false

                        if v2 ~= nil then
                            v1 = false

                            if v2.info ~= nil then
                                v1 = v2.info.merge ~= nil
                            end
                        end

                        if not v1 then
                            warnAboutDataLoss(u7, fields, a1, u21.store)
                        end
                    end
                end
            )
        end

        a2:merge(a2_2, fields)
    end)

    a2:retain(v3.__ref)

    return v3
end

function u100:processSelectionSet(a2)
    -- Line: 258
    -- upvalues: makeReference (val), Array (val), getTypenameFromResult (val), Set (val), shouldInclude (val)
    -- upvalues: isField (val), resultKeyNameFromField (val), getChildMergeTree (ref), isReference (val)
    -- upvalues: maybeRecycleChildMergeTree (ref), addTypenameToDocument (val), invariant (val), HttpService (val)
    -- upvalues: getFragmentFromSelection (val), mergeMergeTrees (ref)
    -- types: self: table, a2: table
    local __typename, clientOnly, v1, v2, v3, v4, v5, v6, v7, v8
    local dataId = a2.dataId
    local result = a2.result
    local selectionSet = a2.selectionSet
    local context = a2.context
    local mergeTree = a2.mergeTree
    local policies = self.cache.policies
    local v9, v10 = table.unpack(policies:identify(result, selectionSet, context.fragmentMap), 1, 2)
    local v11 = dataId or v9

    if type(v11) == "string" then
        if context.written[v11] == nil then
            context.written[v11] = {}
        else
            v1 = context.written[v11]
        end

        v2 = makeReference(v11)

        if 1 <= (Array.indexOf(v1, selectionSet)) then
            return v2
        end

        table.insert(v1, selectionSet)

        if self.reader ~= nil and self.reader:isFresh(result, v2, selectionSet, context) then
            return v2
        end
    end

    v1 = {}

    if v10 ~= nil then
        v1 = context.merge(v1, v10)
    end

    v2 = (if not v11 then v11 else policies.rootTypenamesById[v11])
        or getTypenameFromResult(result, selectionSet, context.fragmentMap)
            or (if not v11 then v11 else context.store:get(v11, "__typename"))

    if type(v2) == "string" then
        v1.__typename = v2
    end

    local v12 = Set.new(selectionSet.selections)
    local v13 = nil
    local v14 = nil

    for i, j in v12, v13, v14 do
        if shouldInclude(j, context.variables) then
            if not isField(j) then
                v3 = getFragmentFromSelection(j, context.fragmentMap)

                if v3 and policies:fragmentMatches(v3, v2, result, context.variables) then
                    Array.forEach(v3.selectionSet.selections, v12.add, v12)
                end
            else
                v4 = result[resultKeyNameFromField(j)]
                clientOnly = context.clientOnly
                context.clientOnly = clientOnly
                    or j.directives
                        and Array.some(
                            j.directives,
                            function(a1) -- Line: 351
                                return a1.name.value == "client"
                            end
                        )

                if v4 ~= nil then
                    v5 = policies:getStoreFieldName({
                        typename = v2,
                        fieldName = j.name.value,
                        field = j,
                        variables = context.variables,
                    })
                    v6 = getChildMergeTree(mergeTree, v5)
                    v7 = self:processFieldValue(v4, j, context, v6)
                    __typename = nil

                    if j.selectionSet ~= nil then
                        __typename = context.store:getFieldValue(v7, "__typename")

                        if not __typename and isReference(v7) then
                            v8 = context.incomingById:get(v7.__ref)
                            __typename = if v8 == nil then nil else v8.fields.__typename
                        end
                    end

                    v8 = policies:getMergeFunction(v2, j.name.value, __typename)

                    if v8 == nil then
                        maybeRecycleChildMergeTree(mergeTree, v5)
                    else
                        v6.info = {field = j, typename = v2, merge = v8}
                    end

                    v1 = context.merge(
                        v1,
                        {[v5] = v7}
                    )
                elseif not context.clientOnly and not addTypenameToDocument:added(j) then
                    invariant.error((string.sub(("Missing field '%s' while writing result %s"):format(resultKeyNameFromField(j), (HttpService:JSONEncode(result))), 1, 1000)))
                end

                context.clientOnly = clientOnly
            end
        end
    end

    if type(v11) ~= "string" then
        return v1
    end

    local v15 = context.incomingById:get(v11)

    if not v15 then
        context.incomingById:set(
            v11,
            {fields = v1, mergeTree = mergeTree, selections = v12}
        )
    else
        v15.fields = context.merge(v15.fields, v1)
        v15.mergeTree = mergeMergeTrees(v15.mergeTree, mergeTree)

        v15.selections:forEach(v12.add, v12)

        v15.selections = v12
    end

    return makeReference(v11)
end

function u100:processFieldValue(a2, a3, a4, a5)
    -- Line: 497
    -- upvalues: NULL (val), __DEV__ (val), cloneDeep (val), Array (val), getChildMergeTree (ref)
    -- upvalues: maybeRecycleChildMergeTree (ref)
    if a3.selectionSet and a2 ~= NULL then
        if Array.isArray(a2) then
            return Array.map(
                a2,
                function(a1, a2)
                    -- Line: 517
                    -- upvalues: self (val), a3 (val), a4 (val), getChildMergeTree (upval), a5 (val)
                    -- upvalues: maybeRecycleChildMergeTree (upval)
                    local v1 = self:processFieldValue(a1, a3, a4, (getChildMergeTree(a5, a2)))
                    maybeRecycleChildMergeTree(a5, a2)

                    return v1
                end
            )
        end

        return self:processSelectionSet({result = a2, selectionSet = a3.selectionSet, context = a4, mergeTree = a5})
    end

    if __DEV__ then
        return cloneDeep(a2)
    end

    return a2
end

function u100:applyMerges(a2, a3, a4, a5, a6)
    -- Line: 532
    -- upvalues: isReference (val), Array (val), storeValueIsStoreObject (val), Map (val), invariant (val)
    -- upvalues: Boolean (val)
    if 0 < a2.map.size and not isReference(a4) then
        local u26 = if not (if Array.isArray(a4) then
            false
        else
            isReference(a3) or storeValueIsStoreObject(a3)) then
            nil
        else
            a3
        local u29 = a4

        if u26 ~= nil and not a6 then
            a6 = if not isReference(u26) then {u26} else {u26.__ref}
        end

        local u42 = nil

        local function getValue(a1, a2) -- Line: 590; upvalues: Array (upval), a5 (val)
            if not Array.isArray(a1) then
                return a5.store:getFieldValue(a1, (tostring(a2)))
            end

            if typeof(a2) == "number" then
                return a1[a2]
            end

            return nil
        end

        a2.map:forEach(function(a1, a2)
            -- Line: 602
            -- upvalues: u26 (val), Array (upval), a5 (val), u29 (val), a6 (ref), self (val), u42 (ref), Map (upval)
            -- upvalues: invariant (upval)
            local v1
            local v2 = if not Array.isArray(u26) then
                a5.store:getFieldValue(u26, (tostring(a2)))
            else
                if typeof(a2) ~= "number" then nil else u26[a2]

            if (if not Array.isArray(u29) then
                a5.store:getFieldValue(u29, (tostring(a2)))
            else
                if typeof(a2) ~= "number" then nil else u29[a2])
                == nil then
                return
            end

            if a6 ~= nil then
                table.insert(a6, a2)
            end

            local v3 = self:applyMerges(a1, v2, v1, a5, a6)

            if v3 ~= v1 then
                u42 = u42 or Map.new(nil)
                u42:set(a2, v3)
            end

            if a6 ~= nil then
                invariant(table.remove(a6, #a6) == a2)
            end
        end)

        if u42 ~= nil then
            a4 = table.clone(u29)
            u42:forEach(function(a1, a2) -- Line: 631; upvalues: a4 (ref)
                a4[a2] = a1
            end)
        end
    end

    if not a2.info then
        return a4
    end

    local policies = self.cache.policies
    local v1 = a4
    local info = a2.info
    local v2 = Boolean.toJSBoolean(a6) and a5.store:getStorage((table.unpack(a6)))
        or nil

    return (policies:runMergeFunction(a3, v1, info, a5, v2))
end

v1.StoreWriter = u100
local u106 = {}

function getChildMergeTree(a1, a2) -- Line: 656; upvalues: u106 (val), Map (val)
    local map = a1.map

    if not map:has(a2) then
        map:set(
            a2,
            table.remove(u106, #u106) or {map = Map.new(nil)}
        )
    end

    return (map:get(a2))
end

function mergeMergeTrees(a1, a2)
    -- Line: 666
    -- upvalues: mergeTreeIsEmpty (ref), Object (val), Map (val), Set (val), mergeMergeTrees (ref)
    if a1 ~= a2 and a2 ~= nil and not mergeTreeIsEmpty(a2) then
        if a1 ~= nil and not mergeTreeIsEmpty(a1) then
            local info = if not a1.info or not a2.info then
                a1.info or a2.info
            else
                Object.assign(table.clone(a1.info), a2.info)
            local size = if not (0 < a1.map.size) then
                a1.map.size
            else
                a2.map.size
            local map = if not (size > 0) then
                if not (0 < a1.map.size) then a2.map else a1.map
            else
                Map.new()
            local u42 = {info = info, map = map}

            if size > 0 then
                local u56 = Set.new(a2.map:keys())
                a1.map:forEach(function(a1, a2_2)
                    -- Line: 696
                    -- upvalues: u42 (val), mergeMergeTrees (upval), a2 (val), u56 (val)
                    u42.map:set(a2_2, (mergeMergeTrees(a1, (a2.map:get(a2_2)))))
                    u56:delete(a2_2)
                end)

                u56:forEach(function(a1_2)
                    -- Line: 701
                    -- upvalues: u42 (val), mergeMergeTrees (upval), a2 (val), a1 (val)
                    u42.map:set(a1_2, (mergeMergeTrees(a2.map:get(a1_2), (a1.map:get(a1_2)))))
                end)
            end

            return u42
        end

        return a2
    end

    return a1
end

function mergeTreeIsEmpty(a1) -- Line: 712
    local v1 = not a1

    if not v1 then
        local info = a1.info or 0 < a1.map.size
        v1 = not info
    end

    return v1
end

function maybeRecycleChildMergeTree(a1, a2) -- Line: 718; upvalues: mergeTreeIsEmpty (ref), u106 (val)
    local map = a1.map
    local v1 = map:get(a2)

    if v1 ~= nil and mergeTreeIsEmpty(v1) then
        table.insert(u106, v1)
        map:delete(a2)
    end
end

local u112 = Set.new()

function warnAboutDataLoss(a1, a2, a3, a4)
    -- Line: 733
    -- upvalues: isReference (val), equal (val), Array (val), Object (val), Boolean (val), fieldNameFromStoreName (val)
    -- upvalues: u112 (val), invariant (val), HttpService (val)
    -- types: a3: string
    local function getChild(a1) -- Line: 740; upvalues: a4 (val), a3 (val)
        local v1 = a4:getFieldValue(a1, a3)
        local v2 = false

        if typeof(v1) == "table" then
            v2 = v1
        end

        return v2
    end

    local v1 = a4:getFieldValue(a1, a3)
    local v2 = false

    if typeof(v1) == "table" then
        v2 = v1
    end

    if not v2 then
        return
    end

    local v3 = a4:getFieldValue(a2, a3)
    local u28 = false

    if typeof(v3) == "table" then
        u28 = v3
    end

    if not u28 or isReference(v2) or equal(v2, u28) then
        return
    end

    if Array.every(
        Object.keys(v2),
        function(a1) -- Line: 771; upvalues: a4 (val), u28 (val)
            local v1

            if a4:getFieldValue(u28, a1) ~= nil then
                v1 = true
            else
                v1 = false
            end

            return v1
        end
    ) then
        return
    end

    v3 = a4:getFieldValue(a1, "__typename")
    local v4 = Boolean.toJSBoolean(v3) and v3 or a4:getFieldValue(a2, "__typename")
    local v5 = fieldNameFromStoreName(a3)
    local v6 = ("%s.%s"):format(v4, v5)

    if u112:has(v6) then
        return
    end

    u112:add(v6)

    local u90 = {}

    if not Array.isArray(v2) and not Array.isArray(u28) then
        Array.forEach(
            {v2, u28},
            function(a1) -- Line: 794; upvalues: a4 (val), Array (upval), u90 (val)
                local v1 = a4:getFieldValue(a1, "__typename")

                if typeof(v1) == "string" and not Array.includes(u90, v1) then
                    table.insert(u90, v1)
                end
            end
        )
    end

    invariant.warn(("Cache data may be lost when replacing the %s field of a %s object.\n\n\tTo address this problem (which is not a bug in Apollo Client), %sdefine a custom merge function for the %s field, so InMemoryCache can safely merge these objects:\n\n\t  existing: %s\n\t  incoming: %s\n\n\tFor more information about these options, please refer to the documentation:\n\n\t  * Ensuring entity objects have IDs: https://go.apollo.dev/c/generating-unique-identifiers\n\t  * Defining custom merge functions: https://go.apollo.dev/c/merging-non-normalized-objects\n\t"):format(v5, v4, if not Boolean.toJSBoolean(#u90) then "" else "either ensure all objects of type " .. (Array.join(u90, " and ")) .. " have an ID or a custom merge function, or ", v6, string.sub(HttpService:JSONEncode(v2), 1, 1000), (string.sub(HttpService:JSONEncode(u28), 1, 1000))))
end

return v1