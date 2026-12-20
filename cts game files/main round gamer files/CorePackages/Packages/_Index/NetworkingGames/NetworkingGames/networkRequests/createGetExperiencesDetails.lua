-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingGames.NetworkingGames.networkRequests.createGetExperiencesDetails
-- Decompile time: 0.45 ms

local GAMES_URL = require(script.Parent.Parent.GAMES_URL)
return function(a1) -- Line: 9; upvalues: GAMES_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetExperiencesDetails"},
        function(a1, a2) -- Line: 12; upvalues: GAMES_URL (upval); types: a2: table
            return ((a1(GAMES_URL):path("v1")):path("games")):expandedQueryArgsWithIds("universeIds", a2)
        end
    )
end