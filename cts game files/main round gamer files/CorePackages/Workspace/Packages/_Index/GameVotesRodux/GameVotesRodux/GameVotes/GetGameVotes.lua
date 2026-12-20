-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameVotesRodux.GameVotesRodux.GameVotes.GetGameVotes
-- Decompile time: 0.89 ms

local Parent = (script:FindFirstAncestor("GameVotesRodux")).Parent
local Url = require(Parent.Http).Url

return function(a1, a2) -- Line: 18; upvalues: Url (val)
    assert(type(a2) == "string", "GetGameVotes request expects universeId to be a string")
    return a1(string.format("%sv1/games/%s/votes", Url.GAME_URL, a2), "GET")
end