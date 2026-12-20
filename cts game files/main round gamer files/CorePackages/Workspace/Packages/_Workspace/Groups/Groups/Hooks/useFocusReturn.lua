-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Hooks.useFocusReturn
-- Decompile time: 1.22 ms

local Parent = script:FindFirstAncestor("Groups").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

return function(a1) -- Line: 12; upvalues: React (val), Signals (val); types: a1: boolean?
    local u4 = React.useRef(a1)
    local u8 = React.useState(function() -- Line: 16; upvalues: Signals (upval)
        local v1, v2 = Signals.createSignal(0)
        return {get = v1, set = v2}
    end)
    local v1 = {a1, u8}

    React.useEffect(
        function() -- Line: 20; upvalues: a1 (val), u4 (val), u8 (val)
            if a1 == true and u4.current == false then
                u8.set(u8.get(false) + 1)
            end

            u4.current = a1
        end,
        v1
    )

    return u8.get
end