-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountSettingsEntryPoints.AccountSettingsEntryPoints.Sdui.SduiOpenAccountSettingsAction
-- Decompile time: 2.61 ms

local AccountSettingsEntryPoints = script:FindFirstAncestor("AccountSettingsEntryPoints")
local Parent = AccountSettingsEntryPoints.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local AccountSettingsPage = require(AccountSettingsEntryPoints.AccountSettingsPage)
local openAccountSettings = require(AccountSettingsEntryPoints.openAccountSettings)
local PersonalizedRecommendations = AccountSettingsPage.PersonalizedRecommendations

return function(a1, a2, a3, a4)
    -- Line: 23
    -- upvalues: SduiErrorType (val), SduiActionType (val), openAccountSettings (val), PersonalizedRecommendations (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams
    local surfaceKey = actionParams and actionParams.surfaceKey

    if typeof(surfaceKey) == "string" and not string.match(surfaceKey, "^%s*$") then
        openAccountSettings(
            PersonalizedRecommendations,
            {surfaceKey = surfaceKey}
        )
        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            name = SduiActionType.OpenAccountSettings,
            message = ("Missing or invalid surfaceKey %*"):format(surfaceKey),
        },
        a3.appPage
    )
end