-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.GamesByPlaceId.GamesMultigetPlaceDetails
-- Decompile time: 0.77 ms

local Parent = (script:FindFirstAncestor("GameDetailRodux")).Parent
local Url = require(Parent.Http).Url

return function(a1, a2) -- Line: 28; upvalues: Url (val)
    return a1(
        string.format(
            "%s/v1/games/multiget-place-details?%s",
            Url.GAME_URL,
            (Url:makeQueryString({placeIds = a2}))
        ),
        "GET"
    )
end