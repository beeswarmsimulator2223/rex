-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Components.QRCodeFriendRequestNotification
-- Decompile time: 0.35 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local QRCodeFriendRequestNotification = require(script.QRCodeFriendRequestNotification)
local QRCodeFriendRequestNotificationV2 = require(script.QRCodeFriendRequestNotificationV2)

if require(ProfileQRCode.Flags.FFlagQRCodeFriendRequestNotificationV2) then
    return QRCodeFriendRequestNotificationV2
end

return QRCodeFriendRequestNotification