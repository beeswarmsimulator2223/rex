-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.onAccountManagementButtonActivated
-- Decompile time: 1.02 ms

local CorePackages = game:GetService("CorePackages")
local AccountSettingsEntryPoints = require(CorePackages.Workspace.Packages.AccountSettingsEntryPoints)

return function(a1, a2) -- Line: 16; upvalues: AccountSettingsEntryPoints (val); types: a1: function?, a2: table?
    (a2 and a2.openAccountSettings or AccountSettingsEntryPoints.openAccountSettings)(
        AccountSettingsEntryPoints.Page.AccountDataDeactivationAndDeletion,
        {surfaceKey = "InExperienceSettings"}
    )

    if a1 then
        a1("account_management", "", "pressed")
    end
end