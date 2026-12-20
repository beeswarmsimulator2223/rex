-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.lexicographicSortSchema
-- Decompile time: 12.12 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Map = LuauPolyfill.Map
local Object = LuauPolyfill.Object
local inspect = require(Parent_2.jsutils.inspect).inspect
local invariant = require(Parent_2.jsutils.invariant).invariant
local keyValMap = require(Parent_2.jsutils.keyValMap).keyValMap
local naturalCompare = require(Parent_2.jsutils.naturalCompare).naturalCompare
local GraphQLSchema = (require(Parent_2.type.schema)).GraphQLSchema
local GraphQLDirective = (require(Parent_2.type.directives)).GraphQLDirective
local definition = require(Parent_2.type.definition)

require(Parent_2.language.ast)

local isIntrospectionType = (require(Parent_2.type.introspection)).isIntrospectionType
local GraphQLList = definition.GraphQLList
local GraphQLNonNull = definition.GraphQLNonNull
local GraphQLObjectType = definition.GraphQLObjectType
local GraphQLInterfaceType = definition.GraphQLInterfaceType
local GraphQLUnionType = definition.GraphQLUnionType
local GraphQLEnumType = definition.GraphQLEnumType
local GraphQLInputObjectType = definition.GraphQLInputObjectType
local isListType = definition.isListType
local isNonNullType = definition.isNonNullType
local isScalarType = definition.isScalarType
local isObjectType = definition.isObjectType
local isInterfaceType = definition.isInterfaceType
local isUnionType = definition.isUnionType
local isEnumType = definition.isEnumType
local isInputObjectType = definition.isInputObjectType
local sortObjMap = nil
local sortByName = nil
local sortBy = nil

function sortObjMap(a1, a2) -- Line: 235; upvalues: Map (val), sortBy (ref); types: a2: function
    local v1 = Map.new()

    for i, v in ipairs(
        (sortBy(
            a1:keys(),
            function(a1) -- Line: 238
                return a1
            end
        ))
    ) do
        v1[v] = (a2(a1[v]))
    end

    return v1
end

function sortByName(a1) -- Line: 249; upvalues: sortBy (ref)
    return sortBy(
        a1,
        function(a1) -- Line: 250
            return a1.name
        end
    )
end

function sortBy(a1, a2) -- Line: 256; upvalues: Array (val), naturalCompare (val); types: a2: function
    return Array.sort(
        Array.slice(a1),
        function(a1, a2_2) -- Line: 257; upvalues: a2 (val), naturalCompare (upval)
            return naturalCompare(a2(a1), (a2(a2_2)))
        end
    )
end

