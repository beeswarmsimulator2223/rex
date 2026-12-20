-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.GameDetails.GetUserSettingsAndOptions
-- Decompile time: 0.65 ms

local Parent = (script:FindFirstAncestor("GameDetailRodux")).Parent
local Url = require(Parent.Http).Url

return function(a1) -- Line: 24; upvalues: Url (val)
    return a1(("%*user-settings-api/v1/user-settings/settings-and-options"):format(Url.APIS_URL), "GET")
end