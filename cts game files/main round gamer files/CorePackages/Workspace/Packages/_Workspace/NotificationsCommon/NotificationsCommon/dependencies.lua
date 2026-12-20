-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.dependencies
-- Decompile time: 1.06 ms

local Parent = script.Parent.Parent
local UserLib = require(Parent.UserLib)

return {
    ToastNotificationsProtocol = require(Parent.ToastNotificationsProtocol).ToastNotificationProtocol,
    React = require(Parent.React),
    UIBlox = require(Parent.UIBlox),
    UserLib = UserLib,
    getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions,
    UserLibConstants = UserLib.Utils.Constants,
}