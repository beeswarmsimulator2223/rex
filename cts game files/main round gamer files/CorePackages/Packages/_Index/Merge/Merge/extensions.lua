-- Script path: game:GetService("CorePackages").Packages._Index.Merge.Merge.extensions
-- Decompile time: 5.35 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local v1 = {}

require(Parent.GraphQL)

local mergeDeep = require(Parent.Utils).mergeDeep
v1.extractExtensionsFromSchema = require(Parent.Utils).extractExtensionsFromSchema

function v1.mergeExtensions(a1) -- Line: 44; upvalues: mergeDeep (val)
    return mergeDeep(a1)
end

local function applyExtensionObject(a1, a2) -- Line: 48; upvalues: mergeDeep (val), Boolean (val)
    if not a1 then
        return
    end

    a1.extensions = mergeDeep({
        Boolean.toJSBoolean(a1.extensions) and a1.extensions or {},
        Boolean.toJSBoolean(a2) and a2 or {},
    })
end

function v1.applyExtensions(a1, a2)
    -- Line: 69
    -- upvalues: applyExtensionObject (val), Object (val), Boolean (val), Array (val)
    local v1, v2, v3, v4, v5, v6, v7
    applyExtensionObject(a1, a2.schemaExtensions)

    local entries = Object.entries

    for i, j in entries(
        Boolean.toJSBoolean(a2.types) and a2.types or {}
    ) do
        v5 = j[1]
        v6 = j[2]
        v7 = a1:getType(v5)

        if Boolean.toJSBoolean(v7) then
            applyExtensionObject(v7, v6.extensions)

            if v6.type == "object" then
                for k, n in Object.entries(v6.fields) do
                    v1 = n[1]
                    v2 = n[2]
                    v3 = v7:getFields():get(v1)

                    if Boolean.toJSBoolean(v3) then
                        applyExtensionObject(v3, v2.extensions)

                        for m, i5 in Object.entries(v2.arguments) do
                            u181, v4 = table.unpack(i5, 1, 2)
                            applyExtensionObject(
                                Array.find(
                                    v3.args,
                                    function(a1) -- Line: 107; upvalues: u181 (val)
                                        return a1.name == u181
                                    end
                                ),
                                v4
                            )
                        end
                    end
                end
            elseif v6.type == "interface" then
                for i10, i11 in Object.entries(v6.fields) do
                    v1 = i11[1]
                    v2 = i11[2]
                    v3 = v7:getFields():get(v1)

                    if Boolean.toJSBoolean(v3) then
                        applyExtensionObject(v3, v2.extensions)

                        for i12, i13 in Object.entries(v2.arguments) do
                            u181, v4 = table.unpack(i13, 1, 2)
                            applyExtensionObject(
                                Array.find(
                                    v3.args,
                                    function(a1) -- Line: 107; upvalues: u181 (val)
                                        return a1.name == u181
                                    end
                                ),
                                v4
                            )
                        end
                    end
                end
            elseif v6.type == "input" then
                for i8, i9 in Object.entries(v6.fields) do
                    v1, v2 = table.unpack(i9, 1, 2)
                    applyExtensionObject(v7:getFields():get(v1), v2.extensions)
                end
            elseif v6.type == "enum" then
                for i6, i7 in Object.entries(v6.values) do
                    v1, v2 = table.unpack(i7, 1, 2)
                    applyExtensionObject(v7:getValue(v1), v2)
                end
            end
        end
    end

    return a1
end

return v1