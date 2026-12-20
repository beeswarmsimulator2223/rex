-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils["get-implementing-types"]
-- Decompile time: 1.49 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local v1 = {}
local isObjectType = (require(Parent.GraphQL)).isObjectType

function v1.getImplementingTypes(a1, a2)
    -- Line: 17
    -- upvalues: Boolean (val), isObjectType (val), Array (val)
    -- types: a1: string
    local v1
    local v2 = a2:getTypeMap()
    local v3 = {}

    for i, j in v2 do
        v1 = v2:get((table.unpack(j)))

        if Boolean.toJSBoolean(isObjectType(v1))
            and Boolean.toJSBoolean(
                Array.find(
                    v1:getInterfaces(),
                    function(a1_2) -- Line: 36; upvalues: a1 (val)
                        local v1

                        if a1_2.name == a1 then
                            v1 = true
                        else
                            v1 = false
                        end

                        return v1
                    end
                )
            ) then
            table.insert(v3, v1.name)
        end
    end

    return v3
end

return v1