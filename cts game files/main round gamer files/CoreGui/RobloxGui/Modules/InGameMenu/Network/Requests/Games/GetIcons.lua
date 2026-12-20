-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Network.Requests.Games.GetIcons
-- Decompile time: 0.54 ms

local Parent_4 = script.Parent.Parent.Parent.Parent
local Url = require(Parent_4.Network.Url)

return function(a1, a2) -- Line: 20; upvalues: Url (val)
    return a1(string.format("%sv1/games/%d/icon", Url.GAME_URL, a2), "GET")
end