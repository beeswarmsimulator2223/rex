-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.getResolversFromSchema
-- Decompile time: 9.06 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local GraphQLScalarType = GraphQL.GraphQLScalarType
local isScalarType = GraphQL.isScalarType
local isEnumType = GraphQL.isEnumType
local isInterfaceType = GraphQL.isInterfaceType
local isUnionType = GraphQL.isUnionType
local isObjectType = GraphQL.isObjectType
local isSpecifiedScalarType = GraphQL.isSpecifiedScalarType

require(script.Parent.Interfaces)

local String = LuauPolyfill.String

function v1.getResolversFromSchema(a1, a2)
    -- Line: 37
    -- upvalues: String (val), Boolean (val), isScalarType (val), isSpecifiedScalarType (val), GraphQLScalarType (val)
    -- upvalues: isEnumType (val), isInterfaceType (val), isUnionType (val), isObjectType (val)
    -- types: a2: boolean?
    local name_3, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
    local v13 = {}
    local v14 = a1:getTypeMap()
    local v15 = nil
    local v16 = nil

    for i, j in v14, v15, v16 do
        v12 = j[1]

        if not String.startsWith(v12, "__") then
            v1 = v14:get(v12)

            if not Boolean.toJSBoolean(isScalarType(v1)) then
                if Boolean.toJSBoolean(isEnumType(v1)) then
                    v13[(tostring(v12))] = {}

                    for m, i5 in (v1:getValues()) do
                        v6 = v13[tostring(v12)]
                        v7 = tostring(i5.name)
                        v6[v7] = i5.value
                    end
                elseif not Boolean.toJSBoolean(isInterfaceType(v1)) then
                    if not Boolean.toJSBoolean(isUnionType(v1)) then
                        if Boolean.toJSBoolean(isObjectType(v1)) then
                            v13[(tostring(v12))] = {}

                            if v1.isTypeOf ~= nil then
                                v13[v12].__isTypeOf = v1.isTypeOf
                            end

                            v2 = v1:getFields()
                            v3 = nil
                            v4 = nil

                            for k, n in v2, v3, v4 do
                                v6 = n[1]
                                v7 = v2:get(v6)

                                if v7.subscribe ~= nil then
                                    v8 = v13[tostring(v12)]
                                    v9 = tostring(v6)
                                    v10 = Boolean.toJSBoolean(v13[tostring(v12)][tostring(v6)])
                                        and v13[tostring(v12)][tostring(v6)]
                                        or {}
                                    v8[v9] = v10
                                    v8 = v13[tostring(v12)][tostring(v6)]
                                    v8.subscribe = v7.subscribe
                                end

                                if v7.resolve ~= nil
                                    and (if typeof(v7.resolve) ~= "table" then
                                        nil
                                    else
                                        v7.resolve.name)
                                        ~= "defaultFieldResolver" then
                                    name_3 = if typeof(v7.resolve) ~= "table" then
                                        nil
                                    else
                                        v7.resolve.name

                                    if name_3 ~= "defaultMergedResolver" then
                                        if name_3 ~= "defaultFieldResolver" then
                                            v9 = v13[tostring(v12)]
                                            v10 = tostring(v6)
                                            v11 = Boolean.toJSBoolean(v13[tostring(v12)][tostring(v6)])
                                                and v13[tostring(v12)][tostring(v6)]
                                                or {}
                                            v9[v10] = v11
                                            v9 = v13[tostring(v12)][tostring(v6)]
                                            v9.resolve = v7.resolve
                                        end
                                    elseif Boolean.toJSBoolean(a2) then
                                        v9 = v13[tostring(v12)]
                                        v10 = tostring(v6)
                                        v11 = Boolean.toJSBoolean(v13[tostring(v12)][tostring(v6)])
                                            and v13[tostring(v12)][tostring(v6)]
                                            or {}
                                        v9[v10] = v11
                                        v9 = v13[tostring(v12)][tostring(v6)]
                                        v9.resolve = v7.resolve
                                    end
                                end
                            end
                        end
                    elseif v1.resolveType ~= nil then
                        v13[v12] = {__resolveType = v1.resolveType}
                    end
                elseif v1.resolveType ~= nil then
                    v13[v12] = {__resolveType = v1.resolveType}
                end
            elseif not Boolean.toJSBoolean(isSpecifiedScalarType(v1)) then
                local u42 = v1:toConfig()
                u42.astNode = nil
                local serialize = u42.serialize
                local parseValue = u42.parseValue
                local parseLiteral = u42.parseLiteral

                if serialize then
                    function u42.serialize(...) -- Line: 73; upvalues: serialize (val), u42 (val)
                        return serialize(u42, ...)
                    end
                end

                if parseValue then
                    function u42.parseValue(...) -- Line: 79; upvalues: parseValue (val), u42 (val)
                        return parseValue(u42, ...)
                    end
                end

                if parseLiteral then
                    function u42.parseLiteral(...) -- Line: 85; upvalues: parseLiteral (val), u42 (val)
                        return parseLiteral(u42, ...)
                    end
                end

                v5 = tostring(v12)
                v13[v5] = (GraphQLScalarType.new(u42))
            end
        end
    end

    return v13
end

return v1