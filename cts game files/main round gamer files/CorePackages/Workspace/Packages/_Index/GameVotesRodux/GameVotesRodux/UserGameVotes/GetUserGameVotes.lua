-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameVotesRodux.GameVotesRodux.UserGameVotes.GetUserGameVotes
-- Decompile time: 0.86 ms

local Parent = (script:FindFirstAncestor("GameVotesRodux")).Parent
local Url = require(Parent.Http).Url

return function(a1, a2) -- Line: 19; upvalues: Url (val)
    assert(type(a2) == "string", "GetUserGameVotes request expects universeId to be a string")
    return a1(string.format("%sv1/games/%s/votes/user", Url.GAME_URL, a2), "GET")
end