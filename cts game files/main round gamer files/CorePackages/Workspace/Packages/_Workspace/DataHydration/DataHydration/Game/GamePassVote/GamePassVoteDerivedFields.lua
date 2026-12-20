-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GamePassVote.GamePassVoteDerivedFields
-- Decompile time: 1.39 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.Signals)
require(script.Parent.GamePassVoteStoreTypes)

local VotesUtils = require(DataHydration.Game.Votes.VotesUtils)

return {
    calculateDerivedField = function(a1, a2, a3) -- Line: 14; upvalues: VotesUtils (val); types: a1: string
        if a2 == nil then
            return nil
        end

        if a1 == "total_up_votes" then
            return a2.totalUpVotes
        end

        if a1 == "total_down_votes" then
            return a2.totalDownVotes
        end

        if a1 == "user_vote" then
            return a2.userVote
        end

        if a1 == "rating_text" then
            return VotesUtils.getRatingDisplayText({
                upVotes = a2.totalUpVotes,
                downVotes = a2.totalDownVotes,
                rating = VotesUtils.calculateRating(a2.totalUpVotes, a2.totalDownVotes),
            })
        end

        return nil
    end,
}