-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Hooks.useLegacyVisibilityMirror
-- Decompile time: 1.26 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

return function(a1) -- Line: 7; upvalues: React (val), Signals (val); types: a1: boolean
    local v1, u6 = React.useMemo(
        function() -- Line: 9; upvalues: Signals (upval), a1 (val)
            return Signals.createSignal(a1)
        end,
        {}
    )
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 13; upvalues: u6 (val), a1 (val)
            u6(a1)
        end,
        v2
    )

    return v1
end