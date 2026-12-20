-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.StudioPanels.PanelsProvider
-- Decompile time: 3.60 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Flags = require(Foundation.Utility.Flags)

require(Foundation.Utility.Plugin.StudioUri)

local usePlugin = require(Foundation.Providers.Plugin.usePlugin)
local useWidgetsContext = require(Foundation.Providers.StudioWidgets.useWidgetsContext)
local PanelsContext = require(script.Parent.PanelsContext)
local PopoverManager = require(script.Parent.Managers.PopoverManager)

require(script.Parent.Types)

return function(a1)
    -- Line: 28
    -- upvalues: usePlugin (val), Flags (val), useWidgetsContext (val), React (val), PopoverManager (val)
    -- upvalues: PanelsContext (val)
    -- types: a1: table
    local u2 = usePlugin()

    if u2 == nil then
        error("PanelsProvider must be used within a plugin context")
    end

    local u10 = if not Flags.FoundationPopoverPluginAnchorRefresh then nil else useWidgetsContext()
    local useMemo = React.useMemo
    local v1 = {u2, a1.uriScope}
    local u21 = useMemo(
        function() -- Line: 35; upvalues: PopoverManager (upval), u2 (val), a1 (val)
            return PopoverManager.new(u2, a1.uriScope)
        end,
        v1
    )
    local v2 = {u21}

    React.useEffect(
        function() -- Line: 39; upvalues: u21 (val)
            local u2 = task.spawn(function() -- Line: 40; upvalues: u21 (upval)
                u21:prewarmPoolAsync(2)
            end)
            return function() -- Line: 44; upvalues: u2 (val), u21 (upval)
                if u2 then
                    task.cancel(u2)
                end

                u21:destroy()
            end
        end,
        v2
    )

    v2 = {u21, u10}
    local u35 = React.useCallback(
        function(a1, a2, a3, a4, a5, a6, a7)
            -- Line: 54
            -- upvalues: Flags (upval), u10 (val), u21 (val)
            -- types: a3: function, a4: number?, a5: string?, a6: boolean?, a7: userdata?
            if Flags.FoundationPopoverPluginAnchorRefresh then
                u10.refreshAsync(a1)
            end

            local u42 = u21:openAtAsync(
                {
                    targetWidgetUri = a1,
                    targetAnchorPoint = a2.targetAnchorPoint,
                    subjectAnchorPoint = a2.subjectAnchorPoint,
                    offset = a2.offset,
                },
                a3,
                a4,
                a5,
                a6,
                if not Flags.FoundationPopoverPluginPoolReclaim then nil else a7
            )

            return u42,
                function() -- Line: 80; upvalues: u42 (val)
                    u42.close()
                end
        end,
        v2
    )

    return React.createElement(
        PanelsContext.Provider,
        {
            value = React.useMemo(
                function() -- Line: 87; upvalues: u35 (val)
                    return {registerPopoverAsync = u35}
                end,
                {u35}
            ),
        },
        a1.children
    )
end