-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.forEachDefaultValue
-- Decompile time: 2.67 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local getNamedType = GraphQL.getNamedType
local isObjectType = GraphQL.isObjectType
local isInputObjectType = GraphQL.isInputObjectType

require(script.Parent.Interfaces)

local String = LuauPolyfill.String

function v1.forEachDefaultValue(a1, a2)
    -- Line: 26
    -- upvalues: String (val), getNamedType (val), Boolean (val), isObjectType (val), isInputObjectType (val)
    local v1, v2, v3, v4, v5
    local v6 = a1:getTypeMap()
    local v7 = nil
    local v8 = nil
    local v9 = a2

    for i, j in v6, v7, v8 do
        v5 = v6:get(j[1])

        if not String.startsWith(getNamedType(v5).name, "__") then
            if Boolean.toJSBoolean(isObjectType(v5)) then
                v1 = v5:getFields()
                v2 = nil
                v3 = nil

                for m, i5 in v1, v2, v3 do
                    for i6, i7 in v1:get(i5[1]).args do
                        i7.defaultValue = v9(i7.type, i7.defaultValue)
                    end
                end
            elseif Boolean.toJSBoolean(isInputObjectType(v5)) then
                v1 = v5:getFields()

                for k, n in v1 do
                    v4 = v1:get(n[1])
                    v4.defaultValue = v9(v4.type, v4.defaultValue)
                end
            end
        end
    end
end

return v1