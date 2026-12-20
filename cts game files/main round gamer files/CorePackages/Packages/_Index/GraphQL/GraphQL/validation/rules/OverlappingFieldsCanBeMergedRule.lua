-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.OverlappingFieldsCanBeMergedRule
-- Decompile time: 27.71 ms

local reasonMessage
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Map = LuauPolyfill.Map
local Object = LuauPolyfill.Object
local null = require(Parent_2.luaUtils.null)
local jsutils = Parent_2.jsutils
local language = Parent_2.language
local GraphQLError = require(Parent_2.error.GraphQLError).GraphQLError
local inspect = require(jsutils.inspect).inspect
local Kind = require(language.kinds).Kind
local print = require(language.printer).print
local definition = require(Parent_2.type.definition)
local getNamedType = definition.getNamedType
local isNonNullType = definition.isNonNullType
local isLeafType = definition.isLeafType
local isObjectType = definition.isObjectType
local isListType = definition.isListType
local isInterfaceType = definition.isInterfaceType
local typeFromAST = require(Parent_2.utilities.typeFromAST).typeFromAST
local v1 = {}
local findConflictsWithinSelectionSet = nil
local collectConflictsBetweenFieldsAndFragment = nil
local collectConflictsBetween = nil
local collectConflictsWithin = nil
local collectConflictsBetweenFragments = nil
local getFieldsAndFragmentNames = nil
local getReferencedFieldsAndFragmentNames = nil
local findConflict = nil
local sameArguments = nil
local doTypesConflict = nil
local subfieldConflicts = nil
local u61 = nil

function reasonMessage(a1) -- Line: 49; upvalues: Array (val), reasonMessage (val)
    if Array.isArray(a1) then
        return table.concat(
            Array.map(
                a1,
                function(a1) -- Line: 52; upvalues: reasonMessage (upval)
                    local v1 = a1[1]
                    local v2 = a1[2]

                    return (("subfields \"%s\" conflict because "):format(v1)) .. reasonMessage(v2)
                end
            ),
            " and "
        )
    end

    return a1
end

function v1.OverlappingFieldsCanBeMergedRule(a1)
    -- Line: 70
    -- upvalues: u61 (ref), findConflictsWithinSelectionSet (ref), Array (val), reasonMessage (val), GraphQLError (val)
    local u3 = u61.new()
    local u4 = {}

    return {
        SelectionSet = function(a1_2, a2)
            -- Line: 82
            -- upvalues: findConflictsWithinSelectionSet (upval), a1 (val), u4 (val), u3 (val), Array (upval)
            -- upvalues: reasonMessage (upval), GraphQLError (upval)
            local v1, v2, v3, v4, v5, v6

            for i, v in ipairs((findConflictsWithinSelectionSet(a1, u4, u3, a1:getParentType(), a2))) do
                v5 = v[1]
                v6 = v5[1]
                v1 = v5[2]
                v2 = v[2]
                v3 = v[3]
                v4 = if not Array.isArray(v1) then
                    v1
                else
                    table.concat(
                        Array.map(
                            v1,
                            function(a1) -- Line: 52; upvalues: reasonMessage (upval)
                                local v1 = a1[1]
                                local v2 = a1[2]

                                return (("subfields \"%s\" conflict because "):format(v1)) .. reasonMessage(v2)
                            end
                        ),
                        " and "
                    )

                a1:reportError((GraphQLError.new(("Fields \"%s\" conflict because %s. Use different aliases on the fields to fetch both if this was intentional."):format(v6, v4), (Array.concat(v2, v3)))))
            end
        end,
    }
end

function findConflictsWithinSelectionSet(a1, a2, a3, a4, a5)
    -- Line: 168
    -- upvalues: getFieldsAndFragmentNames (ref), collectConflictsWithin (ref)
    -- upvalues: collectConflictsBetweenFieldsAndFragment (ref), collectConflictsBetweenFragments (ref)
    local v1 = {}
    local v2 = getFieldsAndFragmentNames(a1, a2, a4, a5)
    local v3 = v2[1]
    local v4 = v2[2]

    collectConflictsWithin(a1, v1, a2, a3, v3)

    if #v4 ~= 0 then
        local v5, v6
        local v7 = #v4
        local v8, v9, v10 = a1, a2, a3

        for i = 1, v7 do
            collectConflictsBetweenFieldsAndFragment(v8, v1, v9, v10, false, v3, v4[i])

            v6 = i + 1
            v5 = #v4

            for j = v6, v5 do
                collectConflictsBetweenFragments(v8, v1, v9, v10, false, v4[i], v4[j])
            end
        end
    end

    return v1
