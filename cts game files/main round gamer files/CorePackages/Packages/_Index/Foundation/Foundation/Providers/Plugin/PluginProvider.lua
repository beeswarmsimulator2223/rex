-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Plugin.PluginProvider
-- Decompile time: 0.93 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)
local PluginContext = require(script.Parent.PluginContext)

return function(a1) -- Line: 13; upvalues: React (val), PluginContext (val); types: a1: table
    local createElement = React.createElement
    local Provider = PluginContext.Provider
    local v1 = {}
    local plugin = a1.plugin or React.None
    v1.value = plugin

    return createElement(Provider, v1, a1.children)
end