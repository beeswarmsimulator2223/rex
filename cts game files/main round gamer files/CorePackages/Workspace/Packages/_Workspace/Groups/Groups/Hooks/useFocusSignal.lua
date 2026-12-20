-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Hooks.useFocusSignal
-- Decompile time: 1.32 ms

local Parent = script:FindFirstAncestor("Groups").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

return function(a1) -- Line: 8; upvalues: React (val), Signals (val); types: a1: boolean?
    local u4 = React.useState(function() -- Line: 10; upvalues: Signals (upval), a1 (val)
        local v1, v2 = Signals.createSignal(a1 ~= false)
        return {get = v1, set = v2}
    end)
    local v1 = {a1, u4}

    React.useEffect(
        function() -- Line: 14; upvalues: u4 (val), a1 (val)
            u4.set(a1 ~= false)
        end,
        v1
    )

    return u4.get
end