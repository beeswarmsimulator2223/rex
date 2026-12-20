-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.whenFirstTrue
-- Decompile time: 0.96 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local Signals = require(Parent.Signals)

return function(a1, a2) -- Line: 6; upvalues: Signals (val); types: a1: function, a2: function
    local u2 = false
    return (Signals.createEffect(function(a1_2) -- Line: 8; upvalues: u2 (ref), a1 (val), a2 (val)
        if not u2 and a1(a1_2) then
            u2 = true
            a2()
        end
    end))
end