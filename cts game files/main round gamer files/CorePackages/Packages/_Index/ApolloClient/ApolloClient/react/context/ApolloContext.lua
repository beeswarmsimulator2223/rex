-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.react.context.ApolloContext
-- Decompile time: 1.01 ms

local Parent = script.Parent.Parent.Parent.Parent
local WeakMap = require(Parent.LuauPolyfill).WeakMap
local React = require(Parent.React)

require(script.Parent.Parent.Parent.core)

local u20 = WeakMap.new()

return {
    getApolloContext = function() -- Line: 33; upvalues: u20 (ref), React (val)
        local v1 = u20:get(React.createContext)

        if v1 == nil then
            v1 = React.createContext({})
            v1.displayName = "ApolloContext"

            u20:set(React.createContext, v1)
        end

        return v1
    end,
    resetApolloContext = function() -- Line: 45; upvalues: u20 (ref), WeakMap (val)
        u20 = WeakMap.new()
    end,
}