return {
    lexicographicSortSchema = function(a1)
        -- Line: 78
        -- upvalues: isListType (val), GraphQLList (val), isNonNullType (val), GraphQLNonNull (val)
        -- upvalues: GraphQLDirective (val), Object (val), sortBy (ref), sortObjMap (ref), Array (val), sortByName (ref)
        -- upvalues: isScalarType (val), isIntrospectionType (val), isObjectType (val), GraphQLObjectType (val)
        -- upvalues: isInterfaceType (val), GraphQLInterfaceType (val), isUnionType (val), GraphQLUnionType (val)
        -- upvalues: isEnumType (val), GraphQLEnumType (val), isInputObjectType (val), GraphQLInputObjectType (val)
        -- upvalues: invariant (val), inspect (val), keyValMap (val), GraphQLSchema (val)
        local replaceType
        local u1 = nil
        local replaceNamedType = nil
        local sortArgs = nil
        local v1 = a1:toConfig()

        function replaceType(a1)
            -- Line: 86
            -- upvalues: isListType (upval), GraphQLList (upval), replaceType (val), isNonNullType (upval)
            -- upvalues: GraphQLNonNull (upval), replaceNamedType (ref)
            if isListType(a1) then
                return GraphQLList.new(replaceType(a1.ofType))
            end

            if isNonNullType(a1) then
                return GraphQLNonNull.new(replaceType(a1.ofType))
            end

            return replaceNamedType(a1)
        end

        function replaceNamedType(a1) -- Line: 102; upvalues: u1 (ref)
            return u1[a1.name]
        end

        local function replaceMaybeType(a1) -- Line: 108; upvalues: replaceNamedType (ref)
            if a1 then
                return (replaceNamedType(a1))
            end

            return nil
        end

        function sortArgs(a1) -- Line: 123; upvalues: sortObjMap (upval), Object (upval), replaceType (val)
            return sortObjMap(
                a1,
                function(a1) -- Line: 124; upvalues: Object (upval), replaceType (upval)
                    return Object.assign(
                        {},
                        a1,
                        {type = replaceType(a1.type)}
                    )
                end
            )
        end

        local function sortFields(a1)
            -- Line: 131
            -- upvalues: sortObjMap (upval), Object (upval), replaceType (val), sortArgs (ref)
            return sortObjMap(
                a1,
                function(a1) -- Line: 132; upvalues: Object (upval), replaceType (upval), sortArgs (upval)
                    return Object.assign(
                        {},
                        a1,
                        {
                            type = replaceType(a1.type),
                            args = if not a1.args then nil else sortArgs(a1.args),
                        }
                    )
                end
            )
        end

        local function sortInputFields(a1)
            -- Line: 140
            -- upvalues: sortObjMap (upval), Object (upval), replaceType (val)
            return sortObjMap(
                a1,
                function(a1) -- Line: 141; upvalues: Object (upval), replaceType (upval)
                    return Object.assign(
                        {},
                        a1,
                        {type = replaceType(a1.type)}
                    )
                end
            )
        end

        local function sortTypes(a1) -- Line: 148; upvalues: Array (upval), sortByName (upval), replaceNamedType (ref)
            return Array.map(sortByName(a1), replaceNamedType)
        end

        u1 = keyValMap(
            sortByName(v1.types),
            function(a1) -- Line: 220
                return a1.name
            end,
            function(a1)
                -- Line: 152
                -- upvalues: isScalarType (upval), isIntrospectionType (upval), isObjectType (upval)
                -- upvalues: GraphQLObjectType (upval), Object (upval), sortTypes (ref), sortFields (ref)
                -- upvalues: isInterfaceType (upval), GraphQLInterfaceType (upval), isUnionType (upval)
                -- upvalues: GraphQLUnionType (upval), isEnumType (upval), GraphQLEnumType (upval), sortObjMap (upval)
                -- upvalues: isInputObjectType (upval), GraphQLInputObjectType (upval), sortInputFields (ref)
                -- upvalues: invariant (upval), inspect (upval)
                if not isScalarType(a1) and not isIntrospectionType(a1) then
                    if isObjectType(a1) then
                        local u12 = a1:toConfig()
                        return GraphQLObjectType.new(
                            Object.assign(
                                {},
                                u12,
                                {
                                    interfaces = function() -- Line: 161; upvalues: sortTypes (upval), u12 (val)
                                        return sortTypes(u12.interfaces)
                                    end,
                                    fields = function() -- Line: 164; upvalues: sortFields (upval), u12 (val)
                                        return sortFields(u12.fields)
                                    end,
                                }
                            )
                        )
                    end

                    if isInterfaceType(a1) then
                        local u29 = a1:toConfig()
                        return GraphQLInterfaceType.new(
                            Object.assign(
                                {},
                                u29,
                                {
                                    interfaces = function() -- Line: 174; upvalues: sortTypes (upval), u29 (val)
                                        return sortTypes(u29.interfaces)
                                    end,
                                    fields = function() -- Line: 177; upvalues: sortFields (upval), u29 (val)
                                        return sortFields(u29.fields)
                                    end,
                                }
                            )
                        )
                    end

                    if isUnionType(a1) then
                        local u46 = a1:toConfig()
                        return GraphQLUnionType.new(
                            Object.assign(
                                {},
                                u46,
                                {
                                    types = function() -- Line: 187; upvalues: sortTypes (upval), u46 (val)
                                        return sortTypes(u46.types)
                                    end,
                                }
                            )
                        )
                    end

                    if isEnumType(a1) then
                        local v1 = a1:toConfig()
                        return GraphQLEnumType.new(
                            Object.assign(
                                {},
                                v1,
                                {
                                    values = sortObjMap(
                                        v1.values,
                                        function(a1) -- Line: 197
                                            return a1
                                        end
                                    ),
                                }
                            )
                        )
                    end

                    if isInputObjectType(a1) then
                        local u81 = a1:toConfig()
                        return GraphQLInputObjectType.new(
                            Object.assign(
                                {},
                                u81,
                                {
                                    fields = function() -- Line: 208; upvalues: sortInputFields (upval), u81 (val)
                                        return sortInputFields(u81.fields)
                                    end,
                                }
                            )
                        )
                    end

                    invariant(false, "Unexpected type: " .. inspect(a1))
                    error("Unexpected type: " .. inspect(a1))

                    return
                end

                return a1
            end
        )

        return (GraphQLSchema.new(
            (Object.assign(
                {},
                v1,
                {
                    types = u1:values(),
                    directives = Array.map(
                        sortByName(v1.directives),
                        function(a1)
                            -- Line: 112
                            -- upvalues: GraphQLDirective (upval), Object (upval), sortBy (upval), sortArgs (ref)
                            local v1 = a1:toConfig()
                            return GraphQLDirective.new(
                                Object.assign(
                                    {},
                                    v1,
                                    {
                                        locations = sortBy(
                                            v1.locations,
                                            function(a1) -- Line: 116
                                                return a1
                                            end
                                        ),
                                        args = sortArgs(v1.args),
                                    }
                                )
                            )
                        end
                    ),
                    query = replaceMaybeType(v1.query),
                    mutation = replaceMaybeType(v1.mutation),
                    subscription = replaceMaybeType(v1.subscription),
                }
            ))
        ))
    end,
}