-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.useGameInfo
-- Decompile time: 0.44 ms

local Parent = script:FindFirstAncestor("GameDetail").Parent
local SignalsReact = require(Parent.SignalsReact)
local DataHydration = require(Parent.DataHydration)

return function(a1) -- Line: 9; upvalues: SignalsReact (val), DataHydration (val); types: a1: string
    return SignalsReact.useSignalState(DataHydration.Game.getGameInfoStore(false).getGameInfo(a1).data)
end