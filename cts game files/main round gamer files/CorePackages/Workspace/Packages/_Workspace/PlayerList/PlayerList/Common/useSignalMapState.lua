-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.useSignalMapState
-- Decompile time: 1.79 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

require(Parent.CoreScriptsRoactCommon)

return function(a1) -- Line: 10; upvalues: React (val), Signals (val)
    local v1, u5 = React.useState(a1)
    local v2 = {a1}

    React.useLayoutEffect(
        function() -- Line: 13; upvalues: u5 (val), a1 (val), Signals (upval)
            u5(a1)
            return Signals.createEffect(function(a1_2) -- Line: 15; upvalues: a1 (upval), u5 (upval)
                a1.getCount(a1_2)
                u5(a1)
            end)
        end,
        v2
    )

    return v1
end