-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.link.utils.transformOperation
-- Decompile time: 1.88 ms

local v1 = {}
local Parent = script.Parent.Parent.Parent.Parent
local Boolean = (require(Parent.LuauPolyfill)).Boolean

require(script.Parent.Parent.core.types)

local getOperationName = (require(script.Parent.Parent.Parent.utilities)).getOperationName

function v1.transformOperation(a1) -- Line: 20; upvalues: Boolean (val), getOperationName (val)
    local v1 = {variables = Boolean.toJSBoolean(a1.variables) and a1.variables or {}}
    v1.extensions = Boolean.toJSBoolean(a1.extensions) and a1.extensions or {}
    v1.operationName = a1.operationName
    v1.query = a1.query

    if not Boolean.toJSBoolean(v1.operationName) then
        if typeof(v1.query) ~= "string" then
            v1.operationName = Boolean.toJSBoolean(getOperationName(v1.query))
                and getOperationName(v1.query)
                or nil
            return v1
        end

        v1.operationName = ""
    end

    return v1
end

return v1