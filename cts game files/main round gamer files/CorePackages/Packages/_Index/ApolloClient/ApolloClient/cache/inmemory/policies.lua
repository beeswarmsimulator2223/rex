-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.cache.inmemory.policies
-- Decompile time: 32.33 ms

local keyObjEncode
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local HttpService = game:GetService("HttpService")
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local Set = LuauPolyfill.Set
local Map = LuauPolyfill.Map
local isCallable = require(Parent_2.luaUtils.isCallable)
local objectKeysForEach = require(Parent_2.luaUtils.objectKeysForEach)
local LuauRegExp = require(Parent.LuauRegExp)
local v1 = {}
local makeFieldFunctionOptions = nil
local makeMergeObjectsFunction = nil
local keyArgsFnFromSpecifier = nil
local keyFieldsFnFromSpecifier = nil
local makeAliasMap = nil
local computeKeyObject = nil

require(Parent.GraphQL)

local Trie = require(Parent_2.wry.trie).Trie
local invariant_2 = require(Parent_2.jsutils.invariant)
local invariant = invariant_2.invariant
local InvariantError = invariant_2.InvariantError
local utilities = require(script.Parent.Parent.Parent.utilities)
local getFragmentFromSelection = utilities.getFragmentFromSelection
local isField = utilities.isField
local getTypenameFromResult = utilities.getTypenameFromResult
local storeKeyNameFromField = utilities.storeKeyNameFromField
local argumentsObjectFromField = utilities.argumentsObjectFromField
local isReference = utilities.isReference
local getStoreKeyName = utilities.getStoreKeyName
local canUseWeakMap = utilities.canUseWeakMap
local isNonNullObject = utilities.isNonNullObject
local stringifyForDisplay = utilities.stringifyForDisplay
local helpers = require(script.Parent.helpers)
local hasOwnProperty = require(Parent_2.luaUtils.hasOwnProperty)
local fieldNameFromStoreName = helpers.fieldNameFromStoreName
local storeValueIsStoreObject = helpers.storeValueIsStoreObject
local selectionSetMatchesResult = helpers.selectionSetMatchesResult
local TypeOrFieldNameRegExp = helpers.TypeOrFieldNameRegExp
local cacheSlot = require(script.Parent.reactiveVars).cacheSlot

require(script.Parent.Parent.core.types.common)
require(script.Parent.writeToStore_types)
getStoreKeyName:setStringify((require(script.Parent["object-canon"])).canonicalStringify)
require(script.Parent.policies_types)

local function argsFromFieldSpecifier(a1) -- Line: 145; upvalues: argumentsObjectFromField (val)
    if a1.args ~= nil then
        return a1.args
    end

    if a1.field then
        return (argumentsObjectFromField(a1.field, a1.variables))
    end

    return nil
end

local function defaultDataIdFromObject(a1, a2, a3) -- Line: 159; upvalues: HttpService (val)
    local __typename = a2.__typename
    local id = a2.id
    local _id = a2._id

    if type(__typename) == "string" then
        if a3 then
            if id ~= nil then
                a3.keyObject = {id = id}
            elseif _id == nil then
                a3.keyObject = nil
            else
                a3.keyObject = {_id = _id}
            end
        end

        if id == nil then
            id = _id
        end

        if id ~= nil then
            local v1 = type(id)
            return string.format("%s:%s", __typename, if v1 == "number" then id else if v1 ~= "string" then HttpService:JSONEncode(id) else id)
        end
    end

    return nil
end

v1.defaultDataIdFromObject = defaultDataIdFromObject

local function nullKeyFieldsFn(a1) -- Line: 191
    return nil
end

local function simpleKeyArgsFn(a1, a2) -- Line: 194
    return a2.fieldName
end

local function mergeTrueFn(a1, a2, a3, a4) -- Line: 201
    return a4:mergeObjects(a2, a3)
end

local function mergeFalseFn(a1, a2, a3) -- Line: 205
    return a3
end

local u121 = {}
u121.__index = u121

