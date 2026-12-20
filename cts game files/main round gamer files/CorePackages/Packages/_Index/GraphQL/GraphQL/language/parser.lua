-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.language.parser
-- Decompile time: 27.32 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent

require(Parent_2.LuauPolyfill)
require(Parent.error)

local tokenKind = require(Parent_3.tokenKind)
local Location = (require(Parent_3.ast)).Location
local Source = (require(Parent_3.source)).Source
local lexer = require(Parent_3.lexer)
local Lexer = lexer.Lexer
local isPunctuatorTokenKind = lexer.isPunctuatorTokenKind
local TokenKind = tokenKind.TokenKind
local DirectiveLocation = require(Parent_3.directiveLocation).DirectiveLocation
local Kind = require(Parent_3.kinds).Kind
local syntaxError = require(script.Parent.Parent.error.syntaxError).syntaxError
local getTokenDesc = nil
local getTokenKindDesc = nil
local u45 = {}
u45.__index = u45

function u45.new(a1, a2) -- Line: 262; upvalues: Source (val), Lexer (val), u45 (val); types: a2: table?
    return (setmetatable(
        {
            _lexer = Lexer.new(if typeof(a1) ~= "string" then a1 else Source.new(a1)),
            _options = a2,
        },
        u45
    ))
end

function u45:parseName() -- Line: 280; upvalues: TokenKind (val), Kind (val)
    local v1 = self:expectToken(TokenKind.NAME)
    return {kind = Kind.NAME, value = v1.value, loc = self:loc(v1)}
end

function u45:parseDocument() -- Line: 294; upvalues: Kind (val), TokenKind (val)
    local token = self._lexer.token
    return {
        kind = Kind.DOCUMENT,
        definitions = self:many(TokenKind.SOF, self.parseDefinition, TokenKind.EOF),
        loc = self:loc(token),
    }
end

function u45.parseDefinition(a1) -- Line: 314; upvalues: TokenKind (val)
    if not a1:peek(TokenKind.NAME) then
        if a1:peek(TokenKind.BRACE_L) then
            return a1:parseOperationDefinition()
        end

        if a1:peekDescription() then
            return a1:parseTypeSystemDefinition()
        end

        error(a1:unexpected())

        return
    end

    local value = a1._lexer.token.value

    if value ~= "query" and value ~= "mutation" and value ~= "subscription" then
        if value == "fragment" then
            return a1:parseFragmentDefinition()
        end

        if value ~= "schema"
            and value ~= "scalar"
            and value ~= "type"
            and value ~= "interface"
            and value ~= "union"
            and value ~= "enum"
            and value ~= "input"
            and value ~= "directive" then
            if value == "extend" then
                return a1:parseTypeSystemExtension()
            end

            error(a1:unexpected())

            return
        end

        return a1:parseTypeSystemDefinition()
    end

    return a1:parseOperationDefinition()
end

function u45:parseOperationDefinition() -- Line: 351; upvalues: TokenKind (val), Kind (val)
    local token = self._lexer.token

    if self:peek(TokenKind.BRACE_L) then
        return {
            operation = "query",
            kind = Kind.OPERATION_DEFINITION,
            variableDefinitions = {},
            directives = {},
            selectionSet = self:parseSelectionSet(),
            loc = self:loc(token),
        }
    end

    local v1 = self:parseOperationType()
    local v2 = nil

    if self:peek(TokenKind.NAME) then
        v2 = self:parseName()
    end

    return {
        kind = Kind.OPERATION_DEFINITION,
        operation = v1,
        name = v2,
        variableDefinitions = self:parseVariableDefinitions(),
        directives = self:parseDirectives(false),
        selectionSet = self:parseSelectionSet(),
        loc = self:loc(token),
    }
end

function u45:parseOperationType() -- Line: 384; upvalues: TokenKind (val)
    local v1 = self:expectToken(TokenKind.NAME)

    if v1.value == "query" then
        return "query"
    end

    if v1.value == "mutation" then
        return "mutation"
    end

    if v1.value == "subscription" then
        return "subscription"
    end

    error(self:unexpected(v1))
end

