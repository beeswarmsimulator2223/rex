-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountSettingsEntryPoints.AccountSettingsEntryPoints
-- Decompile time: 1.47 ms

local AccountSettingsPage = require(script.AccountSettingsPage)
local LeaveRobloxConfirmation = require(script.LeaveRobloxConfirmation)
local openAccountSettings = require(script.openAccountSettings)

return {
    ["jest.config"] = script["jest.config"],
    Page = AccountSettingsPage,
    openAccountSettings = openAccountSettings,
    QrDialogHost = function(a1) -- Line: 15; types: a1: table
        return require(script.QrDialogHost)(a1)
    end,
    registerLeaveRobloxConfirmation = LeaveRobloxConfirmation.register,
    registerAccountSettingsEntryPointsActions = function() -- Line: 22
        require(script.Sdui.registerAccountSettingsEntryPointsActions)()
    end,
    Demo = {
        openAccountSettingsQrCode = function(a1, a2) -- Line: 28; upvalues: openAccountSettings (val)
            openAccountSettings(
                a1,
                a2,
                {internal = {presentation = "QrCode"}}
            )
        end,
        openAccountSettingsExternalBrowser = function(a1, a2) -- Line: 31; upvalues: openAccountSettings (val)
            openAccountSettings(
                a1,
                a2,
                {internal = {presentation = "ExternalBrowser"}}
            )
        end,
    },
}