function u121.new(a1)
    -- Line: 312
    -- upvalues: u121 (val), Map (val), Object (val), defaultDataIdFromObject (val)
    -- types: a1: table
    local v1 = setmetatable(
        {},
        u121
    )
    v1.typePolicies = {}
    v1.toBeAdded = {}
    v1.supertypeMap = Map.new(nil)
    v1.fuzzySubtypes = Map.new(nil)
    v1.cache = nil
    v1.rootIdsByTypename = {}
    v1.rootTypenamesById = {}
    v1.usingPossibleTypes = false
    v1.config = a1
    v1.config = Object.assign(
        {dataIdFromObject = defaultDataIdFromObject},
        a1
    )
    v1.cache = v1.config.cache

    v1:setRootTypename("Query")
    v1:setRootTypename("Mutation")
    v1:setRootTypename("Subscription")

    if a1.possibleTypes then
        v1:addPossibleTypes(a1.possibleTypes)
    end

    if a1.typePolicies then
        v1:addTypePolicies(a1.typePolicies)
    end

    return v1
end

function u121.identify(a1, a2, a3, a4)
    -- Line: 353
    -- upvalues: getTypenameFromResult (val), keyFieldsFnFromSpecifier (ref)
    local __typename, v1

    if (if not a3 then
        a2.__typename
    else
        if not a4 then a2.__typename else getTypenameFromResult(a2, a3, a4))
        == a1.rootTypenamesById.ROOT_QUERY then
        return {"ROOT_QUERY"}
    end

    local v2 = {typename = __typename, selectionSet = a3, fragmentMap = a4}
    local v3 = nil
    local v4 = if not __typename then __typename else a1:getTypePolicy(__typename)
    local keyFn = if not v4 then
        a1.config.dataIdFromObject
    else
        if not v4.keyFn then a1.config.dataIdFromObject else v4.keyFn

    while keyFn do
        v1 = keyFn(v4, a2, v2)

        if type(v1) ~= "table" then
            v3 = v1
            break
        else
            keyFn = keyFieldsFnFromSpecifier(v1)
        end
    end

    v3 = if not v3 then nil else tostring(v3)

    if v2.keyObject then
        return {v3, v2.keyObject}
    end

    return {v3}
end

function u121.addTypePolicies(a1, a2)
    -- Line: 425
    -- upvalues: objectKeysForEach (val), Object (val), hasOwnProperty (val)
    objectKeysForEach(
        a2,
        function(a1_2) -- Line: 427; upvalues: a2 (val), Object (upval), a1 (val), hasOwnProperty (upval)
            local v1 = a2[a1_2]
            local queryType = v1.queryType
            local mutationType = v1.mutationType
            local subscriptionType = v1.subscriptionType
            local v2 = Object.assign(
                {},
                v1,
                {
                    queryType = Object.None,
                    mutationType = Object.None,
                    subscriptionType = Object.None,
                }
            )

            if queryType then
                a1:setRootTypename("Query", a1_2)
            end

            if mutationType then
                a1:setRootTypename("Mutation", a1_2)
            end

            if subscriptionType then
                a1:setRootTypename("Subscription", a1_2)
            end

            if hasOwnProperty(a1.toBeAdded, a1_2) then
                table.insert(a1.toBeAdded[a1_2], v2)
                return
            end

            a1.toBeAdded[a1_2] = {v2}
        end
    )
end

