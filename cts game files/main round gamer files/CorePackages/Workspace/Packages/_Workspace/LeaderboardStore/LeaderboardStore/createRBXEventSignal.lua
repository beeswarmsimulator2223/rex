-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LeaderboardStore.LeaderboardStore.createRBXEventSignal
-- Decompile time: 1.34 ms

local Parent = script.Parent.Parent
local Signals = require(Parent.Signals)

local function defaultFilter(...) -- Line: 5
    return select(1, ...)
end

return function(a1, a2, a3)
    -- Line: 9
    -- upvalues: Signals (val), defaultFilter (val)
    -- types: a1: userdata, a3: function?
    local v1, u7 = Signals.createSignal(a2)
    local u9 = if a3 == nil then defaultFilter else a3

    return v1,
        (a1:Connect(function(...) -- Line: 18; upvalues: u7 (val), u9 (val)
            u7(u9(...))
        end))
end