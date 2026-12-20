-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.type.definition
-- Decompile time: 35.50 ms

local isInputType, isOutputType
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Error = LuauPolyfill.Error
local Map = LuauPolyfill.Map
local Object = LuauPolyfill.Object
local coerceToMap = LuauPolyfill.coerceToMap
local null = require(Parent_2.luaUtils.null)
local u18 = Object.freeze({})
local luaUtils = Parent_2.luaUtils
local isNillish = require(luaUtils.isNillish).isNillish
local jsutils = Parent_2.jsutils

require(jsutils.ObjMap)

local inspect = require(jsutils.inspect).inspect
local keyMap = require(jsutils.keyMap).keyMap
local toObjMap = require(jsutils.toObjMap).toObjMap
local keyValMap = require(jsutils.keyValMap).keyValMap
local devAssert = require(jsutils.devAssert).devAssert
local instanceOf = require(jsutils.instanceOf)
local didYouMean = require(jsutils.didYouMean).didYouMean
local isObjectLike = require(jsutils.isObjectLike).isObjectLike
local identityFunc = require(jsutils.identityFunc).identityFunc
local suggestionList = require(jsutils.suggestionList).suggestionList

require(jsutils.PromiseOrValue)
require(jsutils.Path)

local mapValueOrdered = require(Parent_2.luaUtils.mapValueOrdered).mapValueOrdered
local GraphQLError = require(Parent_2.error.GraphQLError).GraphQLError
local language = Parent_2.language
local Kind = require(language.kinds).Kind
local print = require(language.printer).print

require(Parent_2.language.ast)

local valueFromASTUntyped = (require(Parent_2.utilities.valueFromASTUntyped)).valueFromASTUntyped
local isScalarType = nil
local isObjectType = nil
local isInterfaceType = nil
local isUnionType = nil
local isEnumType = nil
local isInputObjectType = nil
local isListType = nil
local isNonNullType = nil
local isWrappingType = nil
local isNullableType = nil
local argsToArgsConfig = nil
local defineInputFieldMap = nil
local defineTypes = nil
local isPlainObj = nil
local didYouMeanEnumValue = nil
local defineEnumValues = nil
local fieldsToFieldsConfig = nil
local defineInterfaces = nil
local defineFieldMap = nil
local u148 = nil
local u149 = nil
local u150 = {}
local u151 = {}
local u152 = {}
local u153 = {}
local u154 = {}
local u155 = {}

local function isType(a1)
    -- Line: 167
    -- upvalues: isScalarType (ref), isObjectType (ref), isInterfaceType (ref), isUnionType (ref), isEnumType (ref)
    -- upvalues: isInputObjectType (ref), isListType (ref), isNonNullType (ref)
    return isScalarType(a1)
        or isObjectType(a1)
            or isInterfaceType(a1)
                or isUnionType(a1)
                    or isEnumType(a1)
                        or isInputObjectType(a1) or isListType(a1) or isNonNullType(a1)
end

function isScalarType(a1) -- Line: 190; upvalues: instanceOf (val), u150 (val)
    return instanceOf(a1, u150)
end

function isObjectType(a1) -- Line: 202; upvalues: instanceOf (val), u151 (val)
    return instanceOf(a1, u151)
end

function isInterfaceType(a1) -- Line: 214; upvalues: instanceOf (val), u152 (val)
    return instanceOf(a1, u152)
end

function isUnionType(a1) -- Line: 226; upvalues: instanceOf (val), u153 (val)
    return instanceOf(a1, u153)
end

function isEnumType(a1) -- Line: 238; upvalues: instanceOf (val), u154 (val)
    return instanceOf(a1, u154)
end

function isInputObjectType(a1) -- Line: 250; upvalues: instanceOf (val), u155 (val)
    return instanceOf(a1, u155)
end

function isListType(a1) -- Line: 262; upvalues: instanceOf (val), u148 (ref)
    return instanceOf(a1, u148)
end

function isNonNullType(a1) -- Line: 274; upvalues: instanceOf (val), u149 (ref)
    return instanceOf(a1, u149)
end

function isInputType(a1)
    -- Line: 324
    -- upvalues: isScalarType (ref), isEnumType (ref), isInputObjectType (ref), isWrappingType (ref), isInputType (ref)
    return isScalarType(a1)
        or isEnumType(a1)
            or isInputObjectType(a1) or isWrappingType(a1) and isInputType(a1.ofType)
end

function isOutputType(a1)
    -- Line: 358
    -- upvalues: isScalarType (ref), isObjectType (ref), isInterfaceType (ref), isUnionType (ref), isEnumType (ref)
    -- upvalues: isWrappingType (ref), isOutputType (ref)
    return isScalarType(a1)
        or isObjectType(a1)
            or isInterfaceType(a1)
                or isUnionType(a1)
                    or isEnumType(a1) or isWrappingType(a1) and isOutputType(a1.ofType)
