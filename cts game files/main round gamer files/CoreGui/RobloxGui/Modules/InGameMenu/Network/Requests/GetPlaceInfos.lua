-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Network.Requests.GetPlaceInfos
-- Decompile time: 0.87 ms

local Parent_3 = script.Parent.Parent.Parent
local Url = require(Parent_3.Network.Url)

return function(a1, a2) -- Line: 4; upvalues: Url (val)
    for i, v in ipairs(a2) do
        a2[i] = (tostring(v))
    end

    return a1(
        string.format(
            "%s/v1/games/multiget-place-details?%s",
            Url.GAME_URL,
            (Url:makeQueryString({placeIds = a2}))
        ),
        "GET"
    )
end