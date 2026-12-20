-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlaceInfoRodux.PlaceInfoRodux.Requests.GetPlaceInfos
-- Decompile time: 0.65 ms

local Parent = (script:FindFirstAncestor("PlaceInfoRodux")).Parent
local Url = require(Parent.Http).Url

return function(a1, a2) -- Line: 6; upvalues: Url (val)
    return a1(
        string.format(
            "%s/v1/games/multiget-place-details?%s",
            Url.GAME_URL,
            (Url:makeQueryString({placeIds = a2}))
        ),
        "GET"
    )
end