function u121:updateTypePolicy(a2, a3)
    -- Line: 471
    -- upvalues: isCallable (val), mergeTrueFn (ref), mergeFalseFn (ref), nullKeyFieldsFn (val)
    -- upvalues: keyFieldsFnFromSpecifier (ref), objectKeysForEach (val), simpleKeyArgsFn (val)
    -- upvalues: keyArgsFnFromSpecifier (ref)
    -- types: self: table, a2: string
    local v1 = self:getTypePolicy(a2)
    local keyFields = a3.keyFields
    local fields = a3.fields

    local function setMerge(a1, a2)
        -- Line: 475
        -- upvalues: isCallable (upval), mergeTrueFn (upval), mergeFalseFn (upval)
        -- types: a1: table
        if isCallable(a2) then
            a1.merge = a2
            return
        end

        if a2 == true then
            a1.merge = mergeTrueFn
            return
        end

        if a2 == false then
            a1.merge = mergeFalseFn
            return
        end

        a1.merge = a1.merge
    end

    local merge = a3.merge

    if isCallable(merge) then
        v1.merge = merge
    elseif merge == true then
        v1.merge = mergeTrueFn
    elseif merge ~= false then
        v1.merge = v1.merge
    else
        v1.merge = mergeFalseFn
    end

    if keyFields ~= false then
        local v2 = type(keyFields)

        if v2 == "table" then
            v1.keyFn = keyFieldsFnFromSpecifier(keyFields)
        elseif v2 ~= "function" then
            v1.keyFn = v1.keyFn
        else
            v1.keyFn = keyFields
        end
    else
        v1.keyFn = nullKeyFieldsFn
    end

    if fields then
        objectKeysForEach(
            fields,
            function(a1)
                -- Line: 530
                -- upvalues: self (val), a2 (val), fields (val), simpleKeyArgsFn (upval), keyArgsFnFromSpecifier (upval)
                -- upvalues: isCallable (upval), mergeTrueFn (upval), mergeFalseFn (upval)
                local v1 = self:getFieldPolicy(a2, a1, true)
                local v2 = fields[a1]

                if type(v2) ~= "function" then
                    local keyArgs = v2.keyArgs
                    local read = v2.read
                    local merge = v2.merge

                    if keyArgs ~= false then
                        local v3 = type(keyArgs)

                        if v3 == "table" then
                            v1.keyFn = keyArgsFnFromSpecifier(keyArgs)
                        elseif v3 ~= "function" then
                            v1.keyFn = v1.keyFn
                        else
                            v1.keyFn = keyArgs
                        end
                    else
                        v1.keyFn = simpleKeyArgsFn
                    end

                    if type(read) == "function" then
                        v1.read = read
                    end

                    if isCallable(merge) then
                        v1.merge = merge
                    elseif merge == true then
                        v1.merge = mergeTrueFn
                    elseif merge ~= false then
                        v1.merge = v1.merge
                    else
                        v1.merge = mergeFalseFn
                    end
                else
                    v1.read = v2
                end

                if v1.read and v1.merge then
                    local keyFn = v1.keyFn or simpleKeyArgsFn
                    v1.keyFn = keyFn
                end
            end
        )
    end
end

function u121:setRootTypename(a2, a3)
    -- Line: 588
    -- upvalues: invariant (val)
    -- types: self: table, a2: string, a3: string?
    local v1 = a3

    if v1 == nil then
        v1 = a2
    end

    local v2 = "ROOT_" .. string.upper(a2)
    local v3 = self.rootTypenamesById[v2]

    if v1 ~= v3 then
        local v4 = not v3 or v3 == a2

        if not v4 then
            invariant(v4, ("Cannot change root %s __typename more than once"):format(a2))
        end

        if v3 then
            self.rootIdsByTypename[v3] = nil
        end

        self.rootIdsByTypename[v1] = v2
        self.rootTypenamesById[v2] = v1
    end
end

function u121:addPossibleTypes(a2)
    -- Line: 617
    -- upvalues: objectKeysForEach (val), Array (val), TypeOrFieldNameRegExp (val), LuauRegExp (val)
    -- types: self: table, a2: table
    self.usingPossibleTypes = true
    objectKeysForEach(
        a2,
        function(a1)
            -- Line: 620
            -- upvalues: self (val), Array (upval), a2 (val), TypeOrFieldNameRegExp (upval), LuauRegExp (upval)
            self:getSupertypeSet(a1, true)

            Array.forEach(
                a2[a1],
                function(a1_2)
                    -- Line: 627
                    -- upvalues: self (upval), a1 (val), TypeOrFieldNameRegExp (upval), LuauRegExp (upval)
                    (self:getSupertypeSet(a1_2, true)):add(a1)

                    local v1 = TypeOrFieldNameRegExp:exec(a1_2)

                    if not v1 or v1[1] ~= a1_2 then
                        self.fuzzySubtypes:set(a1_2, (LuauRegExp.new(a1_2)))
                    end
                end
            )
        end
    )
end

