-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.TypeInfo
-- Decompile time: 15.49 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Array = (require(Parent.LuauPolyfill)).Array
local luaUtils = Parent_2.luaUtils
local null = require(luaUtils.null)
local language = Parent_2.language
local type = Parent_2.type
local visitor = require(language.visitor)
local ast = require(language.ast)
local Kind = require(language.kinds).Kind
local isNode = ast.isNode
local getVisitFn = visitor.getVisitFn

require(type.schema)
require(type.directives)

local definition = require(type.definition)
local isObjectType = definition.isObjectType
local isInterfaceType = definition.isInterfaceType
local isEnumType = definition.isEnumType
local isInputObjectType = definition.isInputObjectType
local isListType = definition.isListType
local isCompositeType = definition.isCompositeType
local isInputType = definition.isInputType
local isOutputType = definition.isOutputType
local getNullableType = definition.getNullableType
local getNamedType = definition.getNamedType
local introspection = require(type.introspection)
local SchemaMetaFieldDef = introspection.SchemaMetaFieldDef
local TypeMetaFieldDef = introspection.TypeMetaFieldDef
local TypeNameMetaFieldDef = introspection.TypeNameMetaFieldDef
local typeFromAST = (require(Parent_2.utilities.typeFromAST)).typeFromAST

local function unwrapNull(a1) -- Line: 79; upvalues: null (val)
    if a1 == null then
        return nil
    end

    return a1
end

local v1 = {}
local u58 = {__index = v1}
local getFieldDef = nil

function v1.new(a1, a2, a3)
    -- Line: 132
    -- upvalues: u58 (val), getFieldDef (ref), isInputType (val), isCompositeType (val), isOutputType (val)
    -- types: a2: function?
    local v1 = setmetatable(
        {},
        u58
    )
    v1._schema = a1
    v1._typeStack = {}
    v1._parentTypeStack = {}
    v1._inputTypeStack = {}
    v1._fieldDefStack = {}
    v1._defaultValueStack = {}
    v1._directive = nil
    v1._argument = nil
    v1._enumValue = nil
    v1._getFieldDef = a2 or getFieldDef

    if a3 then
        if isInputType(a3) then
            table.insert(v1._inputTypeStack, a3)
        end

        if isCompositeType(a3) then
            table.insert(v1._parentTypeStack, a3)
        end

        if isOutputType(a3) then
            table.insert(v1._typeStack, a3)
        end
    end

    return v1
end

