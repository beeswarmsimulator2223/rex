-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.SduiMockUtils
-- Decompile time: 13.99 ms

local createStructValue

function createStructValue(a1) -- Line: 42; upvalues: createStructValue (ref)
    local v1
    local v2 = typeof(a1)

    if a1 == nil then
        return {kind = {type = "null_value", value = 0}}
    end

    if v2 == "string" then
        return {kind = {type = "string_value", value = a1}}
    end

    if v2 == "number" then
        return {kind = {type = "number_value", value = a1}}
    end

    if v2 == "boolean" then
        return {kind = {type = "bool_value", value = a1}}
    end

    if v2 ~= "table" then
        error((("createStructValue cannot represent a %*"):format(v2)))
    end

    if next(a1) ~= nil and a1[1] == nil then
        v1 = {}

        for i, j in a1 do
            v1[i] = (createStructValue(j))
        end

        return {kind = {type = "struct_value", value = {fields = v1}}}
    end

    v1 = {}

    for k, n in a1 do
        v1[k] = (createStructValue(n))
    end

    return {kind = {type = "list_value", value = {values = v1}}}
end

return {
    createLiteralKind = function(a1) -- Line: 16
        return {type = "literal", value = a1}
    end,
    createBindingPathKind = function(a1) -- Line: 26; types: a1: string
        return {type = "binding_path", value = a1}
    end,
    createStructValue = createStructValue,
    createMockStruct = function(a1) -- Line: 84; upvalues: createStructValue (ref); types: a1: table
        local v1 = {}

        for i, j in a1 do
            v1[i] = (createStructValue(j))
        end

        return {fields = v1}
    end,
    createLiteralProp = function(a1, a2) -- Line: 104; types: a2: string
        return {kind = {type = "literal", value = a1}, descriptor = {name = a2, fullName = a2}}
    end,
    createBindingPathProp = function(a1, a2) -- Line: 132; types: a1: string, a2: string
        return {kind = {type = "binding_path", value = a1}, descriptor = {name = a2, fullName = a2}}
    end,
    createTokenProp = function(a1, a2) -- Line: 118; types: a2: string
        return {kind = {type = "token", value = a1}, descriptor = {name = a2, fullName = a2}}
    end,
    createMockInlineComponent = function(a1, a2) -- Line: 175; types: a1: string, a2: table?
        return {kind = {value = {props = a2, shared = {component_type = a1}}}}
    end,
    createMockInputForNestedComponent = function(a1, a2) -- Line: 195; types: a1: string
        if a1 == "literal" then
            return {kind = {type = "literal", value = {kind = {value = a2}}}}
        end

        if a1 == "translation" then
            return {kind = {type = "translation", value = a2}}
        end

        return {kind = {type = "binding_path", value = a2}}
    end,
    createMockConditionalPropValue = function(a1, a2) -- Line: 248; types: a1: table
        return {
            kind = {type = "conditional", value = {options = a1}},
            descriptor = {fullName = a2, name = a2},
        }
    end,
    createMockConditionalOptions = function(a1) -- Line: 403; types: a1: table
        return {options = a1}
    end,
    createMockComparisonConditionOption = function(a1, a2, a3, a4) -- Line: 267; types: a1: string, a2: string, a4: table
        return {
            condition = {kind = {type = "comparison", value = {op = a1, field = a2, kind = {value = a3}}}},
            kind = a4,
        }
    end,
    createMockIsNullConditionOption = function(a1, a2) -- Line: 290; types: a1: string, a2: table
        return {condition = {kind = {type = "is_null", value = {field = a1}}}, kind = a2}
    end,
    createMockIsNotNullConditionOption = function(a1, a2) -- Line: 304; types: a1: string, a2: table
        return {condition = {kind = {type = "is_not_null", value = {field = a1}}}, kind = a2}
    end,
    createMockIsEmptyConditionOption = function(a1, a2) -- Line: 318; types: a1: string, a2: table
        return {condition = {kind = {type = "is_empty", value = {field = a1}}}, kind = a2}
    end,
    createMockIsNotEmptyConditionOption = function(a1, a2) -- Line: 332; types: a1: string, a2: table
        return {condition = {kind = {type = "is_not_empty", value = {field = a1}}}, kind = a2}
    end,
    createMockContainsConditionOption = function(a1, a2, a3, a4) -- Line: 346; types: a1: string, a2: string, a3: string, a4: table
        return {
            condition = {kind = {type = "contains", value = {field = a1, kind = {type = a2, value = a3}}}},
            kind = a4,
        }
    end,
    createMockAndConditionOption = function(a1, a2) -- Line: 369; types: a1: table, a2: table
        return {condition = {kind = {type = "and_condition", value = {conditions = a1}}}, kind = a2}
    end,
    createMockOrConditionOption = function(a1, a2) -- Line: 383; types: a1: table, a2: table
        return {condition = {kind = {type = "or_condition", value = {conditions = a1}}}, kind = a2}
    end,
    createMockNestedComponentConditionalOption = function(a1, a2, a3) -- Line: 231
        return {condition = a1, kind = {type = "literal", value = {roblox_component = a2, inputs = a3}}}
    end,
}