function u121:getTypePolicy(a2)
    -- Line: 639
    -- upvalues: hasOwnProperty (val), Object (val), Array (val)
    -- types: self: table, a2: string
    if not hasOwnProperty(self.typePolicies, a2) then
        self.typePolicies[a2] = {}
        local u9 = self.typePolicies[a2]
        u9.fields = {}
        local v1 = self.supertypeMap:get(a2)

        if v1 and 0 < v1.size then
            v1:forEach(function(a1) -- Line: 673; upvalues: self (val), Object (upval), u9 (val)
                local v1 = self:getTypePolicy(a1)
                local fields = v1.fields
                local v2 = Object.assign(
                    table.clone(v1),
                    {fields = Object.None}
                )

                Object.assign(u9, v2)
                Object.assign(u9.fields, fields)
            end)
        end
    end

    local v2 = self.toBeAdded[a2]

    if v2 and #v2 > 0 then
        Array.forEach(
            Array.splice(v2, 1),
            function(a1) -- Line: 690; upvalues: self (val), a2 (val)
                self:updateTypePolicy(a2, a1)
            end
        )
    end

    return self.typePolicies[a2]
end

function u121:getFieldPolicy(a2, a3, a4) -- Line: 698; types: self: table, a2: string?, a3: string, a4: boolean
    if not a2 then
        return nil
    end

    local fields = self:getTypePolicy(a2).fields

    if fields[a3] then
        return fields[a3]
    end

    if not a4 then
        return nil
    end

    fields[a3] = {}

    return fields[a3]
end

function u121:getSupertypeSet(a2, a3) -- Line: 725; upvalues: Set (val); types: self: table, a2: string, a3: boolean
    local v1 = self.supertypeMap:get(a2)

    if not v1 and a3 then
        self.supertypeMap:set(a2, (Set.new()))
    end

    return v1
end

function u121.fragmentMatches(a1, a2, a3, a4, a5)
    -- Line: 736
    -- upvalues: Array (val), invariant (val), selectionSetMatchesResult (val)
    -- types: a1: table, a3: string?, a4: table?, a5: table?
    if not a2.typeCondition then
        return true
    end

    if not a3 then
        return false
    end

    local value = a2.typeCondition.name.value

    if a3 == value then
        return true
    end

    if a1.usingPossibleTypes and a1.supertypeMap:has(value) then
        local v1
        local v2 = a1:getSupertypeSet(a3, true)
        local u23 = {v2}
        local v3 = false

        if a4 ~= nil then
            v3 = 0 < a1.fuzzySubtypes.size
        end

        local v4 = false

        for i, j in u23 do
            v1 = u23[i]

            if v1:has(value) then
                if not v2:has(value) then
                    if v4 then
                        invariant.warn(("Inferring subtype %s of supertype %s"):format(a3, value))
                    end

                    v2:add(value)
                end

                return true
            end

            v1:forEach(function(a1_2)
                -- Line: 767
                -- upvalues: a1 (val), Array (upval), u23 (val)
                -- types: a1_2: string
                local v1 = a1:getSupertypeSet(a1_2, false)

                if v1 and 0 < v1.size and (Array.indexOf(u23, v1)) < 1 then
                    table.insert(u23, v1)
                end
            end)

            if v3 and i == #u23 and selectionSetMatchesResult(a2.selectionSet, a4, a5) then
                v3 = false
                v4 = true

                Array.forEach(
                    a1.fuzzySubtypes:entries(),
                    function(a1_2) -- Line: 834; upvalues: a3 (val), a1 (val), Array (upval), u23 (val)
                        local v1 = a1_2[2]
                        local v2 = a1_2[1]
                        local v3 = v1:exec(a3)

                        if v3 and v3[1] == a3 then
                            local v4 = a1:getSupertypeSet(v2, false)

                            if v4 and 0 < v4.size and (Array.indexOf(u23, v4)) < 1 then
                                table.insert(u23, v4)
                            end
                        end

                        return 1
                    end
                )
            end
        end
    end

    return false
end

function u121.hasKeyArgs(a1, a2, a3) -- Line: 852; types: a1: table, a2: string?, a3: string
    local v1 = a1:getFieldPolicy(a2, a3, false)
    local v2 = false

    if v1 ~= nil then
        v2 = v1.keyFn ~= nil
    end

    return v2
end