end

local function isLeafType(a1) -- Line: 380; upvalues: isScalarType (ref), isEnumType (ref)
    return isScalarType(a1) or isEnumType(a1)
end

local function isCompositeType(a1)
    -- Line: 397
    -- upvalues: isObjectType (ref), isInterfaceType (ref), isUnionType (ref)
    return isObjectType(a1) or isInterfaceType(a1) or isUnionType(a1)
end

local function isAbstractType(a1) -- Line: 414; upvalues: isInterfaceType (ref), isUnionType (ref)
    return isInterfaceType(a1) or isUnionType(a1)
end

u148 = {}
u148.__index = u148

function u148.new(a1) -- Line: 452; upvalues: devAssert (val), isType (ref), inspect (val), u148 (ref)
    local v1 = {}
    devAssert(isType(a1), ("Expected %s to be a GraphQL type."):format((inspect(a1))))

    v1.ofType = a1

    return (setmetatable(v1, u148))
end

function u148.__tostring(a1) -- Line: 462
    return a1:toString()
end

function u148:toString() -- Line: 466
    return "[" .. (tostring(self.ofType)) .. "]"
end

function u148.toJSON(a1) -- Line: 470
    return a1:toString()
end

u149 = {}
u149.__index = u149

function u149.new(a1) -- Line: 509; upvalues: devAssert (val), isNullableType (ref), inspect (val), u149 (ref)
    local v1 = {}
    devAssert(isNullableType(a1), ("Expected %s to be a GraphQL nullable type."):format((inspect(a1))))

    v1.ofType = a1

    return (setmetatable(v1, u149))
end

function u149.__tostring(a1) -- Line: 520
    return a1:toString()
end

function u149:toString() -- Line: 524
    return (tostring(self.ofType)) .. "!"
end

function u149.toJSON(a1) -- Line: 528
    return a1:toString()
end

function isWrappingType(a1) -- Line: 545; upvalues: isListType (ref), isNonNullType (ref)
    return isListType(a1) or isNonNullType(a1)
end

function isNullableType(a1) -- Line: 569; upvalues: isType (ref), isNonNullType (ref)
    return isType(a1) and not isNonNullType(a1)
end

local function isNamedType(a1)
    -- Line: 604
    -- upvalues: isScalarType (ref), isObjectType (ref), isInterfaceType (ref), isUnionType (ref), isEnumType (ref)
    -- upvalues: isInputObjectType (ref)
    return isScalarType(a1)
        or isObjectType(a1)
            or isInterfaceType(a1)
                or isUnionType(a1) or isEnumType(a1) or isInputObjectType(a1)
end

local function resolveThunk(a1) -- Line: 643
    if typeof(a1) == "function" then
        return (a1())
    end

    return a1
end

local function undefineIfEmpty(a1) -- Line: 647
    if a1 and #a1 > 0 then
        return a1
    end

    return nil
end

u150.__index = u150

