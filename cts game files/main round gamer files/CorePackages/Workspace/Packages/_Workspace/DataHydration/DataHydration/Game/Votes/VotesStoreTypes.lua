-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Votes.VotesStoreTypes
-- Decompile time: 1.47 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(DataHydration.DataHydrationTypes)

local t = require(Parent.t)
require(Parent.Signals)

return {
    PLAY_GAME_ERROR_CODE = 6,
    votesResponseValidator = t.interface({
        data = t.array(
            (t.interface({id = t.number, upVotes = t.number, downVotes = t.number}))
        ),
    }),
    userVoteResponseValidator = t.interface({
        userVote = t.optional(t.boolean),
        canVote = t.boolean,
        reasonForNotVoteable = t.optional(t.string),
    }),
    ReasonNotVoteable = {
        PlayGame = "PlayGame",
        FloodCheckThresholdMet = "FloodCheckThresholdMet",
        AssetNotVoteable = "AssetNotVoteable",
    },
}