function u121:getStoreFieldName(a2)
    -- Line: 859
    -- upvalues: argumentsObjectFromField (val), keyArgsFnFromSpecifier (ref), storeKeyNameFromField (val)
    -- upvalues: getStoreKeyName (val), fieldNameFromStoreName (val)
    local typename = a2.typename
    local fieldName = a2.fieldName
    local v1 = self:getFieldPolicy(typename, fieldName, false)
    local v2 = nil
    local keyFn = if not v1 then nil else v1.keyFn

    if keyFn and typename then
        local v3
        local v4 = {
            typename = typename,
            fieldName = fieldName,
            field = a2.field or nil,
            variables = a2.variables,
        }
        local args = if a2.args == nil then
            if not a2.field then nil else argumentsObjectFromField(a2.field, a2.variables)
        else
            a2.args

        while keyFn do
            v3 = keyFn(args, v4)

            if type(v3) ~= "table" then
                v2 = v3 or fieldName
                break
            else
                keyFn = keyArgsFnFromSpecifier(v3)
            end
        end
    end

    if v2 == nil then
        v2 = if not a2.field then
            getStoreKeyName(fieldName, if a2.args == nil then if not a2.field then nil else argumentsObjectFromField(a2.field, a2.variables) else a2.args)
        else
            storeKeyNameFromField(a2.field, a2.variables)
    end

    if v2 == false then
        return fieldName
    end

    if fieldName == fieldNameFromStoreName(v2) then
        return v2
    end

    return fieldName .. ":" .. v2
end

function u121:readField(a2, a3)
    -- Line: 930
    -- upvalues: fieldNameFromStoreName (val), makeFieldFunctionOptions (ref), cacheSlot (val)
    -- types: self: table, a3: table
    local v1
    local from = a2.from

    if not from then
        return
    end

    local field = a2.field or a2.fieldName

    if not field then
        return
    end

    if a2.typename == nil then
        v1 = a3.store:getFieldValue(from, "__typename")

        if v1 then
            a2.typename = v1
        end
    end

    v1 = self:getStoreFieldName(a2)
    local v2 = fieldNameFromStoreName(v1)
    local v3 = a3.store:getFieldValue(from, v1)
    local v4 = self:getFieldPolicy(a2.typename, v2, false)
    local read = if not v4 then nil else v4.read

    if read then
        return (cacheSlot:withValue(
            self.cache,
            read,
            {
                v3,
                (makeFieldFunctionOptions(self, from, a2, a3, a3.store:getStorage(if not from.__ref then from else from.__ref, v1))),
            }
        ))
    end

    return v3
end

function u121.getMergeFunction(a1, a2, a3, a4) -- Line: 990; types: a1: table, a2: string?, a3: string, a4: string?
    local v1 = a1:getFieldPolicy(a2, a3, false)
    local merge = if not v1 then v1 else v1.merge

    if not merge and a4 then
        v1 = a1:getTypePolicy(a4)

        if v1 then
            return v1.merge
        end

        merge = v1
    end

    return merge
end

function u121.runMergeFunction(a1, a2, a3, a4, a5, a6)
    -- Line: 1021
    -- upvalues: mergeTrueFn (ref), makeMergeObjectsFunction (ref), mergeFalseFn (ref), makeFieldFunctionOptions (ref)
    -- types: a1: table, a4: table
    local field = a4.field
    local typename = a4.typename
    local merge = a4.merge

    if merge == mergeTrueFn then
        return makeMergeObjectsFunction(a5.store)(a4, a2, a3)
    end

    if merge == mergeFalseFn then
        return a3
    end

    if a5.overwrite then
        a2 = nil
    end

    return merge(
        a4,
        a2,
        a3,
        makeFieldFunctionOptions(
            a1,
            nil,
            {
                typename = typename,
                fieldName = field.name.value,
                field = field,
                variables = a5.variables,
            },
            a5,
            a6 or {}
        )
    )
end

v1.Policies = u121