function u45:parseVariableDefinitions() -- Line: 401; upvalues: TokenKind (val)
    return self:optionalMany(TokenKind.PAREN_L, self.parseVariableDefinition, TokenKind.PAREN_R)
end

function u45.parseVariableDefinition(a1) -- Line: 408; upvalues: TokenKind (val), Kind (val)
    local token = a1._lexer.token
    local v1 = a1:parseVariable()

    a1:expectToken(TokenKind.COLON)

    return {
        kind = Kind.VARIABLE_DEFINITION,
        variable = v1,
        type = a1:parseTypeReference(),
        defaultValue = if not a1:expectOptionalToken(TokenKind.EQUALS) then nil else a1:parseValueLiteral(true),
        directives = a1:parseDirectives(true),
        loc = a1:loc(token),
    }
end

function u45:parseVariable() -- Line: 428; upvalues: TokenKind (val), Kind (val)
    local token = self._lexer.token
    self:expectToken(TokenKind.DOLLAR)

    return {kind = Kind.VARIABLE, name = self:parseName(), loc = self:loc(token)}
end

function u45:parseSelectionSet() -- Line: 441; upvalues: Kind (val), TokenKind (val)
    local token = self._lexer.token
    return {
        kind = Kind.SELECTION_SET,
        selections = self:many(TokenKind.BRACE_L, self.parseSelection, TokenKind.BRACE_R),
        loc = self:loc(token),
    }
end

function u45.parseSelection(a1) -- Line: 456; upvalues: TokenKind (val)
    if a1:peek(TokenKind.SPREAD) then
        return a1:parseFragment()
    end

    return a1:parseField()
end

function u45:parseField() -- Line: 469; upvalues: TokenKind (val), Kind (val)
    local v1
    local token = self._lexer.token
    local v2 = self:parseName()
    local v3 = nil

    if not self:expectOptionalToken(TokenKind.COLON) then
        v1 = v2
    else
        v3 = v2
        v1 = self:parseName()
    end

    local v4 = {
        kind = Kind.FIELD,
        alias = v3,
        name = v1,
        arguments = self:parseArguments(false),
        directives = self:parseDirectives(false),
    }
    v4.selectionSet = self:peek(TokenKind.BRACE_L) and self:parseSelectionSet() or nil
    v4.loc = self:loc(token)

    return v4
end

function u45:parseArguments(a2) -- Line: 497; upvalues: TokenKind (val); types: self: table, a2: boolean
    local parseConstArgument = if not a2 then self.parseArgument else self.parseConstArgument
    return self:optionalMany(TokenKind.PAREN_L, parseConstArgument, TokenKind.PAREN_R)
end

function u45.parseArgument(a1) -- Line: 510; upvalues: TokenKind (val), Kind (val)
    local token = a1._lexer.token
    local v1 = a1:parseName()

    a1:expectToken(TokenKind.COLON)

    return {
        kind = Kind.ARGUMENT,
        name = v1,
        value = a1:parseValueLiteral(false),
        loc = a1:loc(token),
    }
end

function u45.parseConstArgument(a1) -- Line: 523; upvalues: TokenKind (val), Kind (val)
    local token = a1._lexer.token
    local v1 = a1:parseName()

    a1:expectToken(TokenKind.COLON)

    return {
        kind = Kind.ARGUMENT,
        name = v1,
        value = a1:parseValueLiteral(true),
        loc = a1:loc(token),
    }
end

function u45:parseFragment() -- Line: 545; upvalues: TokenKind (val), Kind (val)
    local token = self._lexer.token
    self:expectToken(TokenKind.SPREAD)

    local v1 = self:expectOptionalKeyword("on")

    if not v1 and self:peek(TokenKind.NAME) then
        return {
            kind = Kind.FRAGMENT_SPREAD,
            name = self:parseFragmentName(),
            directives = self:parseDirectives(false),
            loc = self:loc(token),
        }
    end

    return {
        kind = Kind.INLINE_FRAGMENT,
        typeCondition = if not v1 then nil else self:parseNamedType(),
        directives = self:parseDirectives(false),
        selectionSet = self:parseSelectionSet(),
        loc = self:loc(token),
    }
end

