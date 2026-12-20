-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetMyCreationsFilterStore.createMyCreationsFilterStore
-- Decompile time: 0.72 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

return function() -- Line: 22; upvalues: Signals (val), SignalsReact (val)
    local u3, v1 = Signals.createSignal({games = "MyGames"})
    return {
        getFilter = u3,
        useFilter = function() -- Line: 25; upvalues: SignalsReact (upval), u3 (val)
            return SignalsReact.useSignalState(u3)
        end,
        setFilter = v1,
    }
end