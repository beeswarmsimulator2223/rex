-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameVotesRodux.GameVotesRodux.UserGameVotes.GamesPatchUserVotes
-- Decompile time: 0.93 ms

local HttpService = game:GetService("HttpService")
local GameVotesRodux = script:FindFirstAncestor("GameVotesRodux")
local Parent = GameVotesRodux.Parent
local Url = require(Parent.Http).Url
local VoteStatus = require(GameVotesRodux.Enums.VoteStatus)
local u19 = {
    [VoteStatus.VotedUp] = true,
    [VoteStatus.VotedDown] = false,
    [VoteStatus.NotVoted] = "null",
}

return function(a1, a2, a3) -- Line: 22; upvalues: u19 (val), Url (val), HttpService (val)
    assert(type(a2) == "string", "GamesPatchUserVotes request expects universeId to be a string")

    local v1 = u19[a3]
    assert(v1 ~= nil, "GamesPatchUserVotes request expects a valid vote")

    return a1(
        string.format("%sv1/games/%s/user-votes", Url.GAME_URL, a2),
        "PATCH",
        {postBody = HttpService:JSONEncode({vote = v1})}
    )
end