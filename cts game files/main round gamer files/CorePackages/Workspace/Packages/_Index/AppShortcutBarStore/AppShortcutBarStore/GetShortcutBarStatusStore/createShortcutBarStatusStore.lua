-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppShortcutBarStore.AppShortcutBarStore.GetShortcutBarStatusStore.createShortcutBarStatusStore
-- Decompile time: 0.56 ms

local Parent = script:FindFirstAncestor("AppShortcutBarStore").Parent
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

return function() -- Line: 15; upvalues: Signals (val), SignalsReact (val)
    local u3, v1 = Signals.createSignal(false)
    local v2, v3 = Signals.createSignal(0)

    return {
        getShortcutBarVisible = u3,
        setShortcutBarVisible = v1,
        useShortcutBarVisible = function() -- Line: 19; upvalues: SignalsReact (upval), u3 (val)
            return SignalsReact.useSignalState(u3)
        end,
        getShortcutBarReservedHeight = v2,
        setShortcutBarReservedHeight = v3,
    }
end