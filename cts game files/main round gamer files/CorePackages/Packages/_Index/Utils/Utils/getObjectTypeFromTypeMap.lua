-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.getObjectTypeFromTypeMap
-- Decompile time: 0.90 ms

local Parent = script.Parent.Parent
local Boolean = (require(Parent.LuauPolyfill)).Boolean
local v1 = {}
local isObjectType = (require(Parent.GraphQL)).isObjectType

require(script.Parent.types)

function v1.getObjectTypeFromTypeMap(a1, a2) -- Line: 26; upvalues: Boolean (val), isObjectType (val)
    if a2 then
        local v1 = a1:get(a2.name)

        if Boolean.toJSBoolean(isObjectType(v1)) then
            return v1
        end
    end

    return nil
end

return v1