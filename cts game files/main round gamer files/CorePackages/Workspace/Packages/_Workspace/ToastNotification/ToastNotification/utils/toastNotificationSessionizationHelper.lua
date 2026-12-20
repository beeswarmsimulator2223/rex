-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.utils.toastNotificationSessionizationHelper
-- Decompile time: 3.29 ms

local SessionService = game:GetService("SessionService")
local Parent = script.Parent.Parent
local constants = require(Parent.constants)
local type = require(Parent.type)

return function(a1) -- Line: 6; upvalues: type (val), SessionService (val), constants (val); types: a1: string
    if a1 == type.ToastNotificationActionsEnum.Display then
        SessionService:SetSession(constants.ToastStructuralIdentifier.Level1, constants.ToastStructuralIdentifier.ToastNotification, constants.ToastStructuralIdentifier.ToastNotification)
        return
    end

    if a1 == type.ToastNotificationActionsEnum.Dismissed
        or a1 == type.ToastNotificationActionsEnum.Ignored then
        SessionService:RemoveSession(constants.ToastStructuralIdentifier.ToastNotification)
    end
end