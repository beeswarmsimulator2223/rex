-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.ValidationContext
-- Decompile time: 8.64 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Map = LuauPolyfill.Map
local jsutils = Parent_2.jsutils

require(jsutils.ObjMap)

local language = Parent_2.language
local Kind = require(language.kinds).Kind
local visit = (require(language.visitor)).visit

require(language.ast)
require(Parent_2.error.GraphQLError)

local TypeInfo_2 = require(Parent_2.utilities.TypeInfo)
local TypeInfo = TypeInfo_2.TypeInfo
local visitWithTypeInfo = TypeInfo_2.visitWithTypeInfo

require(Parent_2.type.schema)
require(Parent_2.type.directives)
require(Parent_2.type.definition)

local u47 = {}
local u48 = {__index = u47}

function u47.new(a1, a2) -- Line: 100; upvalues: u48 (val); types: a2: function
    return (setmetatable(
        {_ast = a1, _fragmentSpreads = {}, _recursivelyReferencedFragments = {}, _onError = a2},
        u48
    ))
end

function u47.reportError(a1, a2) -- Line: 115
    a1._onError(a2)
end

function u47:getDocument() -- Line: 119
    return self._ast
end

function u47:getFragment(a2) -- Line: 123; upvalues: Kind (val); types: self: table, a2: string
    local _fragments

    if not self._fragments then
        _fragments = {}

        for i, v in ipairs(self:getDocument().definitions) do
            if v.kind == Kind.FRAGMENT_DEFINITION then
                _fragments[v.name.value] = v
            end
        end

        self._fragments = _fragments
    else
        _fragments = self._fragments
    end

    return _fragments[a2]
end

function u47:getFragmentSpreads(a2) -- Line: 139; upvalues: Kind (val)
    local v1 = self._fragmentSpreads[a2] or {}

    if not self._fragmentSpreads[a2] then
        local v2 = {a2}
        local v3, v4 = self, a2

        while #v2 ~= 0 do
            for i, v in ipairs((table.remove(v2)).selections) do
                if v.kind == Kind.FRAGMENT_SPREAD then
                    table.insert(v1, v)
                elseif v.selectionSet then
                    table.insert(v2, v.selectionSet)
                end
            end
        end

        v3._fragmentSpreads[v4] = v1
    end

    return v1
end

function u47:getRecursivelyReferencedFragments(a2) -- Line: 165
    local v1 = self._recursivelyReferencedFragments[a2] or {}

    if not self._recursivelyReferencedFragments[a2] then
        local v2, value
        local v3 = {}
        local v4 = {a2.selectionSet}
        local v5, v6 = self, a2

        while #v4 ~= 0 do
            for i, v in ipairs(v5:getFragmentSpreads((table.remove(v4)))) do
                value = v.name.value

                if v3[value] ~= true then
                    v3[value] = true
                    v2 = v5:getFragment(value)

                    if v2 then
                        table.insert(v1, v2)
                        table.insert(v4, v2.selectionSet)
                    end
                end
            end
        end

        v5._recursivelyReferencedFragments[v6] = v1
    end

    return v1
end

local v1 = {__index = u47}
local v2 = setmetatable(
    {},
    v1
)
local u59 = {__index = v2}

function v2.new(a1, a2, a3) -- Line: 208; upvalues: u47 (val), u59 (val); types: a3: function
    local v1 = u47.new(a1, a3)
    v1._schema = a2

    return (setmetatable(v1, u59))
end

function v2.getSchema(a1) -- Line: 218
    return a1._schema
end

local v3 = {__index = u47}
v1 = setmetatable(
    {},
    v3
)
local u66 = {__index = v1}

function v1.new(a1, a2, a3, a4) -- Line: 257; upvalues: u47 (val), Map (val), u66 (val); types: a4: function
    local v1 = u47.new(a2, a4)
    v1._schema = a1
    v1._typeInfo = a3
    v1._variableUsages = Map.new()
    v1._recursiveVariableUsages = Map.new()

    return (setmetatable(v1, u66))
end

function v1.getSchema(a1) -- Line: 274
    return a1._schema
end

function v1:getVariableUsages(a2) -- Line: 278; upvalues: TypeInfo (val), visit (val), visitWithTypeInfo (val)
    local v1 = self._variableUsages[a2]

    if not v1 then
        local u4 = {}
        local u8 = TypeInfo.new(self._schema)

        visit(
            a2,
            visitWithTypeInfo(
                u8,
                {
                    VariableDefinition = function() -- Line: 286
                        return false
                    end,
                    Variable = function(a1, a2) -- Line: 289; upvalues: u4 (val), u8 (val)
                        table.insert(
                            u4,
                            {
                                node = a2,
                                type = u8:getInputType(),
                                defaultValue = u8:getDefaultValue(),
                            }
                        )
                    end,
                }
            )
        )

        self._variableUsages[a2] = u4
    end

    return v1
end

function v1.getRecursiveVariableUsages(a1, a2) -- Line: 305; upvalues: Array (val)
    local v1 = a1._recursiveVariableUsages[a2]

    if not v1 then
        v1 = a1:getVariableUsages(a2)

        for i, v in ipairs(a1:getRecursivelyReferencedFragments(a2)) do
            v1 = Array.concat(v1, a1:getVariableUsages(v))
        end

        a1._recursiveVariableUsages[a2] = v1
    end

    return v1
end

function v1:getType() -- Line: 319
    return self._typeInfo:getType()
end

function v1:getParentType() -- Line: 323
    return self._typeInfo:getParentType()
end

function v1:getInputType() -- Line: 327
    return self._typeInfo:getInputType()
end

function v1:getParentInputType() -- Line: 331
    return self._typeInfo:getParentInputType()
end

function v1:getFieldDef() -- Line: 335
    return self._typeInfo:getFieldDef()
end

function v1:getDirective() -- Line: 339
    return self._typeInfo:getDirective()
end

function v1:getArgument() -- Line: 343
    return self._typeInfo:getArgument()
end

function v1:getEnumValue() -- Line: 347
    return self._typeInfo:getEnumValue()
end

return {ASTValidationContext = u47, SDLValidationContext = v2, ValidationContext = v1}