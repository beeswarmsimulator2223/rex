-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingGames.NetworkingGames.networkRequests.createGetExperiencesProductInfo
-- Decompile time: 0.83 ms

local GAMES_URL = require(script.Parent.Parent.GAMES_URL)
return function(a1) -- Line: 9; upvalues: GAMES_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetExperiencesProductInfo"},
        function(a1, a2) -- Line: 12; upvalues: GAMES_URL (upval); types: a2: table
            return (((a1(GAMES_URL):path("v1")):path("games")):path("games-product-info")):expandedQueryArgsWithIds("universeIds", a2)
        end
    )
end