-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingGames.NetworkingGames.networkRequests.createGetExperienceMedia
-- Decompile time: 0.67 ms

local GAMES_URL = require(script.Parent.Parent.GAMES_URL)
return function(a1) -- Line: 5; upvalues: GAMES_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetExperienceMedia"},
        function(a1, a2) -- Line: 10; upvalues: GAMES_URL (upval)
            return (((a1(GAMES_URL):path("v2")):path("games")):id(a2)):path("media")
        end
    )
end