function u45:parseFragmentDefinition() -- Line: 573; upvalues: Kind (val)
    local v1
    local token = self._lexer.token

    self:expectKeyword("fragment")

    local _options = self._options and self._options.experimentalFragmentVariables

    if _options ~= true then
        v1 = self:parseFragmentName()
        self:expectKeyword("on")

        return {
            kind = Kind.FRAGMENT_DEFINITION,
            name = v1,
            typeCondition = self:parseNamedType(),
            directives = self:parseDirectives(false),
            selectionSet = self:parseSelectionSet(),
            loc = self:loc(token),
        }
    end

    v1 = self:parseFragmentName()
    local v2 = self:parseVariableDefinitions()

    self:expectKeyword("on")

    return {
        kind = Kind.FRAGMENT_DEFINITION,
        name = v1,
        variableDefinitions = v2,
        typeCondition = self:parseNamedType(),
        directives = self:parseDirectives(false),
        selectionSet = self:parseSelectionSet(),
        loc = self:loc(token),
    }
end

function u45:parseFragmentName() -- Line: 616
    if self._lexer.token.value == "on" then
        error(self:unexpected())
    end

    return self:parseName()
end

function u45:parseValueLiteral(a2)
    -- Line: 643
    -- upvalues: TokenKind (val), Kind (val)
    -- types: self: table, a2: boolean
    local token = self._lexer.token
    local kind = token.kind

    if kind == TokenKind.BRACKET_L then
        return self:parseList(a2)
    end

    if kind == TokenKind.BRACE_L then
        return self:parseObject(a2)
    end

    if kind == TokenKind.INT then
        self._lexer:advance()
        return {kind = Kind.INT, value = token.value, loc = self:loc(token)}
    end

    if kind == TokenKind.FLOAT then
        self._lexer:advance()
        return {kind = Kind.FLOAT, value = token.value, loc = self:loc(token)}
    end

    if kind ~= TokenKind.STRING and kind ~= TokenKind.BLOCK_STRING then
        if kind ~= TokenKind.NAME then
            if kind == TokenKind.DOLLAR and not a2 then
                return self:parseVariable()
            end

            error(self:unexpected())

            return
        end

        self._lexer:advance()

        local value = token.value

        if value == "true" then
            return {value = true, kind = Kind.BOOLEAN, loc = self:loc(token)}
        end

        if value == "false" then
            return {value = false, kind = Kind.BOOLEAN, loc = self:loc(token)}
        end

        if value == "null" then
            return {kind = Kind.NULL, loc = self:loc(token)}
        end

        return {kind = Kind.ENUM, value = value, loc = self:loc(token)}
    end

    return self:parseStringLiteral()
end

function u45:parseStringLiteral() -- Line: 692; upvalues: Kind (val), TokenKind (val)
    local token = self._lexer.token
    self._lexer:advance()

    return {
        kind = Kind.STRING,
        value = token.value,
        block = token.kind == TokenKind.BLOCK_STRING,
        loc = self:loc(token),
    }
end

function u45:parseList(a2) -- Line: 708; upvalues: Kind (val), TokenKind (val); types: self: table, a2: boolean
    local token = self._lexer.token
    return {
        kind = Kind.LIST,
        values = self:any(
            TokenKind.BRACKET_L,
            function() -- Line: 710; upvalues: self (val), a2 (val)
                return self:parseValueLiteral(a2)
            end,
            TokenKind.BRACKET_R
        ),
        loc = self:loc(token),
    }
end

function u45:parseObject(a2) -- Line: 725; upvalues: Kind (val), TokenKind (val); types: self: table, a2: boolean
    local token = self._lexer.token
    return {
        kind = Kind.OBJECT,
        fields = self:any(
            TokenKind.BRACE_L,
            function() -- Line: 727; upvalues: self (val), a2 (val)
                return self:parseObjectField(a2)
            end,
            TokenKind.BRACE_R
        ),
        loc = self:loc(token),
    }
end

function u45:parseObjectField(a2)
    -- Line: 740
    -- upvalues: TokenKind (val), Kind (val)
    -- types: self: table, a2: boolean
    local token = self._lexer.token
    local v1 = self:parseName()

    self:expectToken(TokenKind.COLON)

    return {
        kind = Kind.OBJECT_FIELD,
        name = v1,
        value = self:parseValueLiteral(a2),
        loc = self:loc(token),
    }
