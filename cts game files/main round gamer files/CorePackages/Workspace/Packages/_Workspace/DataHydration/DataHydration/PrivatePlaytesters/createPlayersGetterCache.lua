-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PrivatePlaytesters.createPlayersGetterCache
-- Decompile time: 1.56 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)

require(script.Parent.PrivatePlaytestersStoreTypes)

return function() -- Line: 26; upvalues: Signals (val)
    local u0 = {}
    return {
        getFor = function(a1) -- Line: 29; upvalues: u0 (val), Signals (upval)
            local v1 = u0[a1]

            if v1 ~= nil then
                return v1
            end

            local v2 = Signals.createComputed(function(a1_2) -- Line: 34; upvalues: a1 (val)
                return a1(a1_2) or {}
            end)
            u0[a1] = v2

            return v2
        end,
        clear = function() -- Line: 41; upvalues: u0 (val)
            table.clear(u0)
        end,
    }
end