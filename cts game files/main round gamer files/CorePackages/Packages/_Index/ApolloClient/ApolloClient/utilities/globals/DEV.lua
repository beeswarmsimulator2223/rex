-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.globals.DEV
-- Decompile time: 1.19 ms

local result
local v1 = {}
local Parent = script.Parent.Parent.Parent.Parent
local Boolean = require(Parent.LuauPolyfill).Boolean
local default = require(script.Parent.Parent.common.global).default

local function getDEV() -- Line: 23; upvalues: Boolean (val), default (val)
    local result
    _, result = xpcall(
        function() -- Line: 25; upvalues: Boolean (upval)
            return Boolean.toJSBoolean(_G.__DEV__)
        end,
        function() -- Line: 27; upvalues: default (upval)
            default.__DEV__ = true
            return default.__DEV__
        end
    )

    return result
end

_, result = xpcall(
    function() -- Line: 25; upvalues: Boolean (val)
        return Boolean.toJSBoolean(_G.__DEV__)
    end,
    function() -- Line: 27; upvalues: default (val)
        default.__DEV__ = true
        return default.__DEV__
    end
)
v1.default = result

return v1