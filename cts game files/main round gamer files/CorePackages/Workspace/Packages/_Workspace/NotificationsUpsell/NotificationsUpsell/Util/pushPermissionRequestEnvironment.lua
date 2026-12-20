-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsUpsell.NotificationsUpsell.Util.pushPermissionRequestEnvironment
-- Decompile time: 0.57 ms

local UserInputService = game:GetService("UserInputService")
return {
    statusReadTimeoutSeconds = 1,
    getPlatform = function() -- Line: 5; upvalues: UserInputService (val)
        return UserInputService:GetPlatform()
    end,
}