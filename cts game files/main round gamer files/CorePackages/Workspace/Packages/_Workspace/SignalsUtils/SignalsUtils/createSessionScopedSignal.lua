-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SignalsUtils.SignalsUtils.createSessionScopedSignal
-- Decompile time: 1.57 ms

local Parent = script:FindFirstAncestor("SignalsUtils").Parent
local Signals = require(Parent.Signals)
local getCurrentUserId = (require(Parent.LocalUserIdStore)).LocalUserIdStore.getCurrentUserId

return function(a1, a2) -- Line: 19; upvalues: Signals (val), getCurrentUserId (val)
    local u5 = Signals.createComputed(function(a1_2)
        -- Line: 23
        -- upvalues: getCurrentUserId (upval), Signals (upval), a1 (val), a2 (val)
        getCurrentUserId(a1_2)

        local v1, v2 = Signals.createSignal(a1, a2)

        return {getter = v1, setter = v2}
    end)
    return function(a1) -- Line: 30; upvalues: u5 (val)
        return u5(a1).getter(a1)
    end,
        function(a1) -- Line: 33; upvalues: u5 (val)
            u5().setter(a1)
        end
end