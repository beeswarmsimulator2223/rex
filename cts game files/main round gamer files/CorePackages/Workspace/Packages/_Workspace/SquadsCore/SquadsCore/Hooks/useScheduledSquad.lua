-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Hooks.useScheduledSquad
-- Decompile time: 5.98 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local GetScheduledSquadsStore = require(SquadsCore.Stores.GetScheduledSquadsStore)

require(SquadsCore.Types)

return function(a1)
    -- Line: 12
    -- upvalues: GetScheduledSquadsStore (val), React (val), Signals (val)
    -- types: a1: number
    local u3 = GetScheduledSquadsStore(false)
    local v1 = {u3, a1}
    local u10 = React.useMemo(
        function() -- Line: 15; upvalues: Signals (upval), u3 (val), a1 (val)
            return Signals.createComputed(function(a1_2) -- Line: 16; upvalues: u3 (upval), a1 (upval)
                return (u3.getScheduledSquadsStatus(a1_2))[a1]
            end)
        end,
        v1
    )
    local v2, u15 = React.useState(function() -- Line: 21; upvalues: u10 (val)
        return u10(false)
    end)
    local v3 = {u10}

    React.useLayoutEffect(
        function() -- Line: 25; upvalues: u15 (val), u10 (val), Signals (upval)
            u15(u10(false))
            return Signals.createEffect(function(a1) -- Line: 27; upvalues: u15 (upval), u10 (upval)
                u15(u10(a1))
            end)
        end,
        v3
    )

    return v2
end