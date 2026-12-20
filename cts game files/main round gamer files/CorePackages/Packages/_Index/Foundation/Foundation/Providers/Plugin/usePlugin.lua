-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Plugin.usePlugin
-- Decompile time: 1.29 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)
local useContext = React.useContext
local PluginContext = require(script.Parent.PluginContext)
local isPluginElevated = require(script.Parent.isPluginElevated)

return function() -- Line: 10; upvalues: useContext (val), PluginContext (val), React (val), isPluginElevated (val)
    local v1 = useContext(PluginContext)

    if v1 and v1 ~= React.None then
        return v1, isPluginElevated(v1)
    end

    return nil, false
end