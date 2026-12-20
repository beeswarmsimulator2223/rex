-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.StudioWidgets.WidgetsProvider
-- Decompile time: 3.51 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Flags = require(Foundation.Utility.Flags)

require(Foundation.Utility.Plugin.StudioUri)

local usePlugin = require(Foundation.Providers.Plugin.usePlugin)
local WidgetManager = require(script.Parent.WidgetManager)
local WidgetsContext = require(script.Parent.WidgetsContext)

require(script.Parent.Types)

return function(a1)
    -- Line: 22
    -- upvalues: usePlugin (val), React (val), WidgetManager (val), Flags (val), WidgetsContext (val)
    -- types: a1: table
    local u39
    local u2 = usePlugin()

    if u2 == nil then
        error("WidgetsProvider must be used within a Plugin context")
    end

    local v1 = {u2}
    local u12 = React.useMemo(
        function() -- Line: 28; upvalues: WidgetManager (upval), u2 (val)
            return WidgetManager.new(u2:GetPluginComponent("Widgets"))
        end,
        v1
    )
    local v2 = {u12}

    React.useEffect(
        function() -- Line: 32; upvalues: u12 (val)
            return function() -- Line: 33; upvalues: u12 (upval)
                u12:destroy()
            end
        end,
        v2
    )

    v2 = {u12}
    local u24 = React.useCallback(
        function(a1, a2) -- Line: 38; upvalues: u12 (val); types: a2: userdata
            u12:register(a1, a2)
        end,
        v2
    )
    local v3 = {u12}
    local u30 = React.useCallback(
        function(a1, a2) -- Line: 42; upvalues: u12 (val); types: a2: userdata?
            u12:deregister(a1, a2)
        end,
        v3
    )

    if not Flags.FoundationPopoverPluginAnchorRefresh then
        u39 = nil
    else
        local v4 = {u12}
        u39 = React.useCallback(
            function(a1) -- Line: 47; upvalues: u12 (val)
                return u12:refreshAsync(a1)
            end,
            v4
        )
    end

    local v5 = {u12}
    local u46 = React.useCallback(
        function() -- Line: 52; upvalues: u12 (val)
            return u12:nextId()
        end,
        v5
    )

    return React.createElement(
        WidgetsContext.Provider,
        {
            value = React.useMemo(
                function() -- Line: 56; upvalues: u24 (val), u30 (val), Flags (upval), u39 (val), u46 (val)
                    return {
                        register = u24,
                        deregister = u30,
                        refreshAsync = if not Flags.FoundationPopoverPluginAnchorRefresh then nil else u39,
                        nextId = u46,
                    }
                end,
                {u24, u30, u39, u46}
            ),
        },
        a1.children
    )
end