end

function u45:parseDirectives(a2) -- Line: 753; upvalues: TokenKind (val)
    local v1 = {}

    while true do
        if not self:peek(TokenKind.AT) then
            break
        end

        table.insert(v1, (self:parseDirective(a2)))
    end

    return v1
end

function u45:parseDirective(a2) -- Line: 764; upvalues: TokenKind (val), Kind (val)
    local token = self._lexer.token
    self:expectToken(TokenKind.AT)

    return {
        kind = Kind.DIRECTIVE,
        name = self:parseName(),
        arguments = self:parseArguments(a2),
        loc = self:loc(token),
    }
end

function u45:parseTypeReference() -- Line: 783; upvalues: TokenKind (val), Kind (val)
    local v1
    local token = self._lexer.token

    if not self:expectOptionalToken(TokenKind.BRACKET_L) then
        v1 = self:parseNamedType()
    else
        local v2 = self:parseTypeReference()
        self:expectToken(TokenKind.BRACKET_R)

        v1 = {kind = Kind.LIST_TYPE, type = v2, loc = self:loc(token)}
    end

    if self:expectOptionalToken(TokenKind.BANG) then
        return {kind = Kind.NON_NULL_TYPE, type = v1, loc = self:loc(token)}
    end

    return v1
end

function u45:parseNamedType() -- Line: 816; upvalues: Kind (val)
    local token = self._lexer.token
    return {kind = Kind.NAMED_TYPE, name = self:parseName(), loc = self:loc(token)}
end

function u45:parseTypeSystemDefinition() -- Line: 839; upvalues: TokenKind (val)
    local token = if not self:peekDescription() then
        self._lexer.token
    else
        self._lexer:lookahead()

    if token.kind == TokenKind.NAME then
        local value = token.value

        if value == "schema" then
            return self:parseSchemaDefinition()
        end

        if value == "scalar" then
            return self:parseScalarTypeDefinition()
        end

        if value == "type" then
            return self:parseObjectTypeDefinition()
        end

        if value == "interface" then
            return self:parseInterfaceTypeDefinition()
        end

        if value == "union" then
            return self:parseUnionTypeDefinition()
        end

        if value == "enum" then
            return self:parseEnumTypeDefinition()
        end

        if value == "input" then
            return self:parseInputObjectTypeDefinition()
        end

        if value == "directive" then
            return self:parseDirectiveDefinition()
        end
    end

    error(self:unexpected(token))
end

function u45:peekDescription() -- Line: 869; upvalues: TokenKind (val)
    return self:peek(TokenKind.STRING) or self:peek(TokenKind.BLOCK_STRING)
end

function u45:parseDescription() -- Line: 876
    if self:peekDescription() then
        return self:parseStringLiteral()
    end
end

function u45:parseSchemaDefinition() -- Line: 886; upvalues: TokenKind (val), Kind (val)
    local token = self._lexer.token
    local v1 = self:parseDescription()

    self:expectKeyword("schema")

    return {
        kind = Kind.SCHEMA_DEFINITION,
        description = v1,
        directives = self:parseDirectives(true),
        operationTypes = self:many(TokenKind.BRACE_L, self.parseOperationTypeDefinition, TokenKind.BRACE_R),
        loc = self:loc(token),
    }
end

function u45.parseOperationTypeDefinition(a1) -- Line: 908; upvalues: TokenKind (val), Kind (val)
    local token = a1._lexer.token
    local v1 = a1:parseOperationType()

    a1:expectToken(TokenKind.COLON)

    return {
        kind = Kind.OPERATION_TYPE_DEFINITION,
        operation = v1,
        type = a1:parseNamedType(),
        loc = a1:loc(token),
    }
end

function u45:parseScalarTypeDefinition() -- Line: 925; upvalues: Kind (val)
    local token = self._lexer.token
    local v1 = self:parseDescription()

    self:expectKeyword("scalar")

    return {
        kind = Kind.SCALAR_TYPE_DEFINITION,
        description = v1,
        name = self:parseName(),
        directives = self:parseDirectives(true),
        loc = self:loc(token),
    }