function u150.new(a1)
    -- Line: 702
    -- upvalues: identityFunc (val), valueFromASTUntyped (val), toObjMap (val), devAssert (val), isNillish (val)
    -- upvalues: inspect (val), u150 (val)
    -- types: a1: table
    local v1 = {}
    local parseValue = if not a1.parseValue then identityFunc else a1.parseValue
    v1.name = a1.name
    v1.description = a1.description
    v1.specifiedByUrl = a1.specifiedByUrl
    local serialize = if not a1.serialize then identityFunc else a1.serialize

    function v1.serialize(a1, ...) -- Line: 716; upvalues: serialize (val)
        return serialize(...)
    end

    function v1.parseValue(a1, ...) -- Line: 720; upvalues: parseValue (val)
        return parseValue(...)
    end

    local parseLiteral = if not a1.parseLiteral then
        function(a1, a2) -- Line: 725; upvalues: parseValue (val), valueFromASTUntyped (upval)
            return parseValue(valueFromASTUntyped(a1, a2))
        end
    else
        a1.parseLiteral

    function v1.parseLiteral(a1, ...) -- Line: 729; upvalues: parseLiteral (val)
        return parseLiteral(...)
    end

    v1.extensions = if not a1.extensions then nil else toObjMap(a1.extensions)
    v1.astNode = a1.astNode
    local extensionASTNodes = a1.extensionASTNodes
    v1.extensionASTNodes = if not extensionASTNodes then
        nil
    else
        if not (#extensionASTNodes > 0) then nil else extensionASTNodes

    devAssert(typeof(a1.name) == "string", "Must provide name.")
    devAssert(isNillish(a1.specifiedByUrl) or typeof(a1.specifiedByUrl) == "string", (("%s must provide \"specifiedByUrl\" as a string, "):format(v1.name)) .. ("but got: %s."):format((inspect(a1.specifiedByUrl))))

    local v2 = true

    if a1.serialize ~= nil then
        v2 = typeof(a1.serialize) == "function"
    end

    devAssert(v2, ("%s must provide \"serialize\" function. If this custom Scalar is also used as an input type, ensure \"parseValue\" and \"parseLiteral\" functions are also provided."):format(v1.name))

    if a1.parseLiteral then
        v2 = false

        if typeof(a1.parseValue) == "function" then
            v2 = typeof(a1.parseLiteral) == "function"
        end

        devAssert(v2, ("%s must provide both \"parseValue\" and \"parseLiteral\" functions."):format(v1.name))
    end

    return (setmetatable(v1, u150))
end

function u150.toConfig(a1) -- Line: 761
    return {
        name = a1.name,
        description = a1.description,
        specifiedByUrl = a1.specifiedByUrl,
        serialize = a1.serialize,
        parseValue = a1.parseValue,
        parseLiteral = a1.parseLiteral,
        extensions = a1.extensions,
        astNode = a1.astNode,
        extensionASTNodes = if not a1.extensionASTNodes then {} else a1.extensionASTNodes,
    }
end

function u150.__tostring(a1) -- Line: 775
    return a1:toString()
end

function u150:toString() -- Line: 779
    return self.name
end

function u150.toJSON(a1) -- Line: 783
    return a1:toString()
end

u151.__index = u151

function u151.new(a1)
    -- Line: 917
    -- upvalues: toObjMap (val), defineFieldMap (ref), defineInterfaces (ref), devAssert (val), inspect (val)
    -- upvalues: u151 (val)
    -- types: a1: table
    local v1 = {name = a1.name, description = a1.description, isTypeOf = a1.isTypeOf}
    v1.extensions = if not a1.extensions then nil else toObjMap(a1.extensions)
    v1.astNode = a1.astNode
    local extensionASTNodes = a1.extensionASTNodes
    v1.extensionASTNodes = if not extensionASTNodes then
        nil
    else
        if not (#extensionASTNodes > 0) then nil else extensionASTNodes

    function v1._fields() -- Line: 928; upvalues: defineFieldMap (upval), a1 (val)
        return defineFieldMap(a1)
    end

    function v1._interfaces() -- Line: 931; upvalues: defineInterfaces (upval), a1 (val)
        return defineInterfaces(a1)
    end

    devAssert(typeof(a1.name) == "string", "Must provide name.")

    local v2 = true

    if a1.isTypeOf ~= nil then
        v2 = typeof(a1.isTypeOf) == "function"
    end

    devAssert(v2, ("%s must provide \"isTypeOf\" as a function, but got: %s."):format(v1.name, (inspect(a1.isTypeOf))))

    return (setmetatable(v1, u151))
end

function u151:getFields() -- Line: 946
    if typeof(self._fields) == "function" then
        self._fields = self._fields()
    end

    return self._fields
end

function u151:getInterfaces() -- Line: 953
    if typeof(self._interfaces) == "function" then
        self._interfaces = self._interfaces()
    end

    return self._interfaces
end

function u151.toConfig(a1) -- Line: 960; upvalues: fieldsToFieldsConfig (ref)
    local v1 = {
        name = a1.name,
        description = a1.description,
        interfaces = a1:getInterfaces(),
        fields = fieldsToFieldsConfig(a1:getFields()),
        isTypeOf = a1.isTypeOf,
        extensions = a1.extensions,
        astNode = a1.astNode,
    }
    local extensionASTNodes = a1.extensionASTNodes or {}
    v1.extensionASTNodes = extensionASTNodes

    return v1
end

function u151.__tostring(a1) -- Line: 973
    return a1:toString()
end

function u151:toString() -- Line: 977
    return self.name
end

function u151.toJSON(a1) -- Line: 981
    return a1:toString()
end

function defineInterfaces(a1) -- Line: 992; upvalues: devAssert (val), Array (val); types: a1: table
    local v1
    local interfaces = a1.interfaces
    local v2 = if typeof(interfaces) ~= "function" then interfaces else interfaces()

    devAssert(
        Array.isArray(
            if not v2 then {} else v2
        ),
        ("%s interfaces must be an Array or a function which returns an Array."):format(a1.name)
    )

    return v1
end

function defineFieldMap(a1)
    -- Line: 1006
    -- upvalues: devAssert (val), isPlainObj (ref), instanceOf (val), Map (val), coerceToMap (val)
    -- upvalues: mapValueOrdered (val), inspect (val), Array (val), toObjMap (val)
    -- types: a1: table
    local fields = a1.fields
    local v1 = if typeof(fields) ~= "function" then fields else fields()
    local v2 = devAssert
    local name = a1.name

    v2(isPlainObj(v1) or instanceOf(v1, Map), ("%s fields must be an object with field names as keys or a function which returns such an object."):format(name))

    return mapValueOrdered(
        coerceToMap(v1),
        function(a1_2, a2)
            -- Line: 1022
            -- upvalues: devAssert (upval), isPlainObj (upval), a1 (val), inspect (upval), instanceOf (upval)
            -- upvalues: Map (upval), Array (upval), coerceToMap (upval), toObjMap (upval)
            devAssert(isPlainObj(a1_2), ("%s.%s field config must be an object."):format(a1.name, a2))

            local v1 = devAssert
            local v2 = true

            if a1_2.resolve ~= nil then
                v2 = typeof(a1_2.resolve) == "function"
            end

            v1(v2, (("%s.%s field resolver must be a function if "):format(a1.name, a2)) .. ("provided, but got: %s."):format((inspect(a1_2.resolve))))

            local args = if not a1_2.args then {} else a1_2.args
            v2 = devAssert
            local name_3 = a1.name

            v2(isPlainObj(args) or instanceOf(args, Map), ("%s.%s args must be an object with argument names as keys."):format(name_3, a2))

            return {
                name = a2,
                description = a1_2.description,
                type = a1_2.type,
                args = Array.map(
                    coerceToMap(args):entries(),
                    function(a1) -- Line: 1043; upvalues: toObjMap (upval)
                        local v1 = a1[1]
                        local v2 = a1[2]

                        return {
                            name = v1,
                            description = v2.description,
                            type = v2.type,
                            defaultValue = v2.defaultValue,
                            deprecationReason = v2.deprecationReason,
                            extensions = if not v2.extensions then nil else toObjMap(v2.extensions),
                            astNode = v2.astNode,
                        }
                    end
                ),
                resolve = a1_2.resolve,
                subscribe = a1_2.subscribe,
                deprecationReason = a1_2.deprecationReason,
                extensions = if not a1_2.extensions then nil else toObjMap(a1_2.extensions),
                astNode = a1_2.astNode,
            }
        end
    )
end

function isPlainObj(a1) -- Line: 1071; upvalues: null (val), isObjectLike (val), Array (val)
    local v1 = false

    if a1 ~= null then
        v1 = isObjectLike(a1) and (not Array.isArray(a1) or next(a1) == nil)
    end

    return v1
end

function fieldsToFieldsConfig(a1) -- Line: 1080; upvalues: mapValueOrdered (val), argsToArgsConfig (ref)
    return mapValueOrdered(
        a1,
        function(a1) -- Line: 1084; upvalues: argsToArgsConfig (upval)
            return {
                description = a1.description,
                type = a1.type,
                args = argsToArgsConfig(a1.args),
                resolve = a1.resolve,
                subscribe = a1.subscribe,
                deprecationReason = a1.deprecationReason,
                extensions = a1.extensions,
                astNode = a1.astNode,
            }
        end
    )
end

function argsToArgsConfig(a1) -- Line: 1101; upvalues: keyValMap (val)
    return keyValMap(
        a1,
        function(a1) -- Line: 1102
            return a1.name
        end,
        function(a1) -- Line: 1104
            return {
                description = a1.description,
                type = a1.type,
                defaultValue = a1.defaultValue,
                deprecationReason = a1.deprecationReason,
                extensions = a1.extensions,
                astNode = a1.astNode,
            }
        end
    )
end

u152.__index = u152

function u152.new(a1)
    -- Line: 1277
    -- upvalues: toObjMap (val), defineFieldMap (ref), defineInterfaces (ref), devAssert (val), inspect (val)
    -- upvalues: u152 (val)
    -- types: a1: table
    local v1 = {name = a1.name, description = a1.description, resolveType = a1.resolveType}
    v1.extensions = if not a1.extensions then nil else toObjMap(a1.extensions)
    v1.astNode = a1.astNode
    local extensionASTNodes = a1.extensionASTNodes
    v1.extensionASTNodes = if not extensionASTNodes then
        nil
    else
        if not (#extensionASTNodes > 0) then nil else extensionASTNodes

    function v1._fields() -- Line: 1288; upvalues: defineFieldMap (upval), a1 (val)
        return defineFieldMap(a1)
    end

    function v1._interfaces() -- Line: 1291; upvalues: defineInterfaces (upval), a1 (val)
        return defineInterfaces(a1)
    end

    devAssert(typeof(a1.name) == "string", "Must provide name.")

    local v2 = true

    if a1.resolveType ~= nil then
        v2 = typeof(a1.resolveType) == "function"
    end

    devAssert(v2, ("%s must provide \"resolveType\" as a function, but got: %s."):format(v1.name, (inspect(a1.resolveType))))

    return (setmetatable(v1, u152))
end

function u152:getFields() -- Line: 1306
    if typeof(self._fields) == "function" then
        self._fields = self._fields()
    end

    return self._fields
end

function u152:getInterfaces() -- Line: 1313
    if typeof(self._interfaces) == "function" then
        self._interfaces = self._interfaces()
    end

    return self._interfaces
end

function u152.toConfig(a1) -- Line: 1320; upvalues: fieldsToFieldsConfig (ref)
    local v1 = {
        name = a1.name,
        description = a1.description,
        interfaces = a1:getInterfaces(),
        fields = fieldsToFieldsConfig(a1:getFields()),
        resolveType = a1.resolveType,
        extensions = a1.extensions,
        astNode = a1.astNode,
    }
    local extensionASTNodes = a1.extensionASTNodes or {}
    v1.extensionASTNodes = extensionASTNodes

    return v1
end

function u152.__tostring(a1) -- Line: 1333
    return a1:toString()
end

function u152:toString() -- Line: 1337
    return self.name
end

function u152.toJSON(a1) -- Line: 1341
    return a1:toString()
end

u153.__index = u153

function u153.new(a1)
    -- Line: 1452
    -- upvalues: toObjMap (val), defineTypes (ref), devAssert (val), inspect (val), u153 (val)
    -- types: a1: table
    local v1 = {name = a1.name, description = a1.description, resolveType = a1.resolveType}
    v1.extensions = if not a1.extensions then nil else toObjMap(a1.extensions)
    v1.astNode = a1.astNode
    local extensionASTNodes = a1.extensionASTNodes
    v1.extensionASTNodes = if not extensionASTNodes then
        nil
    else
        if not (#extensionASTNodes > 0) then nil else extensionASTNodes

    function v1._types() -- Line: 1461; upvalues: defineTypes (upval), a1 (val)
        return defineTypes(a1)
    end

    devAssert(typeof(a1.name) == "string", "Must provide name.")

    local v2 = true

    if a1.resolveType ~= nil then
        v2 = typeof(a1.resolveType) == "function"
    end

    devAssert(v2, ("%s must provide \"resolveType\" as a function, but got: %s."):format(v1.name, (inspect(a1.resolveType))))

    return (setmetatable(v1, u153))
end

function u153:getTypes() -- Line: 1476
    if typeof(self._types) == "function" then
        self._types = self._types()
    end

    return self._types
end

function u153.toConfig(a1) -- Line: 1483
    local v1 = {
        name = a1.name,
        description = a1.description,
        types = a1:getTypes(),
        resolveType = a1.resolveType,
        extensions = a1.extensions,
        astNode = a1.astNode,
    }
    local extensionASTNodes = a1.extensionASTNodes or {}
    v1.extensionASTNodes = extensionASTNodes

    return v1
end

function u153.__tostring(a1) -- Line: 1495
    return a1:toString()
end

function u153:toString() -- Line: 1499
    return self.name
end

function u153.toJSON(a1) -- Line: 1503
    return a1:toString()
end

function defineTypes(a1) -- Line: 1514; upvalues: devAssert (val), Array (val); types: a1: table
    local v1
    local types = a1.types

    devAssert(Array.isArray(if typeof(types) ~= "function" then types else types()), ("Must provide Array of types or a function which returns such an array for Union %s."):format(a1.name))

    return v1
end

u154.__index = u154

function u154.new(a1)
    -- Line: 1601
    -- upvalues: toObjMap (val), defineEnumValues (ref), Array (val), u18 (val), keyMap (val), devAssert (val)
    -- upvalues: u154 (val)
    -- types: a1: table
    local u1 = {name = a1.name, description = a1.description}
    u1.extensions = if not a1.extensions then nil else toObjMap(a1.extensions)
    u1.astNode = a1.astNode
    local extensionASTNodes = a1.extensionASTNodes
    u1.extensionASTNodes = if not extensionASTNodes then
        nil
    else
        if not (#extensionASTNodes > 0) then nil else extensionASTNodes
    u1._values = defineEnumValues(u1.name, a1.values)
    u1._valueLookup = {}

    Array.forEach(
        u1._values,
        function(a1) -- Line: 1612; upvalues: u1 (val), u18 (upval)
            if a1.value == a1.value then
                u1._valueLookup[a1.value] = a1
                return
            end

            u1._valueLookup[u18] = a1
        end
    )

    u1._nameLookup = keyMap(
        u1._values,
        function(a1) -- Line: 1624
            return a1.name
        end
    )
    devAssert(typeof(a1.name) == "string", "Must provide name.")

    return (setmetatable(u1, u154))
end

function u154:getValues() -- Line: 1633
    return self._values
end

function u154:getValue(a2) -- Line: 1637; types: self: table, a2: string
    return self._nameLookup[a2]
end

function u154.serialize(a1, a2) -- Line: 1641; upvalues: u18 (val), GraphQLError (val), inspect (val)
    local v1 = if a2 ~= a2 then a1._valueLookup[u18] else a1._valueLookup[a2]

    if v1 == nil then
        error(GraphQLError.new(("Enum \"%s\" cannot represent value: %s"):format(a1.name, (inspect(a2)))))
    end

    return v1.name
end

function u154.parseValue(a1, a2) -- Line: 1663; upvalues: inspect (val), GraphQLError (val), didYouMeanEnumValue (ref)
    local v1

    if typeof(a2) ~= "string" then
        v1 = inspect(a2)
        error(GraphQLError.new(("Enum \"%s\" cannot represent non-string value: %s." .. didYouMeanEnumValue(a1, v1)):format(a1.name, v1)))
    end

    v1 = a1:getValue(a2)

    if v1 == nil then
        error(GraphQLError.new((("Value \"%s\" does not exist in \"%s\" enum."):format(a2, a1.name)) .. didYouMeanEnumValue(a1, a2)))
    end

    return v1.value
end

function u154.parseLiteral(a1, a2, a3)
    -- Line: 1688
    -- upvalues: Kind (val), print (val), GraphQLError (val), didYouMeanEnumValue (ref)
    local v1

    if a2.kind ~= Kind.ENUM then
        v1 = print(a2)
        error(GraphQLError.new((("Enum \"%s\" cannot represent non-enum value: %s."):format(a1.name, v1)) .. didYouMeanEnumValue(a1, v1), a2))
    end

    v1 = a1:getValue(a2.value)

    if v1 == nil then
        local v2 = print(a2)
        error(GraphQLError.new((("Value \"%s\" does not exist in \"%s\" enum."):format(v2, a1.name)) .. didYouMeanEnumValue(a1, v2), a2))
    end

    return v1.value
end

function u154.toConfig(a1) -- Line: 1715; upvalues: keyValMap (val)
    local v1 = {
        name = a1.name,
        description = a1.description,
        values = keyValMap(
            a1:getValues(),
            function(a1) -- Line: 1717
                return a1.name
            end,
            function(a1) -- Line: 1719
                return {
                    description = a1.description,
                    value = a1.value,
                    deprecationReason = a1.deprecationReason,
                    extensions = a1.extensions,
                    astNode = a1.astNode,
                }
            end
        ),
        extensions = a1.extensions,
        astNode = a1.astNode,
    }
    local extensionASTNodes = a1.extensionASTNodes or {}
    v1.extensionASTNodes = extensionASTNodes

    return v1
end

function u154.__tostring(a1) -- Line: 1741
    return a1:toString()
end

function u154:toString() -- Line: 1745
    return self.name
end

function u154.toJSON(a1) -- Line: 1749
    return a1:toString()
end

function didYouMeanEnumValue(a1, a2)
    -- Line: 1760
    -- upvalues: Array (val), suggestionList (val), didYouMean (val)
    -- types: a1: table, a2: string
    return didYouMean(
        "the enum value",
        (suggestionList(
            a2,
            (Array.map(
                a1:getValues(),
                function(a1) -- Line: 1761
                    return a1.name
                end
            ))
        ))
    )
end

function defineEnumValues(a1, a2)
    -- Line: 1770
    -- upvalues: devAssert (val), isPlainObj (ref), instanceOf (val), Map (val), coerceToMap (val), Array (val)
    -- upvalues: inspect (val), toObjMap (val)
    -- types: a1: string
    local v1 = devAssert
    local v2 = tostring(a1)

    v1(isPlainObj(a2) or instanceOf(a2, Map), ("%s values must be an object with value names as keys."):format(v2))

    return Array.map(
        coerceToMap(a2):entries(),
        function(a1_2)
            -- Line: 1781
            -- upvalues: devAssert (upval), isPlainObj (upval), a1 (val), inspect (upval), toObjMap (upval)
            local v1 = a1_2[1]
            local v2 = a1_2[2]

            devAssert(isPlainObj(v2), (("%s.%s must refer to an object with a \"value\" key "):format(tostring(a1), (tostring(v1)))) .. ("representing an internal value but got: %s."):format((inspect(v2))))

            return {
                name = tostring(v1),
                description = v2.description,
                value = if v2.value == nil then v1 else v2.value,
                deprecationReason = v2.deprecationReason,
                extensions = if not v2.extensions then nil else toObjMap(v2.extensions),
                astNode = v2.astNode,
            }
        end
    )
end

u155.__index = u155

function u155.new(a1)
    -- Line: 1883
    -- upvalues: toObjMap (val), defineInputFieldMap (ref), devAssert (val), u155 (val)
    -- types: a1: table
    local v1 = {name = a1.name, description = a1.description}
    v1.extensions = if not a1.extensions then nil else toObjMap(a1.extensions)
    v1.astNode = a1.astNode
    local extensionASTNodes = a1.extensionASTNodes
    v1.extensionASTNodes = if not extensionASTNodes then
        nil
    else
        if not (#extensionASTNodes > 0) then nil else extensionASTNodes

    function v1._fields() -- Line: 1891; upvalues: defineInputFieldMap (upval), a1 (val)
        return defineInputFieldMap(a1)
    end

    devAssert(typeof(a1.name) == "string", "Must provide name.")

    return (setmetatable(v1, u155))
end

function u155:getFields() -- Line: 1898
    if typeof(self._fields) == "function" then
        self._fields = self._fields()
    end

    return self._fields
end

function u155.toConfig(a1) -- Line: 1905; upvalues: mapValueOrdered (val)
    local v1 = {
        name = a1.name,
        description = a1.description,
        fields = mapValueOrdered(
            a1:getFields(),
            function(a1) -- Line: 1907
                return {
                    description = a1.description,
                    type = a1.type,
                    defaultValue = a1.defaultValue,
                    extensions = a1.extensions,
                    astNode = a1.astNode,
                }
            end
        ),
        extensions = a1.extensions,
        astNode = a1.astNode,
    }
    local extensionASTNodes = a1.extensionASTNodes or {}
    v1.extensionASTNodes = extensionASTNodes

    return v1
end

function u155.__tostring(a1) -- Line: 1927
    return a1:toString()
end

function u155:toString() -- Line: 1931
    return self.name
end

function u155.toJSON(a1) -- Line: 1935
    return a1:toString()
end

function defineInputFieldMap(a1)
    -- Line: 1946
    -- upvalues: devAssert (val), isPlainObj (ref), instanceOf (val), Map (val), coerceToMap (val)
    -- upvalues: mapValueOrdered (val), toObjMap (val)
    -- types: a1: table
    local fields = a1.fields
    local v1 = if typeof(fields) ~= "function" then fields else fields()
    local v2 = devAssert
    local name = a1.name

    v2(isPlainObj(v1) or instanceOf(v1, Map), ("%s fields must be an object with field names as keys or a function which returns such an object."):format(name))

    return mapValueOrdered(
        coerceToMap(v1),
        function(a1_2, a2) -- Line: 1960; upvalues: devAssert (upval), a1 (val), toObjMap (upval)
            devAssert(a1_2.resolve == nil, ("%s.%s field has a resolve property, but Input Types cannot define resolvers."):format(a1.name, a2))
            return {
                name = a2,
                description = a1_2.description,
                type = a1_2.type,
                defaultValue = a1_2.defaultValue,
                deprecationReason = a1_2.deprecationReason,
                extensions = if not a1_2.extensions then nil else toObjMap(a1_2.extensions),
                astNode = a1_2.astNode,
            }
        end
    )
end

local v1 = {
    new = function() -- Line: 2030
        return {}
    end,
}

return {
    GraphQLList = u148,
    GraphQLNonNull = u149,
    GraphQLScalarType = u150,
    GraphQLObjectType = u151,
    GraphQLInterfaceType = u152,
    GraphQLUnionType = u153,
    GraphQLEnumType = u154,
    GraphQLInputObjectType = u155,
    isType = isType,
    assertType = function(a1) -- Line: 178; upvalues: isType (ref), Error (val), inspect (val)
        if not isType(a1) then
            error(Error.new(("Expected %s to be a GraphQL type."):format((inspect(a1)))))
        end

        return a1
    end,
    isScalarType = isScalarType,
    assertScalarType = function(a1) -- Line: 194; upvalues: isScalarType (ref), Error (val), inspect (val)
        if not isScalarType(a1) then
            error(Error.new(("Expected %s to be a GraphQL Scalar type."):format((inspect(a1)))))
        end

        return a1
    end,
    isObjectType = isObjectType,
    assertObjectType = function(a1) -- Line: 206; upvalues: isObjectType (ref), Error (val), inspect (val)
        if not isObjectType(a1) then
            error(Error.new(("Expected %s to be a GraphQL Object type."):format((inspect(a1)))))
        end

        return a1
    end,
    isInterfaceType = isInterfaceType,
    assertInterfaceType = function(a1) -- Line: 218; upvalues: isInterfaceType (ref), Error (val), inspect (val)
        if not isInterfaceType(a1) then
            error(Error.new(("Expected %s to be a GraphQL Interface type."):format((inspect(a1)))))
        end

        return a1
    end,
    isUnionType = isUnionType,
    assertUnionType = function(a1) -- Line: 230; upvalues: isUnionType (ref), Error (val), inspect (val)
        if not isUnionType(a1) then
            error(Error.new(("Expected %s to be a GraphQL Union type."):format((inspect(a1)))))
        end

        return a1
    end,
    isEnumType = isEnumType,
    assertEnumType = function(a1) -- Line: 242; upvalues: isEnumType (ref), Error (val), inspect (val)
        if not isEnumType(a1) then
            error(Error.new(("Expected %s to be a GraphQL Enum type."):format((inspect(a1)))))
        end

        return a1
    end,
    isInputObjectType = isInputObjectType,
    assertInputObjectType = function(a1) -- Line: 254; upvalues: isInputObjectType (ref), Error (val), inspect (val)
        if not isInputObjectType(a1) then
            error(Error.new(("Expected %s to be a GraphQL Input Object type."):format((inspect(a1)))))
        end

        return a1
    end,
    isListType = isListType,
    assertListType = function(a1) -- Line: 266; upvalues: isListType (ref), Error (val), inspect (val)
        if not isListType(a1) then
            error(Error.new(("Expected %s to be a GraphQL List type."):format((inspect(a1)))))
        end

        return a1
    end,
    isNonNullType = isNonNullType,
    assertNonNullType = function(a1) -- Line: 278; upvalues: isNonNullType (ref), Error (val), inspect (val)
        if not isNonNullType(a1) then
            error(Error.new(("Expected %s to be a GraphQL Non-Null type."):format((inspect(a1)))))
        end

        return a1
    end,
    isInputType = isInputType,
    assertInputType = function(a1) -- Line: 331; upvalues: isInputType (ref), Error (val), inspect (val)
        if not isInputType(a1) then
            error(Error.new(("Expected %s to be a GraphQL input type."):format((inspect(a1)))))
        end

        return a1
    end,
    isOutputType = isOutputType,
    assertOutputType = function(a1) -- Line: 367; upvalues: isOutputType (ref), Error (val), inspect (val)
        if not isOutputType(a1) then
            error(Error.new(("Expected %s to be a GraphQL output type."):format((inspect(a1)))))
        end

        return a1
    end,
    isLeafType = isLeafType,
    assertLeafType = function(a1) -- Line: 384; upvalues: isLeafType (ref), Error (val), inspect (val)
        if not isLeafType(a1) then
            error(Error.new(("Expected %s to be a GraphQL leaf type."):format((inspect(a1)))))
        end

        return a1
    end,
    isCompositeType = isCompositeType,
    assertCompositeType = function(a1) -- Line: 401; upvalues: isCompositeType (ref), Error (val), inspect (val)
        if not isCompositeType(a1) then
            error(Error.new(("Expected %s to be a GraphQL composite type."):format((inspect(a1)))))
        end

        return a1
    end,
    isAbstractType = isAbstractType,
    assertAbstractType = function(a1) -- Line: 418; upvalues: isAbstractType (ref), Error (val), inspect (val)
        if not isAbstractType(a1) then
            error(Error.new(("Expected %s to be a GraphQL abstract type."):format((inspect(a1)))))
        end

        return a1
    end,
    isWrappingType = isWrappingType,
    assertWrappingType = function(a1) -- Line: 549; upvalues: isWrappingType (ref), Error (val), inspect (val)
        if not isWrappingType(a1) then
            error(Error.new(("Expected %s to be a GraphQL wrapping type."):format((inspect(a1)))))
        end

        return a1
    end,
    isNullableType = isNullableType,
    assertNullableType = function(a1) -- Line: 573; upvalues: isNullableType (ref), Error (val), inspect (val)
        if not isNullableType(a1) then
            error(Error.new(("Expected %s to be a GraphQL nullable type."):format((inspect(a1)))))
        end

        return a1
    end,
    getNullableType = function(a1) -- Line: 581; upvalues: isNonNullType (ref)
        if not a1 then
            return nil
        end

        if isNonNullType(a1) then
            return a1.ofType
        end

        return a1
    end,
    isNamedType = isNamedType,
    assertNamedType = function(a1) -- Line: 613; upvalues: isNamedType (ref), Error (val), inspect (val)
        if not isNamedType(a1) then
            error(Error.new(("Expected %s to be a GraphQL named type."):format((inspect(a1)))))
        end

        return a1
    end,
    getNamedType = function(a1) -- Line: 621; upvalues: isWrappingType (ref)
        if not a1 then
            return nil
        end

        local ofType = a1

        while isWrappingType(ofType) do
            ofType = ofType.ofType
        end

        return ofType
    end,
    argsToArgsConfig = argsToArgsConfig,
    isRequiredArgument = function(a1) -- Line: 1228; upvalues: isNonNullType (ref); types: a1: table
        return isNonNullType(a1.type) and a1.defaultValue == nil
    end,
    isRequiredInputField = function(a1) -- Line: 2020; upvalues: isNonNullType (ref); types: a1: table
        return isNonNullType(a1.type) and a1.defaultValue == nil
    end,
    NULL = null,
}