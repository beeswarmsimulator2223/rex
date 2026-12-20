-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.InviteStore
-- Decompile time: 0.72 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)

return Rodux.Store.new(
    require((game:GetService("CoreGui")).RobloxGui.Modules.Settings.Pages.ShareGame.AppReducer),
    nil,
    {Rodux.thunkMiddleware}
)