end

function u45:parseObjectTypeDefinition() -- Line: 945; upvalues: Kind (val)
    local token = self._lexer.token
    local v1 = self:parseDescription()

    self:expectKeyword("type")

    return {
        kind = Kind.OBJECT_TYPE_DEFINITION,
        description = v1,
        name = self:parseName(),
        interfaces = self:parseImplementsInterfaces(),
        directives = self:parseDirectives(true),
        fields = self:parseFieldsDefinition(),
        loc = self:loc(token),
    }
end

function u45:parseImplementsInterfaces() -- Line: 969; upvalues: TokenKind (val)
    if self:expectOptionalKeyword("implements") then
        return self:delimitedMany(TokenKind.AMP, self.parseNamedType)
    end

    return {}
end

function u45:parseFieldsDefinition() -- Line: 980; upvalues: TokenKind (val)
    return self:optionalMany(TokenKind.BRACE_L, self.parseFieldDefinition, TokenKind.BRACE_R)
end

function u45.parseFieldDefinition(a1) -- Line: 988; upvalues: TokenKind (val), Kind (val)
    local token = a1._lexer.token
    local v1 = a1:parseDescription()
    local v2 = a1:parseName()
    local v3 = a1:parseArgumentDefs()

    a1:expectToken(TokenKind.COLON)

    return {
        kind = Kind.FIELD_DEFINITION,
        description = v1,
        name = v2,
        arguments = v3,
        type = a1:parseTypeReference(),
        directives = a1:parseDirectives(true),
        loc = a1:loc(token),
    }
end

function u45:parseArgumentDefs() -- Line: 1010; upvalues: TokenKind (val)
    return self:optionalMany(TokenKind.PAREN_L, self.parseInputValueDef, TokenKind.PAREN_R)
end

function u45.parseInputValueDef(a1) -- Line: 1018; upvalues: TokenKind (val), Kind (val)
    local token = a1._lexer.token
    local v1 = a1:parseDescription()
    local v2 = a1:parseName()

    a1:expectToken(TokenKind.COLON)

    local v3 = a1:parseTypeReference()
    local v4 = nil

    if a1:expectOptionalToken(TokenKind.EQUALS) then
        v4 = a1:parseValueLiteral(true)
    end

    return {
        kind = Kind.INPUT_VALUE_DEFINITION,
        description = v1,
        name = v2,
        type = v3,
        defaultValue = v4,
        directives = a1:parseDirectives(true),
        loc = a1:loc(token),
    }
end

function u45:parseInterfaceTypeDefinition() -- Line: 1044; upvalues: Kind (val)
    local token = self._lexer.token
    local v1 = self:parseDescription()

    self:expectKeyword("interface")

    return {
        kind = Kind.INTERFACE_TYPE_DEFINITION,
        description = v1,
        name = self:parseName(),
        interfaces = self:parseImplementsInterfaces(),
        directives = self:parseDirectives(true),
        fields = self:parseFieldsDefinition(),
        loc = self:loc(token),
    }
end

function u45:parseUnionTypeDefinition() -- Line: 1067; upvalues: Kind (val)
    local token = self._lexer.token
    local v1 = self:parseDescription()

    self:expectKeyword("union")

    return {
        kind = Kind.UNION_TYPE_DEFINITION,
        description = v1,
        name = self:parseName(),
        directives = self:parseDirectives(true),
        types = self:parseUnionMemberTypes(),
        loc = self:loc(token),
    }
end

function u45:parseUnionMemberTypes() -- Line: 1089; upvalues: TokenKind (val)
    local v1 = {}

    if self:expectOptionalToken(TokenKind.EQUALS) then
        self:expectOptionalToken(TokenKind.PIPE)

        repeat
            table.insert(v1, (self:parseNamedType()))
        until not self:expectOptionalToken(TokenKind.PIPE)
    end

    return v1
end

