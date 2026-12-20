-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameVotesRodux.GameVotesRodux.UserGameVotes.UserGameVotes
-- Decompile time: 0.94 ms

local GameVotesRodux = script:FindFirstAncestor("GameVotesRodux")
local Parent = GameVotesRodux.Parent
local Immutable = require(Parent.AppCommonLib).Immutable
local SetUserGameVotes = require(GameVotesRodux.UserGameVotes.SetUserGameVotes)
local ClearUserGameVotes = require(GameVotesRodux.UserGameVotes.ClearUserGameVotes)

return function(a1, a2) -- Line: 7; upvalues: SetUserGameVotes (val), Immutable (val), ClearUserGameVotes (val)
    local v1 = a1 or {}

    if a2.type == SetUserGameVotes.name then
        return (Immutable.Set(
            v1,
            a2.universeId,
            {
                canVote = a2.canVote,
                userVote = a2.userVote,
                reasonForNotVoteable = a2.reasonForNotVoteable,
            }
        ))
    end

    if a2.type == ClearUserGameVotes.name then
        v1 = Immutable.Set(v1, a2.universeId, nil)
    end

    return v1
end