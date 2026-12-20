-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GamePassVote.getGamePassVoteStore
-- Decompile time: 0.67 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createGamePassVoteStore = require(script.Parent.createGamePassVoteStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createGamePassVoteStore (val)
    return createGamePassVoteStore()
end)