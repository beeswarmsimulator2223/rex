-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingGames.NetworkingGames.networkRequests.createGetExperiencesPlayabilityStatus
-- Decompile time: 0.46 ms

local GAMES_URL = require(script.Parent.Parent.GAMES_URL)
return function(a1) -- Line: 9; upvalues: GAMES_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetExperiencesPlayabilityStatus"},
        function(a1, a2) -- Line: 12; upvalues: GAMES_URL (upval); types: a2: table
            return (((a1(GAMES_URL):path("v1")):path("games")):path("multiget-playability-status")):expandedQueryArgsWithIds("universeIds", a2)
        end
    )
end