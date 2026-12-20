-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppShortcutBar.AppShortcutBar.Components.AppShortcutBarStatusListener.AppShortcutBarStatusListener
-- Decompile time: 1.50 ms

local AppShortcutBar = script:FindFirstAncestor("AppShortcutBar")
local Parent = AppShortcutBar.Parent
local React = require(Parent.React)
local Hooks = require(AppShortcutBar.Hooks)
local useAppPolicy = (require(Parent.UniversalAppPolicy)).useAppPolicy

return function(a1) -- Line: 12; upvalues: Hooks (val), useAppPolicy (val), React (val); types: a1: table
    local u3 = Hooks.useAppShortcutBarHeight()
    local v1 = useAppPolicy(function(a1) -- Line: 15
        return a1.getStickyShortcutBarEnabled()
    end)
    local v2 = Hooks.useShortcutBarVisible()
    local u10 = v1 and v2
    local useEffect = React.useEffect
    local v3 = {u10, u3, a1.onHeightChanged}

    useEffect(
        function() -- Line: 22; upvalues: a1 (val), u10 (val), u3 (val)
            if a1.onHeightChanged then
                a1.onHeightChanged(if not u10 then 0 else u3)
            end
        end,
        v3
    )

    return nil
end