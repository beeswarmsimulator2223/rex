-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppAttention.AppAttention.observeAway
-- Decompile time: 0.93 ms

local Parent = (script:FindFirstAncestor("AppAttention")).Parent
local Signals = require(Parent.Signals)

return function(a1, a2) -- Line: 18; upvalues: Signals (val); types: a2: table
    local u4 = a1(false)
    return (Signals.createEffect(function(a1_2) -- Line: 20; upvalues: a1 (val), u4 (ref), a2 (val)
        local v1 = a1(a1_2)

        if v1 == u4 then
            return
        end

        u4 = v1

        if v1 then
            a2.onLeave()
            return
        end

        a2.onReturn()
    end))
end