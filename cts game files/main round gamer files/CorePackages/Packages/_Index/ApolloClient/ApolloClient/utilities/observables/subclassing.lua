-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.observables.subclassing
-- Decompile time: 0.89 ms

local v1 = {}
local Parent = script.Parent.Parent.Parent.Parent

require(Parent.LuauPolyfill)

local Observable = require(script.Parent.Observable).Observable

function v1.fixObservableSubclass(a1) -- Line: 30; upvalues: Observable (val)
    local function set(a1_2) -- Line: 32; upvalues: a1 (val), Observable (upval)
        a1[a1_2] = Observable
    end

    a1["@@species"] = Observable

    return a1
end

return v1