-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.link.utils.validateOperation
-- Decompile time: 1.47 ms

local v1 = {}
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local InvariantError = require(Parent_2.jsutils.invariant).InvariantError

require(script.Parent.Parent.core.types)

function v1.validateOperation(a1) -- Line: 19; upvalues: Object (val), Array (val), InvariantError (val)
    for i, v in ipairs(Object.keys(a1)) do
        if (Array.indexOf(
            {"query", "operationName", "variables", "extensions", "context"},
            v
        )) < 0 then
            error(InvariantError.new(("illegal argument: %s"):format(v)))
        end
    end

    return a1
end

return v1