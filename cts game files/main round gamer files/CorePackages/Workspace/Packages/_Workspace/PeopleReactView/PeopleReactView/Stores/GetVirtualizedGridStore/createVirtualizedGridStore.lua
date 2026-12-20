-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Stores.GetVirtualizedGridStore.createVirtualizedGridStore
-- Decompile time: 2.31 ms

local Parent = (script:FindFirstAncestor("PeopleReactView")).Parent
local Signals = require(Parent.Signals)
local u14 = game:DefineFastInt("PeoplePageVirtualizedGridBuffer", 200)

return function() -- Line: 23; upvalues: Signals (val), u14 (val)
    local u3, u4 = Signals.createSignal(1)
    local u8, u9 = Signals.createSignal(0)

    return {
        getMinVirtualizedIndex = u3,
        getMaxVirtualizedIndex = u8,
        getNumVirtualizedItems = Signals.createComputed(function(a1) -- Line: 27; upvalues: u8 (val), u3 (val)
            return (u8(a1)) - u3(a1) + 1
        end),
        calculateVirtualizedGridLimits = function(a1, a2, a3, a4, a5, a6)
            -- Line: 33
            -- upvalues: u14 (upval), u4 (val), u9 (val)
            -- types: a1: number, a2: number, a3: number, a4: number, a5: number, a6: number
            local v1 = math.floor((a1 - u14) / (a4 + a6)) * a5 + 1
            local v2 = v1 + math.ceil((a2 + 2 * u14) / (a4 + a6)) * a5 - 1
            v1 = math.max(1, v1)

            u4(v1)
            u9(v2)
        end,
    }
end