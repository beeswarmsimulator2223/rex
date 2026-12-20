-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.extractExtensionsFromSchema
-- Decompile time: 6.17 ms

local Parent = script.Parent.Parent
local Boolean = (require(Parent.LuauPolyfill)).Boolean
local v1 = {}
local mapSchema = require(script.Parent.mapSchema).mapSchema

require(Parent.GraphQL)
require(script.Parent.types)

local MapperKind = (require(script.Parent.Interfaces)).MapperKind

function v1.extractExtensionsFromSchema(a1) -- Line: 42; upvalues: Boolean (val), mapSchema (val), MapperKind (val)
    local u1 = {}
    u1.schemaExtensions = Boolean.toJSBoolean(a1.extensions) and a1.extensions or {}
    u1.types = {}
    local v1 = {}
    local v2 = tostring(MapperKind.OBJECT_TYPE)

    v1[v2] = function(a1) -- Line: 48; upvalues: u1 (val), Boolean (upval)
        local types = u1.types
        local v1 = tostring(a1.name)
        types[v1] = {
            type = "object",
            fields = {},
            extensions = Boolean.toJSBoolean(a1.extensions) and a1.extensions or {},
        }

        return a1
    end

    v2 = tostring(MapperKind.INTERFACE_TYPE)

    v1[v2] = function(a1) -- Line: 59; upvalues: u1 (val), Boolean (upval)
        local types = u1.types
        local v1 = tostring(a1.name)
        types[v1] = {
            type = "interface",
            fields = {},
            extensions = if not Boolean.toJSBoolean(a1.extensions) then {} else a1.extensions,
        }

        return a1
    end

    v2 = tostring(MapperKind.FIELD)

    v1[v2] = function(a1, a2, a3) -- Line: 73; upvalues: u1 (val), Boolean (upval)
        local v1
        local fields = u1.types[a3].fields
        fields[a2] = {
            arguments = {},
            extensions = if not Boolean.toJSBoolean(a1.extensions) then {} else a1.extensions,
        }
        local args = a1.args

        if args == nil then
            v1 = a1
        else
            local arguments, v2, v3, v4, v5
            local v6 = nil
            local v7 = nil
            v4, v2, v1 = a3, a2, a1

            for i, j in args, v6, v7 do
                v5 = table.unpack(j)
                arguments = u1.types[v4].fields[v2].arguments
                v3 = tostring(v5)
                arguments[v3] = Boolean.toJSBoolean(args[tostring(v5)].extensions)
                    and args[tostring(v5)].extensions
                    or {}
            end
        end

        return v1
    end

    v2 = tostring(MapperKind.ENUM_TYPE)

    v1[v2] = function(a1) -- Line: 110; upvalues: u1 (val), Boolean (upval)
        local types = u1.types
        local v1 = tostring(a1.name)
        types[v1] = {
            type = "enum",
            values = {},
            extensions = Boolean.toJSBoolean(a1.extensions) and a1.extensions or {},
        }

        return a1
    end

    v2 = tostring(MapperKind.ENUM_VALUE)

    v1[v2] = function(a1, a2, a3, a4) -- Line: 121; upvalues: u1 (val), Boolean (upval)
        local values = u1.types[a2].values
        values[a4] = Boolean.toJSBoolean(a1.extensions) and a1.extensions or {}

        return a1
    end

    v2 = tostring(MapperKind.SCALAR_TYPE)

    v1[v2] = function(a1) -- Line: 135; upvalues: u1 (val), Boolean (upval)
        local types = u1.types
        local v1 = tostring(a1.name)
        types[v1] = {
            type = "scalar",
            extensions = Boolean.toJSBoolean(a1.extensions) and a1.extensions or {},
        }

        return a1
    end

    v2 = tostring(MapperKind.UNION_TYPE)

    v1[v2] = function(a1) -- Line: 145; upvalues: u1 (val), Boolean (upval)
        local types = u1.types
        local v1 = tostring(a1.name)
        types[v1] = {
            type = "union",
            extensions = Boolean.toJSBoolean(a1.extensions) and a1.extensions or {},
        }

        return a1
    end

    v2 = tostring(MapperKind.INPUT_OBJECT_TYPE)

    v1[v2] = function(a1) -- Line: 155; upvalues: u1 (val), Boolean (upval)
        local types = u1.types
        local v1 = tostring(a1.name)
        types[v1] = {
            type = "input",
            fields = {},
            extensions = Boolean.toJSBoolean(a1.extensions) and a1.extensions or {},
        }

        return a1
    end

    v2 = tostring(MapperKind.INPUT_OBJECT_FIELD)

    v1[v2] = function(a1, a2, a3) -- Line: 166; upvalues: u1 (val), Boolean (upval)
        local fields = u1.types[a3].fields
        fields[a2] = {
            extensions = Boolean.toJSBoolean(a1.extensions) and a1.extensions or {},
        }

        return a1
    end

    mapSchema(a1, v1)

    return u1
end

return v1