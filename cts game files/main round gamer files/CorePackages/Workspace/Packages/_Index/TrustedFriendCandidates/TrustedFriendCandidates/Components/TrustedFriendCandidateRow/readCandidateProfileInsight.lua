-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedFriendCandidates.TrustedFriendCandidates.Components.TrustedFriendCandidateRow.readCandidateProfileInsight
-- Decompile time: 4.61 ms

local Parent = (script:FindFirstAncestor("TrustedFriendCandidates")).Parent
local ProfileInsightsStore = require(Parent.DataHydration.ProfileInsights).ProfileInsightsStore

return function(a1) -- Line: 10; upvalues: ProfileInsightsStore (val); types: a1: string
    return ProfileInsightsStore.get().GetProfileInsight(
        a1,
        {rankingStrategy = "tf_candidates"}
    )
end