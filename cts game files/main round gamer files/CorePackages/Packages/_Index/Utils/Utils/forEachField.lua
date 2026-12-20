-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.forEachField
-- Decompile time: 1.38 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local getNamedType = GraphQL.getNamedType
local isObjectType = GraphQL.isObjectType

require(script.Parent.Interfaces)

local String = LuauPolyfill.String

function v1.forEachField(a1, a2) -- Line: 25; upvalues: String (val), getNamedType (val), isObjectType (val)
    local v1, v2, v3, v4
    local v5 = a1:getTypeMap()
    local v6 = nil
    local v7 = nil

    for i, j in v5, v6, v7 do
        v3 = j[1]
        v4 = v5:get(v3)

        if not String.startsWith(getNamedType(v4).name, "__") and isObjectType(v4) then
            v1 = v4:getFields()

            for k, n in v1 do
                v2 = n[1]
                a2(v1:get(v2), v3, v2)
            end
        end
    end
end

return v1