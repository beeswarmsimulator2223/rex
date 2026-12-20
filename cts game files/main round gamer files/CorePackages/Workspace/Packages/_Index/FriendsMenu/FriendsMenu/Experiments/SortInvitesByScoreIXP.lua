-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsMenu.FriendsMenu.Experiments.SortInvitesByScoreIXP
-- Decompile time: 0.80 ms

local Parent = (script:FindFirstAncestor("FriendsMenu")).Parent
local useUserExperiment = (require(Parent.RoactAppExperiment)).useUserExperiment
local u15 = game:DefineFastString("SortInvitesByScoreExperimentLayer", "Social.Friends")

return {
    FFlagEnableSortInvitesByScoreExperiment = game:DefineFastFlag("EnableSortInvitesByScoreExperiment", false),
    FFlagSortInvitesByScoreEnabledForAll = game:DefineFastFlag("SortInvitesByScoreEnabledForAll", false),
    useSortInvitesByScoreExperiment = function() -- Line: 16; upvalues: useUserExperiment (val), u15 (val)
        return (useUserExperiment(
            {u15},
            function(a1) -- Line: 19; upvalues: u15 (upval)
                local v1 = a1[u15] or {}
                return v1.sortInvitesByScore
            end
        ))
    end,
}