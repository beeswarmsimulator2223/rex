-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.implementsAbstractType
-- Decompile time: 1.40 ms

local Parent = script.Parent.Parent
local Boolean = (require(Parent.LuauPolyfill)).Boolean
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local doTypesOverlap = GraphQL.doTypesOverlap
local isCompositeType = GraphQL.isCompositeType

require(script.Parent.types)

function v1.implementsAbstractType(a1, a2, a3)
    -- Line: 20
    -- upvalues: Boolean (val), isCompositeType (val), doTypesOverlap (val)
    if a3 ~= nil and a2 ~= nil then
        if a2 == a3 then
            return true
        end

        local toJSBoolean = Boolean.toJSBoolean
        local v1 = isCompositeType(a2)

        if toJSBoolean(if not Boolean.toJSBoolean(v1) then v1 else isCompositeType(a3)) then
            return doTypesOverlap(a1, a2, a3)
        end

        return false
    end

    return false
end

return v1