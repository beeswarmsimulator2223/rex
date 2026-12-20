-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Reducers.GameInfo
-- Decompile time: 1.58 ms

local CorePackages = game:GetService("CorePackages")
local ShareGame = (game:GetService("CoreGui")).RobloxGui.Modules.Settings.Pages.ShareGame
local Immutable = require(CorePackages.Workspace.Packages.AppCommonLib).Immutable
local SetGameInfoCreated = require(ShareGame.Actions.SetGameInfoCreated)

return function(a1, a2) -- Line: 10; upvalues: SetGameInfoCreated (val), Immutable (val)
    local v1 = a1 or {}

    if a2.type == SetGameInfoCreated.name then
        v1 = Immutable.Set(v1, "Created", a2.Created)
    end

    return v1
end