function u45:parseEnumTypeDefinition() -- Line: 1105; upvalues: Kind (val)
    local token = self._lexer.token
    local v1 = self:parseDescription()

    self:expectKeyword("enum")

    return {
        kind = Kind.ENUM_TYPE_DEFINITION,
        description = v1,
        name = self:parseName(),
        directives = self:parseDirectives(true),
        values = self:parseEnumValuesDefinition(),
        loc = self:loc(token),
    }
end

function u45:parseEnumValuesDefinition() -- Line: 1125; upvalues: TokenKind (val)
    return self:optionalMany(TokenKind.BRACE_L, self.parseEnumValueDefinition, TokenKind.BRACE_R)
end

function u45.parseEnumValueDefinition(a1) -- Line: 1134; upvalues: Kind (val)
    local token = a1._lexer.token
    return {
        kind = Kind.ENUM_VALUE_DEFINITION,
        description = a1:parseDescription(),
        name = a1:parseName(),
        directives = a1:parseDirectives(true),
        loc = a1:loc(token),
    }
end

function u45:parseInputObjectTypeDefinition() -- Line: 1152; upvalues: Kind (val)
    local token = self._lexer.token
    local v1 = self:parseDescription()

    self:expectKeyword("input")

    return {
        kind = Kind.INPUT_OBJECT_TYPE_DEFINITION,
        description = v1,
        name = self:parseName(),
        directives = self:parseDirectives(true),
        fields = self:parseInputFieldsDefinition(),
        loc = self:loc(token),
    }
end

function u45:parseInputFieldsDefinition() -- Line: 1172; upvalues: TokenKind (val)
    return self:optionalMany(TokenKind.BRACE_L, self.parseInputValueDef, TokenKind.BRACE_R)
end

function u45:parseTypeSystemExtension() -- Line: 1189; upvalues: TokenKind (val)
    local v1 = self._lexer:lookahead()

    if v1.kind == TokenKind.NAME then
        local value = v1.value

        if value == "schema" then
            return self:parseSchemaExtension()
        end

        if value == "scalar" then
            return self:parseScalarTypeExtension()
        end

        if value == "type" then
            return self:parseObjectTypeExtension()
        end

        if value == "interface" then
            return self:parseInterfaceTypeExtension()
        end

        if value == "union" then
            return self:parseUnionTypeExtension()
        end

        if value == "enum" then
            return self:parseEnumTypeExtension()
        end

        if value == "input" then
            return self:parseInputObjectTypeExtension()
        end
    end

    error(self:unexpected(v1))
end

function u45:parseSchemaExtension() -- Line: 1219; upvalues: TokenKind (val), Kind (val)
    local token = self._lexer.token
    self:expectKeyword("extend")
    self:expectKeyword("schema")

    local v1 = self:parseDirectives(true)
    local v2 = self:optionalMany(TokenKind.BRACE_L, self.parseOperationTypeDefinition, TokenKind.BRACE_R)

    if #v1 == 0 and #v2 == 0 then
        error(self:unexpected())
    end

    return {
        kind = Kind.SCHEMA_EXTENSION,
        directives = v1,
        operationTypes = v2,
        loc = self:loc(token),
    }
end

function u45:parseScalarTypeExtension() -- Line: 1244; upvalues: Kind (val)
    local token = self._lexer.token
    self:expectKeyword("extend")
    self:expectKeyword("scalar")

    local v1 = self:parseName()
    local v2 = self:parseDirectives(true)

    if #v2 == 0 then
        error(self:unexpected())
    end

    return {
        kind = Kind.SCALAR_TYPE_EXTENSION,
        name = v1,
        directives = v2,
        loc = self:loc(token),
    }
end

function u45:parseObjectTypeExtension() -- Line: 1267; upvalues: Kind (val)
    local token = self._lexer.token
    self:expectKeyword("extend")
    self:expectKeyword("type")

    local v1 = self:parseName()
    local v2 = self:parseImplementsInterfaces()
    local v3 = self:parseDirectives(true)
    local v4 = self:parseFieldsDefinition()

    if #v2 == 0 and #v3 == 0 and #v4 == 0 then
        error(self:unexpected())
    end

    return {
        kind = Kind.OBJECT_TYPE_EXTENSION,
        name = v1,
        interfaces = v2,
        directives = v3,
        fields = v4,
        loc = self:loc(token),
    }
