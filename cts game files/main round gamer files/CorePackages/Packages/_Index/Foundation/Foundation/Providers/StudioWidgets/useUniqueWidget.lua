-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.StudioWidgets.useUniqueWidget
-- Decompile time: 3.18 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local StudioUri = require(Foundation.Utility.Plugin.StudioUri)
local usePlugin = require(Foundation.Providers.Plugin.usePlugin)
local useWidgetRef = require(script.Parent.useWidgetRef)
local useWidgetsContext = require(script.Parent.useWidgetsContext)

return function(a1)
    -- Line: 16
    -- upvalues: usePlugin (val), useWidgetsContext (val), React (val), StudioUri (val), useWidgetRef (val)
    -- types: a1: table?
    local u2 = usePlugin()

    if u2 == nil then
        error("useUniqueWidget must be used within a Plugin context")
    end

    local v1 = useWidgetsContext()
    local v2 = {u2}
    local u14 = React.useMemo(
        function() -- Line: 23; upvalues: StudioUri (upval), u2 (val)
            return StudioUri.wrap(u2:GetUri())
        end,
        v2
    )
    local u18 = React.useRef(nil)

    if u18.current == nil then
        if not a1 or not a1.id then
            u18.current = v1.nextId()
        else
            u18.current = a1.id
        end
    end

    local useMemo_2 = React.useMemo
    local v3 = {u14, u18.current}
    v2 = useMemo_2(
        function() -- Line: 36; upvalues: StudioUri (upval), u14 (val), u18 (val)
            return StudioUri.join(
                u14,
                {Category = "Actions", ItemId = u18.current}
            )
        end,
        v3
    )

    return {ref = useWidgetRef(v2, a1 and a1.forwardRef), uri = v2}
end