-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.useCurrentSignalState
-- Decompile time: 1.82 ms

local Parent = script:FindFirstAncestor("SduiCoreSystem").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

return function(a1) -- Line: 25; upvalues: React (val), Signals (val)
    local v1, u5 = React.useState(function() -- Line: 26; upvalues: a1 (val)
        return a1(false)
    end)
    local u9 = React.useRef(a1)
    local v2 = {a1}

    React.useLayoutEffect(
        function() -- Line: 31; upvalues: u9 (val), a1 (val), u5 (val), Signals (upval)
            u9.current = a1
            u5(a1(false))

            return Signals.createEffect(function(a1_2) -- Line: 34; upvalues: u5 (upval), a1 (upval)
                u5(a1(a1_2))
            end)
        end,
        v2
    )

    if u9.current ~= a1 then
        return a1(false)
    end

    return v1
end