end

function u45:parseInterfaceTypeExtension() -- Line: 1294; upvalues: Kind (val)
    local token = self._lexer.token
    self:expectKeyword("extend")
    self:expectKeyword("interface")

    local v1 = self:parseName()
    local v2 = self:parseImplementsInterfaces()
    local v3 = self:parseDirectives(true)
    local v4 = self:parseFieldsDefinition()

    if #v2 == 0 and #v3 == 0 and #v4 == 0 then
        error(self:unexpected())
    end

    return {
        kind = Kind.INTERFACE_TYPE_EXTENSION,
        name = v1,
        interfaces = v2,
        directives = v3,
        fields = v4,
        loc = self:loc(token),
    }
end

function u45:parseUnionTypeExtension() -- Line: 1320; upvalues: Kind (val)
    local token = self._lexer.token
    self:expectKeyword("extend")
    self:expectKeyword("union")

    local v1 = self:parseName()
    local v2 = self:parseDirectives(true)
    local v3 = self:parseUnionMemberTypes()

    if #v2 == 0 and #v3 == 0 then
        error(self:unexpected())
    end

    return {
        kind = Kind.UNION_TYPE_EXTENSION,
        name = v1,
        directives = v2,
        types = v3,
        loc = self:loc(token),
    }
end

function u45:parseEnumTypeExtension() -- Line: 1344; upvalues: Kind (val)
    local token = self._lexer.token
    self:expectKeyword("extend")
    self:expectKeyword("enum")

    local v1 = self:parseName()
    local v2 = self:parseDirectives(true)
    local v3 = self:parseEnumValuesDefinition()

    if #v2 == 0 and #v3 == 0 then
        error(self:unexpected())
    end

    return {
        kind = Kind.ENUM_TYPE_EXTENSION,
        name = v1,
        directives = v2,
        values = v3,
        loc = self:loc(token),
    }
end

function u45:parseInputObjectTypeExtension() -- Line: 1368; upvalues: Kind (val)
    local token = self._lexer.token
    self:expectKeyword("extend")
    self:expectKeyword("input")

    local v1 = self:parseName()
    local v2 = self:parseDirectives(true)
    local v3 = self:parseInputFieldsDefinition()

    if #v2 == 0 and #v3 == 0 then
        error(self:unexpected())
    end

    return {
        kind = Kind.INPUT_OBJECT_TYPE_EXTENSION,
        name = v1,
        directives = v2,
        fields = v3,
        loc = self:loc(token),
    }
end

function u45:parseDirectiveDefinition() -- Line: 1391; upvalues: TokenKind (val), Kind (val)
    local token = self._lexer.token
    local v1 = self:parseDescription()

    self:expectKeyword("directive")
    self:expectToken(TokenKind.AT)

    local v2 = self:parseName()
    local v3 = self:parseArgumentDefs()
    local v4 = self:expectOptionalKeyword("repeatable")

    self:expectKeyword("on")

    return {
        kind = Kind.DIRECTIVE_DEFINITION,
        description = v1,
        name = v2,
        arguments = v3,
        repeatable = v4,
        locations = self:parseDirectiveLocations(),
        loc = self:loc(token),
    }
end

function u45:parseDirectiveLocations() -- Line: 1417; upvalues: TokenKind (val)
    self:expectOptionalToken(TokenKind.PIPE)

    local v1 = {}

    repeat
        table.insert(v1, (self:parseDirectiveLocation()))
    until not self:expectOptionalToken(TokenKind.PIPE)

    return v1
end

function u45:parseDirectiveLocation() -- Line: 1454; upvalues: DirectiveLocation (val)
    local token = self._lexer.token
    local v1 = self:parseName()

    if DirectiveLocation[v1.value] ~= nil then
        return v1
    end

    error(self:unexpected(token))
end

function u45:loc(a2) -- Line: 1467; upvalues: Location (val)
    local _options = self._options and self._options.noLocation

    if _options ~= true then
        return Location.new(a2, self._lexer.lastToken, self._lexer.source)
    end

    return nil
end

function u45:peek(a2) -- Line: 1477
    return self._lexer.token.kind == a2