end

function collectConflictsBetweenFieldsAndFragment(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 230
    -- upvalues: getReferencedFieldsAndFragmentNames (ref), collectConflictsBetween (ref)
    -- upvalues: collectConflictsBetweenFieldsAndFragment (ref)
    local v1 = a1:getFragment(a7)

    if not v1 then
        return
    end

    local v2 = getReferencedFieldsAndFragmentNames(a1, a3, v1)
    local v3 = v2[1]
    local v4 = v2[2]

    if a6 == v3 then
        return
    end

    collectConflictsBetween(a1, a2, a3, a4, a5, a6, v3)

    local v5 = #v4

    for i = 1, v5 do
        collectConflictsBetweenFieldsAndFragment(a1, a2, a3, a4, a5, a6, v4[i])
    end
end

function collectConflictsBetweenFragments(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 285
    -- upvalues: getReferencedFieldsAndFragmentNames (ref), collectConflictsBetween (ref)
    -- upvalues: collectConflictsBetweenFragments (ref)
    if a6 == a7 or a4:has(a6, a7, a5) then
        return
    end

    a4:add(a6, a7, a5)

    local v1 = a1:getFragment(a6)
    local v2 = a1:getFragment(a7)

    if v1 and v2 then
        local v3 = getReferencedFieldsAndFragmentNames(a1, a3, v1)
        local v4 = v3[1]
        local v5 = v3[2]
        local v6 = getReferencedFieldsAndFragmentNames(a1, a3, v2)
        local v7 = v6[1]
        local v8 = v6[2]

        collectConflictsBetween(a1, a2, a3, a4, a5, v4, v7)

        local v9 = #v8

        for i = 1, v9 do
            collectConflictsBetweenFragments(a1, a2, a3, a4, a5, a6, v8[i])
        end

        v9 = #v5

        for j = 1, v9 do
            collectConflictsBetweenFragments(a1, a2, a3, a4, a5, v5[j], a7)
        end
    end
end

local function findConflictsBetweenSubSelectionSets(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 370
    -- upvalues: getFieldsAndFragmentNames (ref), collectConflictsBetween (ref)
    -- upvalues: collectConflictsBetweenFieldsAndFragment (ref), collectConflictsBetweenFragments (ref)
    local v1, v2
    local v3 = {}
    local v4 = getFieldsAndFragmentNames(a1, a2, a5, a6)
    local v5 = v4[1]
    local v6 = v4[2]
    local v7 = getFieldsAndFragmentNames(a1, a2, a7, a8)
    local v8 = v7[1]
    local v9 = v7[2]

    collectConflictsBetween(a1, v3, a2, a3, a4, v5, v8)

    if #v9 ~= 0 then
        v1 = #v9

        for i = 1, v1 do
            collectConflictsBetweenFieldsAndFragment(a1, v3, a2, a3, a4, v5, v9[i])
        end
    end

    if #v6 ~= 0 then
        v1 = #v6

        for j = 1, v1 do
            collectConflictsBetweenFieldsAndFragment(a1, v3, a2, a3, a4, v8, v6[j])
        end
    end

    v1 = #v6

    for k = 1, v1 do
        v2 = #v9

        for n = 1, v2 do
            collectConflictsBetweenFragments(a1, v3, a2, a3, a4, v6[k], v9[n])
        end
    end

    return v3
end

function collectConflictsWithin(a1, a2, a3, a4, a5) -- Line: 461; upvalues: findConflict (ref)
    local v1, v2, v3, v4, v5, v6
    local v7 = nil
    local v8 = nil
    local v9, v10, v11, v12 = a1, a2, a3, a4

    for i, j in a5, v7, v8 do
        v1 = j[1]
        v2 = j[2]

        if #v2 > 1 then
            v3 = #v2

            for k = 1, v3 do
                v5 = k + 1
                v4 = #v2

                for n = v5, v4 do
                    v6 = findConflict(v9, v11, v12, false, v1, v2[k], v2[n])

                    if v6 then
                        table.insert(v10, v6)
                    end
                end
            end
        end
    end
end

function collectConflictsBetween(a1, a2, a3, a4, a5, a6, a7) -- Line: 506; upvalues: findConflict (ref)
    local v1, v2, v3, v4, v5
    local v6, v7, v8, v9, v10, v11, v12 = a7, a6, a1, a2, a3, a4, a5

    for i, v in ipairs(a6:keys()) do
        v1 = v6[v]

        if v1 then
            v2 = v7[v]
            v3 = #v2

            for i2 = 1, v3 do
                v4 = #v1

                for j = 1, v4 do
                    v5 = findConflict(v8, v10, v11, v12, v, v2[i2], v1[j])

                    if v5 then
                        table.insert(v9, v5)
                    end
                end
            end
        end
    end
end

function findConflict(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 547
    -- upvalues: isObjectType (val), sameArguments (ref), doTypesConflict (ref), inspect (val)
    -- upvalues: findConflictsBetweenSubSelectionSets (val), getNamedType (val), subfieldConflicts (ref)
    -- types: a4: boolean, a5: string
    local v1 = a6[1]
    local v2 = a6[2]
    local v3 = a6[3]
    local v4 = a7[1]
    local v5 = a7[2]
    local v6 = a7[3]
    local v7 = a4

    if not v7 then
        v7 = false

        if v1 ~= v4 then
            v7 = isObjectType(v1) and isObjectType(v4)
        end
    end

    if not v7 then
        local value = v2.name.value
        local value_2 = v5.name.value

        if value ~= value_2 then
            return {
                {a5, ("\"%s\" and \"%s\" are different fields"):format(value, value_2)},
                {v2},
                {v5},
            }
        end

        local arguments = v2.arguments or {}
        local arguments_2 = v5.arguments or {}

        if not sameArguments(arguments, arguments_2) then
            return {{a5, "they have differing arguments"}, {v2}, {v5}}
        end
    end

    local type = v3 and v3.type
    local type_2 = v6 and v6.type

    if type and type_2 and doTypesConflict(type, type_2) then
        local v8 = {}
        local v9 = {}
        local v10 = inspect(type)
        local v11 = inspect(type_2)
        v9[1] = a5
        v9[2] = ("they return conflicting types \"%s\" and \"%s\""):format(v10, v11)
        v8[1] = v9
        v8[2] = {v2}
        v8[3] = {v5}

        return v8
    end

    local selectionSet = v2.selectionSet
    local selectionSet_2 = v5.selectionSet

    if selectionSet and selectionSet_2 then
        return subfieldConflicts(findConflictsBetweenSubSelectionSets(a1, a2, a3, v7, getNamedType(type), selectionSet, getNamedType(type_2), selectionSet_2), a5, v2, v5)
    end

    return nil
end

local sameValue = nil
local _collectFieldsAndFragmentNames = nil

function sameArguments(a1, a2) -- Line: 645; upvalues: Array (val), sameValue (ref)
    if #a1 ~= #a2 then
        return false
    end

    return Array.every(
        a1,
        function(a1) -- Line: 649; upvalues: Array (upval), a2 (val), sameValue (upval)
            local v1 = Array.find(
                a2,
                function(a1_2) -- Line: 650; upvalues: a1 (val)
                    return a1_2.name.value == a1.name.value
                end
            )

            if not v1 then
                return false
            end

            return sameValue(a1.value, v1.value)
        end
    )
end

function sameValue(a1, a2) -- Line: 660; upvalues: print (val)
    return (print(a1)) == print(a2)
end

function doTypesConflict(a1, a2)
    -- Line: 667
    -- upvalues: isListType (val), doTypesConflict (ref), isNonNullType (val), isLeafType (val)
    if isListType(a1) then
        if isListType(a2) then
            return doTypesConflict(a1.ofType, a2.ofType)
        end

        return true
    end

    if isListType(a2) then
        return true
    end

    if isNonNullType(a1) then
        if isNonNullType(a2) then
            return doTypesConflict(a1.ofType, a2.ofType)
        end

        return true
    end

    if isNonNullType(a2) then
        return true
    end

    if not isLeafType(a1) and not isLeafType(a2) then
        return false
    end

    return a1 ~= a2
end

function getFieldsAndFragmentNames(a1, a2, a3, a4)
    -- Line: 695
    -- upvalues: Map (val), _collectFieldsAndFragmentNames (ref), Object (val)
    local v1 = a2[a4]

    if not v1 then
        local v2 = Map.new()
        local v3 = {}

        _collectFieldsAndFragmentNames(a1, a3, a4, v2, v3)

        a2[a4] = {v2, Object.keys(v3)}
    end

    return v1
end

function getReferencedFieldsAndFragmentNames(a1, a2, a3)
    -- Line: 717
    -- upvalues: typeFromAST (val), getFieldsAndFragmentNames (ref)
    local v1 = a2[a3.selectionSet]

    if v1 then
        return v1
    end

    return getFieldsAndFragmentNames(a1, a2, typeFromAST(a1:getSchema(), a3.typeCondition), a3.selectionSet)
end

function _collectFieldsAndFragmentNames(a1, a2, a3, a4, a5)
    -- Line: 733
    -- upvalues: Kind (val), isObjectType (val), isInterfaceType (val), null (val), typeFromAST (val)
    -- upvalues: _collectFieldsAndFragmentNames (ref)
    local kind, typeCondition, v1, value, value_2
    local v2, v3, v4, v5 = a2, a4, a5, a1

    for i, v in ipairs(a3.selections) do
        kind = v.kind

        if kind == Kind.FIELD then
            value = v.name.value
            v1 = nil

            if isObjectType(v2) or isInterfaceType(v2) then
                v1 = v2:getFields():get(value)
            end

            value_2 = if not v.alias then value else v.alias.value

            if not v3[value_2] then
                v3[value_2] = {}
            end

            table.insert(
                v3[value_2],
                {v2 or null, v or null, v1 or null}
            )
        elseif kind == Kind.FRAGMENT_SPREAD then
            v4[v.name.value] = true
        elseif kind == Kind.INLINE_FRAGMENT then
            typeCondition = v.typeCondition
            v1 = v2

            if typeCondition then
                v1 = typeFromAST(v5:getSchema(), typeCondition)
            end

            _collectFieldsAndFragmentNames(v5, v1, v.selectionSet, v3, v4)
        end
    end
end

function subfieldConflicts(a1, a2, a3, a4) -- Line: 780; upvalues: Array (val); types: a2: string
    if not (#a1 > 0) then
        return nil
    end

    local v1 = {}
    local v2 = {
        a2,
        Array.map(
            a1,
            function(a1) -- Line: 785
                return a1[1]
            end
        ),
    }
    local v3 = {a3}
    local v4 = Array.reduce(
        a1,
        function(a1, a2) -- Line: 789; upvalues: Array (upval)
            return Array.concat(a1, a2[2])
        end,
        v3
    )
    local reduce_2 = Array.reduce
    local v5 = {a4}
    v1[1] = v2
    v1[2] = v4
    v1[3] = reduce_2(
        a1,
        function(a1, a2) -- Line: 793; upvalues: Array (upval)
            return Array.concat(a1, a2[3])
        end,
        v5
    )

    return v1
end

u61 = {}
local u81 = {__index = u61}

function u61.new() -- Line: 819; upvalues: u81 (val)
    local v1 = setmetatable(
        {},
        u81
    )
    v1._data = {}

    return v1
end

function u61:has(a2, a3, a4) -- Line: 825; types: self: table, a2: string, a3: string, a4: boolean
    local v1 = self._data[a2]
    local v2 = v1 and v1[a3]

    if v2 == nil then
        return false
    end

    if a4 == false then
        return v2 == false
    end

    return true
end

function u61:add(a2, a3, a4) -- Line: 840; types: self: table, a2: string, a3: string, a4: boolean
    self:_pairSetAdd(a2, a3, a4)
    self:_pairSetAdd(a3, a2, a4)
end

function u61:_pairSetAdd(a2, a3, a4) -- Line: 845; types: self: table, a2: string, a3: string, a4: boolean
    local v1 = self._data[a2]

    if not v1 then
        self._data[a2] = {}
    end

    v1[a3] = a4
end

return v1