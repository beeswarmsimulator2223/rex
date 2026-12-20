-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.GetGameMedia
-- Decompile time: 0.52 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local Url = require(Parent.Http).Url

return function(a1, a2) -- Line: 10; upvalues: Url (val); types: a2: string
    return a1(string.format("%sv2/games/%s/media", Url.GAME_URL, a2), "GET")
end