end

function u45:expectToken(a2) -- Line: 1485; upvalues: syntaxError (val), getTokenKindDesc (ref), getTokenDesc (ref)
    local token = self._lexer.token

    if token.kind == a2 then
        self._lexer:advance()
        return token
    end

    error(syntaxError(self._lexer.source, token.start, "Expected " .. (getTokenKindDesc(a2)) .. ", found " .. (getTokenDesc(token)) .. "."))
end

function u45:expectOptionalToken(a2) -- Line: 1505
    local token = self._lexer.token

    if token.kind ~= a2 then
        return nil
    end

    self._lexer:advance()

    return token
end

function u45:expectKeyword(a2)
    -- Line: 1518
    -- upvalues: TokenKind (val), syntaxError (val), getTokenDesc (ref)
    -- types: self: table, a2: string
    local token = self._lexer.token

    if token.kind == TokenKind.NAME and token.value == a2 then
        self._lexer:advance()
        return
    end

    error(syntaxError(self._lexer.source, token.start, "Expected \"" .. a2 .. "\", found " .. (getTokenDesc(token)) .. "."))
end

function u45:expectOptionalKeyword(a2) -- Line: 1537; upvalues: TokenKind (val); types: self: table, a2: string
    local token = self._lexer.token

    if token.kind == TokenKind.NAME and token.value == a2 then
        self._lexer:advance()
        return true
    end

    return false
end

function u45:unexpected(a2) -- Line: 1550; upvalues: syntaxError (val), getTokenDesc (ref)
    local token = not (a2 == nil) and a2 or self._lexer.token
    return syntaxError(self._lexer.source, token.start, "Unexpected " .. (getTokenDesc(token)) .. ".")
end

function u45:any(a2, a3, a4) -- Line: 1561; types: self: table, a3: function
    self:expectToken(a2)

    local v1 = {}

    while not self:expectOptionalToken(a4) do
        table.insert(v1, (a3(self)))
    end

    return v1
end

function u45:optionalMany(a2, a3, a4) -- Line: 1582; types: self: table, a3: function
    if not self:expectOptionalToken(a2) then
        return {}
    end

    local v1 = {}

    repeat
        table.insert(v1, (a3(self)))
    until self:expectOptionalToken(a4)

    return v1
end

function u45:many(a2, a3, a4) -- Line: 1604; types: self: table, a3: function
    self:expectToken(a2)

    local v1 = {}

    repeat
        table.insert(v1, (a3(self)))
    until self:expectOptionalToken(a4)

    return v1
end

function u45:delimitedMany(a2, a3) -- Line: 1623; types: self: table, a3: function
    self:expectOptionalToken(a2)

    local v1 = {}

    repeat
        table.insert(v1, (a3(self)))
    until not self:expectOptionalToken(a2)

    return v1
end

function getTokenDesc(a1) -- Line: 1640; upvalues: getTokenKindDesc (ref)
    local value = a1.value
    local v1 = getTokenKindDesc(a1.kind)

    return v1 .. (not (value == nil) and " \"" .. value .. "\"" or "")
end

function getTokenKindDesc(a1) -- Line: 1648; upvalues: isPunctuatorTokenKind (val)
    return isPunctuatorTokenKind(a1) and "\"" .. a1 .. "\"" or a1
end

return {
    Parser = u45,
    parse = function(a1, a2) -- Line: 221; upvalues: u45 (val); types: a2: table?
        return u45.new(a1, a2):parseDocument()
    end,
    parseValue = function(a1, a2) -- Line: 236; upvalues: u45 (val), TokenKind (val); types: a2: table?
        local v1 = u45.new(a1, a2)
        v1:expectToken(TokenKind.SOF)

        local v2 = v1:parseValueLiteral(false)
        v1:expectToken(TokenKind.EOF)

        return v2
    end,
    parseType = function(a1, a2) -- Line: 254; upvalues: u45 (val), TokenKind (val); types: a2: table?
        local v1 = u45.new(a1, a2)
        v1:expectToken(TokenKind.SOF)

        local v2 = v1:parseTypeReference()
        v1:expectToken(TokenKind.EOF)

        return v2
    end,
}