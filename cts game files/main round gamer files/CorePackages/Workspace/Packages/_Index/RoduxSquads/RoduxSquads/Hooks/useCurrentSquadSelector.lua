-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads.Hooks.useCurrentSquadSelector
-- Decompile time: 0.45 ms

local Parent = (script:FindFirstAncestor("RoduxSquads")).Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

return function() -- Line: 5; upvalues: useSelector (val)
    return (useSelector(function(a1) -- Line: 6
        return a1.Squad and a1.Squad.Squad and a1.Squad.Squad.currentSquad
    end))
end