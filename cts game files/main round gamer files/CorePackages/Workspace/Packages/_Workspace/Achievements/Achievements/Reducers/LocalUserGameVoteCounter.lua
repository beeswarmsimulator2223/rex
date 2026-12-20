-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Achievements.Achievements.Reducers.LocalUserGameVoteCounter
-- Decompile time: 1.60 ms

local Parent = script:FindFirstAncestor("Achievements").Parent
local Cryo = require(Parent.Cryo)
local u17 = (require(Parent.Rodux)).createReducer(
    {voteCountSinceAppStart = 0, lastUniverseId = -1, gameVoteStatus = {}},
    {
        SetUserGameVotes = function(a1, a2) -- Line: 30; upvalues: Cryo (val); types: a1: table, a2: table
            local universeId = a2.universeId
            local userVote = a2.userVote
            local canVote = a2.canVote
            local gameVoteStatus = a1.gameVoteStatus
            local voteCountSinceAppStart = a1.voteCountSinceAppStart
            local lastUniverseId = a1.lastUniverseId

            if canVote
                and gameVoteStatus[universeId]
                and gameVoteStatus[universeId] ~= userVote
                and userVote ~= "NotVoted" then
                voteCountSinceAppStart = voteCountSinceAppStart + 1
                lastUniverseId = universeId
            end

            return Cryo.Dictionary.join(
                a1,
                {
                    gameVoteStatus = Cryo.Dictionary.join(
                        gameVoteStatus,
                        {[universeId] = userVote}
                    ),
                    voteCountSinceAppStart = voteCountSinceAppStart,
                    lastUniverseId = lastUniverseId,
                }
            )
        end,
    }
)

return function(a1, a2) -- Line: 64; upvalues: u17 (val)
    return u17(a1, a2)
end