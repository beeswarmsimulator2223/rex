-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.BuildGameCards.BuildGameCardsStoreTypes
-- Decompile time: 0.63 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)
require(Parent.Signals)
require(DataHydration.CreatorAgentChat.BuildGameCards.requestBuildGameCards)

return {
    BuildGameCardsStatus = {Idle = "Idle", Loading = "Loading", Succeeded = "Succeeded", Failed = "Failed"},
}