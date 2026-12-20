-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayabilityRodux.PlayabilityRodux.PlayabilityStatus.GamesMultigetPlayabilityStatus
-- Decompile time: 0.82 ms

local Parent = (script:FindFirstAncestor("PlayabilityRodux")).Parent
local Url = require(Parent.Http).Url

return function(a1, a2) -- Line: 22; upvalues: Url (val)
    assert(type(a2) == "table", "GamesMultigetPlayabilityStatus request expects universeId to be a table")
    return a1(string.format("%s/v1/games/multiget-playability-status?universeIds=%s", Url.GAME_URL, (table.concat(a2, ","))), "GET")
end