function v1:getType() -- Line: 169; upvalues: null (val)
    if not (#self._typeStack > 0) then
        return nil
    end

    local v1 = self._typeStack[#self._typeStack]

    if v1 == null then
        return nil
    end

    return v1
end

function v1:getParentType() -- Line: 176; upvalues: null (val)
    if not (#self._parentTypeStack > 0) then
        return nil
    end

    local v1 = self._parentTypeStack[#self._parentTypeStack]

    if v1 == null then
        return nil
    end

    return v1
end

function v1:getInputType() -- Line: 183; upvalues: null (val)
    if not (#self._inputTypeStack > 0) then
        return nil
    end

    local v1 = self._inputTypeStack[#self._inputTypeStack]

    if v1 == null then
        return nil
    end

    return v1
end

function v1.getParentInputType(a1) -- Line: 190; upvalues: null (val)
    if not (#a1._inputTypeStack > 1) then
        return nil
    end

    local v1 = a1._inputTypeStack[#a1._inputTypeStack - 1]

    if v1 == null then
        return nil
    end

    return v1
end

function v1:getFieldDef() -- Line: 197; upvalues: null (val)
    if not (#self._fieldDefStack > 0) then
        return nil
    end

    local v1 = self._fieldDefStack[#self._fieldDefStack]

    if v1 == null then
        return nil
    end

    return v1
end

function v1.getDefaultValue(a1) -- Line: 204; upvalues: null (val)
    if not (#a1._defaultValueStack > 0) then
        return nil
    end

    local v1 = a1._defaultValueStack[#a1._defaultValueStack]

    if v1 == null then
        return nil
    end

    return v1
end

function v1:getDirective() -- Line: 211
    return self._directive
end

function v1.getArgument(a1) -- Line: 215
    return a1._argument
end

function v1.getEnumValue(a1) -- Line: 219
    return a1._enumValue
end

function v1:enter(a2)
    -- Line: 223
    -- upvalues: Kind (val), getNamedType (val), isCompositeType (val), null (val), isOutputType (val)
    -- upvalues: isObjectType (val), typeFromAST (val), isInputType (val), Array (val), getNullableType (val)
    -- upvalues: isListType (val), isInputObjectType (val), isEnumType (val)
    local v1, v2
    local _schema = self._schema
    local kind = a2.kind

    if kind == Kind.SELECTION_SET then
        v1 = getNamedType(self:getType())
        table.insert(self._parentTypeStack, if not isCompositeType(v1) then null else v1)

        return
    end

    if kind == Kind.FIELD then
        v1 = self:getParentType()
        v2 = nil
        local type = nil

        if v1 then
            v2 = self._getFieldDef(_schema, v1, a2)

            if v2 then
                type = v2.type
            end
        end

        table.insert(self._fieldDefStack, if not v2 then null else v2)
        table.insert(self._typeStack, if not isOutputType(type) then null else type)

        return
    end

    if kind == Kind.DIRECTIVE then
        self._directive = _schema:getDirective(a2.name.value)
        return
    end

    if kind == Kind.OPERATION_DEFINITION then
        v1 = nil
        local operation = a2.operation

        if operation == "query" then
            v1 = _schema:getQueryType()
        elseif operation == "mutation" then
            v1 = _schema:getMutationType()
        elseif operation == "subscription" then
            v1 = _schema:getSubscriptionType()
        end

        table.insert(self._typeStack, if not isObjectType(v1) then null else v1)

        return
    end

    if kind ~= Kind.INLINE_FRAGMENT and kind ~= Kind.FRAGMENT_DEFINITION then
        local v3

        if kind == Kind.VARIABLE_DEFINITION then
            v1 = typeFromAST(_schema, a2.type)
            table.insert(self._inputTypeStack, if not isInputType(v1) then null else v1)

            return
        end

        if kind == Kind.ARGUMENT then
            v1 = nil
            local type_2 = nil
            v3 = self:getDirective()
            local v4 = if not v3 then self:getFieldDef() else v3

            if v4 then
                v1 = Array.find(
                    v4.args,
                    function(a1) -- Line: 297; upvalues: a2 (val)
                        return a1.name == a2.name.value
                    end
                )

                if v1 then
                    type_2 = v1.type
                end
            end

            self._argument = v1
            table.insert(self._defaultValueStack, if not v1 then null else v1.defaultValue)
            table.insert(self._inputTypeStack, if not isInputType(type_2) then null else type_2)

            return
        end

        if kind == Kind.LIST then
            v1 = getNullableType(self:getInputType())
            local ofType = if not isListType(v1) then v1 else v1.ofType

            table.insert(self._defaultValueStack, null)
            table.insert(self._inputTypeStack, if not isInputType(ofType) then null else ofType)

            return
        end

        if kind ~= Kind.OBJECT_FIELD then
            if kind == Kind.ENUM then
                v1 = getNamedType(self:getInputType())
                v2 = nil

                if isEnumType(v1) then
                    v2 = v1:getValue(a2.value)
                end

                self._enumValue = v2

                return
            end

            return
        end

        v1 = getNamedType(self:getInputType())
        local type_3 = nil
        v3 = nil

        if isInputObjectType(v1) then
            v3 = (v1:getFields()):get(a2.name.value)

            if v3 then
                type_3 = v3.type
            end
        end

        table.insert(self._defaultValueStack, if not v3 then null else v3.defaultValue)
        table.insert(self._inputTypeStack, if not isInputType(type_3) then null else type_3)

        return
    end

    local typeCondition = a2.typeCondition
    v2 = if not typeCondition then
        getNamedType(self:getType())
    else
        typeFromAST(_schema, typeCondition)

    table.insert(self._typeStack, if not isOutputType(v2) then null else v2)
end

function v1:leave(a2) -- Line: 343; upvalues: Kind (val)
    local kind = a2.kind

    if kind == Kind.SELECTION_SET then
        table.remove(self._parentTypeStack)
        return
    end

    if kind == Kind.FIELD then
        table.remove(self._fieldDefStack)
        table.remove(self._typeStack)

        return
    end

    if kind == Kind.DIRECTIVE then
        self._directive = nil
        return
    end

    if kind ~= Kind.OPERATION_DEFINITION
        and kind ~= Kind.INLINE_FRAGMENT
        and kind ~= Kind.FRAGMENT_DEFINITION then
        if kind == Kind.VARIABLE_DEFINITION then
            table.remove(self._inputTypeStack)
            return
        end

        if kind == Kind.ARGUMENT then
            self._argument = nil
            table.remove(self._defaultValueStack)
            table.remove(self._inputTypeStack)

            return
        end

        if kind ~= Kind.LIST and kind ~= Kind.OBJECT_FIELD then
            if kind == Kind.ENUM then
                self._enumValue = nil
            end

            return
        end

        table.remove(self._defaultValueStack)
        table.remove(self._inputTypeStack)

        return
    end

    table.remove(self._typeStack)
end

function getFieldDef(a1, a2, a3)
    -- Line: 377
    -- upvalues: SchemaMetaFieldDef (val), TypeMetaFieldDef (val), TypeNameMetaFieldDef (val), isCompositeType (val)
    -- upvalues: isObjectType (val), isInterfaceType (val)
    local value = a3.name.value

    if value == SchemaMetaFieldDef.name and a1:getQueryType() == a2 then
        return SchemaMetaFieldDef
    end

    if value == TypeMetaFieldDef.name and a1:getQueryType() == a2 then
        return TypeMetaFieldDef
    end

    if value == TypeNameMetaFieldDef.name and isCompositeType(a2) then
        return TypeNameMetaFieldDef
    end

    if not isObjectType(a2) and not isInterfaceType(a2) then
        return nil
    end

    return a2:getFields():get(value)
end

return {
    TypeInfo = v1,
    visitWithTypeInfo = function(a1, a2) -- Line: 404; upvalues: getVisitFn (val), isNode (val); types: a1: table
        return {
            enter = function(a1_2, a2_2, ...) -- Line: 409; upvalues: a1 (val), getVisitFn (upval), a2 (val), isNode (upval)
                a1:enter(a2_2)

                local v1 = getVisitFn(a2, a2_2.kind, false)

                if not v1 then
                    return nil
                end

                local v2 = v1(a2, a2_2, ...)

                if v2 ~= nil then
                    a1:leave(a2_2)

                    if isNode(v2) then
                        a1:enter(v2)
                    end
                end

                return v2
            end,
            leave = function(a1_2, a2_2, ...) -- Line: 428; upvalues: getVisitFn (upval), a2 (val), a1 (val)
                local v1 = getVisitFn(a2, a2_2.kind, true)
                local v2 = nil

                if v1 then
                    v2 = v1(a2, a2_2, ...)
                end

                a1:leave(a2_2)

                return v2
            end,
        }
    end,
}