-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagCoplayHistoryGameJoinCard
-- Decompile time: 1.21 ms

local FFlagJoinabilityCTARefactor = require(script.Parent.FFlagJoinabilityCTARefactor)
local FFlagProfileInsightsKeyByRankingStrategy = require(script.Parent.FFlagProfileInsightsKeyByRankingStrategy)

return game:DefineFastFlag("CoplayHistoryGameJoinCard_DEV", false)
    and FFlagJoinabilityCTARefactor and FFlagProfileInsightsKeyByRankingStrategy