function makeFieldFunctionOptions(a1, a2, a3, a4, a5)
    -- Line: 1081
    -- upvalues: fieldNameFromStoreName (val), argumentsObjectFromField (val), isReference (val), Object (val)
    -- upvalues: hasOwnProperty (val), invariant (val), stringifyForDisplay (val), Array (val)
    -- upvalues: makeMergeObjectsFunction (ref)
    -- types: a1: table, a4: table
    local v1 = a1:getStoreFieldName(a3)
    local v2 = fieldNameFromStoreName(v1)
    local variables = a3.variables

    if not variables then
        variables = a4.variables
    end

    return {
        args = if a3.args == nil then
            if not a3.field then nil else argumentsObjectFromField(a3.field, a3.variables)
        else
            a3.args,
        field = a3.field or nil,
        fieldName = v2,
        storeFieldName = v1,
        variables = variables,
        isReference = function(a1, ...) -- Line: 1101; upvalues: isReference (upval)
            return isReference(...)
        end,
        toReference = a4.store.toReference,
        storage = a5,
        cache = a1.cache,
        canRead = a4.store.canRead,
        readField = function(a1_2, a2_2, ...)
            -- Line: 1108
            -- upvalues: Object (upval), a2 (val), hasOwnProperty (upval), invariant (upval)
            -- upvalues: stringifyForDisplay (upval), Array (upval), variables (val), a1 (val), a4 (val)
            local v1
            local v2 = type(a2_2)
            local v3 = {
                if v2 ~= "table" then
                    a2_2
                else
                    Object.assign(
                        table.clone(a2_2),
                        if a2_2.from ~= Object.None then nil else {from = "<Object.None>"}
                    ),
                if not (1 <= (select("#", ...))) then nil else "<nil>",
            }

            if v2 == "string" then
                v1 = {fieldName = a2_2, from = if not (1 <= (select("#", ...))) then a2 else ...}

                if _G.__DEV__ and v1.from == nil then
                    invariant.warn(("Undefined 'from' passed to readField with arguments %s"):format((stringifyForDisplay((Array.from(v3))))))
                end

                if v1.variables == nil then
                    v1.variables = variables
                end

                return a1:readField(v1, a4)
            end

            if v2 ~= "table" then
                invariant.warn(("Unexpected readField arguments: %s"):format((stringifyForDisplay((Array.from(v3))))))
                return
            end

            v1 = Object.assign(
                {},
                a2_2
            )

            if not hasOwnProperty(a2_2, "from") then
                v1.from = a2
            end

            if _G.__DEV__ and v1.from == nil then
                invariant.warn(("Undefined 'from' passed to readField with arguments %s"):format((stringifyForDisplay((Array.from(v3))))))
            end

            if v1.variables == nil then
                v1.variables = variables
            end

            return a1:readField(v1, a4)
        end,
        mergeObjects = makeMergeObjectsFunction(a4.store),
    }
end

function makeMergeObjectsFunction(a1)
    -- Line: 1175
    -- upvalues: Array (val), InvariantError (val), isNonNullObject (val), isReference (val)
    -- upvalues: storeValueIsStoreObject (val), Object (val)
    -- types: a1: table
    return function(a1_2, a2, a3)
        -- Line: 1176
        -- upvalues: Array (upval), InvariantError (upval), isNonNullObject (upval), a1 (val), isReference (upval)
        -- upvalues: storeValueIsStoreObject (upval), Object (upval)
        if Array.isArray(a2) or Array.isArray(a3) then
            error(InvariantError.new("Cannot automatically merge arrays"))
        end

        if isNonNullObject(a2) and isNonNullObject(a3) then
            local v1 = a1:getFieldValue(a2, "__typename")
            local v2 = a1:getFieldValue(a3, "__typename")
            local v3 = false

            if v1 ~= nil then
                v3 = false

                if v2 ~= nil then
                    v3 = v1 ~= v2
                end
            end

            if v3 then
                return a3
            end

            if isReference(a2) and storeValueIsStoreObject(a3) then
                a1:merge(a2.__ref, a3)
                return a2
            end

            if storeValueIsStoreObject(a2) and isReference(a3) then
                a1:merge(a2, a3.__ref)
                return a3
            end

            if storeValueIsStoreObject(a2) and storeValueIsStoreObject(a3) then
                return Object.assign(
                    {},
                    a2,
                    a3
                )
            end
        end

        return a3
    end
end

