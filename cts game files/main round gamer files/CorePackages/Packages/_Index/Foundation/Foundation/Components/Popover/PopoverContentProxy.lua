-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Popover.PopoverContentProxy
-- Decompile time: 1.44 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Content = require(script.Parent.Content)
local ContentPlugin = require(script.Parent.ContentPlugin)
local isPluginSecurity = require(Foundation.Utility.isPluginSecurity)
local usePlugin = require(Foundation.Providers.Plugin.usePlugin)

return React.forwardRef(function(a1, a2)
    -- Line: 13
    -- upvalues: usePlugin (val), isPluginSecurity (val), React (val), ContentPlugin (val), Content (val)
    local v1
    _, v1 = usePlugin()
    local v2 = a1

    if a2 then
        v2 = table.clone(a1)
        v2.ref = a2
    end

    if isPluginSecurity() and v1 then
        return React.createElement(ContentPlugin, v2)
    end

    return React.createElement(Content, v2)
end)