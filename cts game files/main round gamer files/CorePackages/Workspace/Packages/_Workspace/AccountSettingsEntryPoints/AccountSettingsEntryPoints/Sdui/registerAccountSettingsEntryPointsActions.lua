-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountSettingsEntryPoints.AccountSettingsEntryPoints.Sdui.registerAccountSettingsEntryPointsActions
-- Decompile time: 2.48 ms

local AccountSettingsEntryPoints = script:FindFirstAncestor("AccountSettingsEntryPoints")
local Parent = AccountSettingsEntryPoints.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry

return function()
    -- Line: 13
    -- upvalues: SduiActionType (val), AccountSettingsEntryPoints (val), getSduiActionHandlerRegistry (val)
    local v1 = {}
    v1[SduiActionType.OpenAccountSettings] = {
        skipUnifiedLogging = false,
        lazyHandler = function() -- Line: 16; upvalues: AccountSettingsEntryPoints (upval)
            return require(AccountSettingsEntryPoints.Sdui.SduiOpenAccountSettingsAction)
        end,
    }

    getSduiActionHandlerRegistry().registerActionHandlerConfigs(v1)
end