function keyObjEncode(a1, a2)
    -- Line: 1226
    -- upvalues: Array (val), keyObjEncode (val), HttpService (val)
    -- types: a1: table, a2: table
    assert(typeof(a2) == "table", "specifier must be an array")

    if not next(a2) then
        return "[]"
    end

    return "{"
        .. (Array.join(
            Array.filter(
                Array.map(
                    a2,
                    function(a1_2, a2_2)
                        -- Line: 1236
                        -- upvalues: Array (upval), a1 (val), a2 (val), keyObjEncode (upval), HttpService (upval)
                        if Array.isArray(a1_2) or not a1[a1_2] then
                            return ""
                        end

                        if not (a2_2 < #a2) then
                            return (HttpService:JSONEncode(a1_2))
                                .. ":" .. HttpService:JSONEncode(a1[a1_2])
                        end

                        local v1 = if not Array.isArray(a2[a2_2 + 1]) then
                            HttpService:JSONEncode(a1[a1_2])
                        else
                            keyObjEncode(a1[a1_2], a2[a2_2 + 1])

                        return (HttpService:JSONEncode(a1_2)) .. ":" .. v1
                    end
                ),
                function(a1) -- Line: 1259
                    return a1 ~= ""
                end
            ),
            ","
        ))
            .. "}"
end

function keyArgsFnFromSpecifier(a1) -- Line: 1268; upvalues: keyObjEncode (val), computeKeyObject (ref)
    return function(a1_2, a2) -- Line: 1269; upvalues: keyObjEncode (upval), computeKeyObject (upval), a1 (val)
        if a1_2 then
            return ("%s:%s"):format(a2.fieldName, (keyObjEncode(computeKeyObject(a1_2, a1, false), a1)))
        end

        return a2.fieldName
    end
end

function keyFieldsFnFromSpecifier(a1)
    -- Line: 1281
    -- upvalues: Trie (val), canUseWeakMap (val), makeAliasMap (ref), computeKeyObject (ref), keyObjEncode (val)
    local u4 = Trie.new(canUseWeakMap)
    return function(a1_2, a2, a3)
        -- Line: 1283
        -- upvalues: u4 (val), makeAliasMap (upval), computeKeyObject (upval), a1 (val), keyObjEncode (upval)
        local aliasMap = nil

        if a3.selectionSet and a3.fragmentMap then
            local v1 = u4:lookupArray({a3.selectionSet, a3.fragmentMap})

            if not v1.aliasMap then
                v1.aliasMap = makeAliasMap(a3.selectionSet, a3.fragmentMap)
            end

            aliasMap = v1.aliasMap
        end

        a3.keyObject = computeKeyObject(a2, a1, true, aliasMap)
        local keyObject = a3.keyObject

        return ("%s:%s"):format(a3.typename or "null", (keyObjEncode(keyObject, a1)))
    end
end

function makeAliasMap(a1, a2)
    -- Line: 1311
    -- upvalues: Set (val), Array (val), isField (val), makeAliasMap (ref), getFragmentFromSelection (val)
    local u2 = {}
    local u7 = Set.new({a1})

    for i, j in u7 do
        Array.forEach(
            j.selections,
            function(a1)
                -- Line: 1316
                -- upvalues: isField (upval), u2 (val), makeAliasMap (upval), a2 (val), getFragmentFromSelection (upval)
                -- upvalues: u7 (val)
                if not isField(a1) then
                    local v1 = getFragmentFromSelection(a1, a2)

                    if v1 then
                        u7:add(v1.selectionSet)
                    end

                    return
                end

                if a1.alias then
                    local value = a1.alias.value
                    local value_2 = a1.name.value

                    if value_2 ~= value then
                        if not u2.aliases then
                            u2.aliases = {}
                        end

                        u2.aliases[value_2] = value
                    end
                end

                if not a1.selectionSet then
                    return
                end

                if not u2.subsets then
                    u2.subsets = {}
                end

                u2.subsets[a1.name.value] = (makeAliasMap(a1.selectionSet, a2))
            end
        )
    end

    return u2
end

function computeKeyObject(a1, a2, a3, a4)
    -- Line: 1361
    -- upvalues: computeKeyObject (ref), hasOwnProperty (val), invariant (val)
    -- types: a1: table, a3: boolean, a4: table?
    local aliases, subsets, v1
    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5 = nil
    local v6, v7, v8 = a4, a1, a3

    for i, j in a2, v4, v5 do
        if type(j) ~= "table" then
            aliases = if not v6 then v6 else v6.aliases
            v1 = if not aliases then j else if not aliases[j] then j else aliases[j]

            if not hasOwnProperty(v7, v1) then
                invariant(not v8, ("Missing field '%s' while computing key fields"):format(v1))

                v3 = nil
            else
                v3 = j
                v2[v3] = v7[v1]
            end
        elseif type(v3) == "string" then
            subsets = if not v6 then v6 else v6.subsets
            v1 = if not subsets then subsets else subsets[v3]
            v2[v3] = (computeKeyObject(v7[v3], j, v8, v1))
        end
    end

    return v2
end

v1.None = Object.None

return v1