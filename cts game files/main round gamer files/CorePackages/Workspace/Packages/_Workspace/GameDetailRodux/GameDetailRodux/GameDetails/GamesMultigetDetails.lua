-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.GameDetails.GamesMultigetDetails
-- Decompile time: 1.03 ms

local Parent = (script:FindFirstAncestor("GameDetailRodux")).Parent
local Url = require(Parent.Http).Url

return function(a1, a2) -- Line: 18; upvalues: Url (val)
    assert(type(a2) == "table", "GamesMultigetDetails request expects universeIds to be a table")

    if #a2 == 0 or #a2 > 100 then
        error("GamesMultigetDetails request expects universeIds count between 1-100")
    end

    return a1(string.format("%sv1/games?universeIds=%s", Url.GAME_URL, (table.concat(a2, ","))), "GET")
end