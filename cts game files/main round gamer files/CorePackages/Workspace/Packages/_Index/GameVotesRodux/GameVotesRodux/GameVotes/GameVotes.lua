-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameVotesRodux.GameVotesRodux.GameVotes.GameVotes
-- Decompile time: 0.81 ms

local GameVotesRodux = script:FindFirstAncestor("GameVotesRodux")
local Parent = GameVotesRodux.Parent
local Immutable = require(Parent.AppCommonLib).Immutable
local SetGameVotes = require(GameVotesRodux.GameVotes.SetGameVotes)

return function(a1, a2) -- Line: 15; upvalues: SetGameVotes (val), Immutable (val); types: a1: table?
    local v1 = a1 or {}
    assert(v1, "")

    if a2.type == SetGameVotes.name then
        v1 = Immutable.Set(
            v1,
            a2.universeId,
            {upVotes = a2.upVotes, downVotes = a2.downVotes}
        )
    end

    return v1
end