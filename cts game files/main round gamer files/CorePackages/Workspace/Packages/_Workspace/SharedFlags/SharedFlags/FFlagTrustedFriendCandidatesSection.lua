-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagTrustedFriendCandidatesSection
-- Decompile time: 0.98 ms

local FFlagDataHydrationAccountReset = require(script.Parent.FFlagDataHydrationAccountReset)
local FFlagProfileInsightsKeyByRankingStrategy = require(script.Parent.FFlagProfileInsightsKeyByRankingStrategy)

return game:DefineFastFlag("TrustedFriendCandidatesSection_v2", false)
    and FFlagDataHydrationAccountReset and FFlagProfileInsightsKeyByRankingStrategy