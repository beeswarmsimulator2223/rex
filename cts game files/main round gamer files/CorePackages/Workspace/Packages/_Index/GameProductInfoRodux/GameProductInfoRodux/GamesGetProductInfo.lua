-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameProductInfoRodux.GameProductInfoRodux.GamesGetProductInfo
-- Decompile time: 1.79 ms

local Parent = (script:FindFirstAncestor("GameProductInfoRodux")).Parent
local Url = require(Parent.Http).Url

return function(a1, a2) -- Line: 26; upvalues: Url (val)
    assert(type(a2) == "table", "GamesGetProductInfo request expects universeIds to be a table")
    assert(#a2 > 0, "GamesGetProductInfo request expects universeIds count to be greater than 0")
    assert(#a2 <= 100, "GamesGetProductInfo request expects universeIds count to not exceed " .. 100)

    return a1(string.format("%sv1/games/games-product-info?universeIds=%s", Url.GAME_URL, (table.concat(a2, ","))), "GET")
end