-- Script path: game:GetService("CorePackages").Packages._Index.SignalsReact.SignalsReact.useSignalBinding
-- Decompile time: 1.00 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)
local createEffect = (require(Parent.Signals)).createEffect

return function(a1) -- Line: 9; upvalues: React (val), createEffect (val)
    local v1, u7 = React.useBinding(a1(false))
    local v2 = {a1}

    React.useLayoutEffect(
        function() -- Line: 12; upvalues: u7 (val), a1 (val), createEffect (upval)
            u7(a1(false))
            return createEffect(function(a1_2) -- Line: 14; upvalues: u7 (upval), a1 (upval)
                u7(a1(a1_2))
            end)
        end,
        v2
    )

    return v1
end