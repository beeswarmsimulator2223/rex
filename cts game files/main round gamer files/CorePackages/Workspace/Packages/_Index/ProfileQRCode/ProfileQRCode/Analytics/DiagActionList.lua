-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Analytics.DiagActionList
-- Decompile time: 2.14 ms

local EventNames = require(script.Parent.EventNames)
local v1 = {}
v1[EventNames.QRPageLoad] = {name = game:DefineFastString("ProfileQRPageLoad", "ProfileQRPageLoad")}
v1[EventNames.QRCodeScannerOpened] = {name = game:DefineFastString("ProfileQRCodeScannerOpened", "ProfileQRCodeScannerOpened")}
v1[EventNames.QRCodeScannerTooltipShown] = {
    name = game:DefineFastString("ProfileQRCodeScannerTooltipShown", "ProfileQRCodeScannerTooltipShown"),
}
v1[EventNames.QRPageLoadFailed] = {name = game:DefineFastString("ProfileQRPageLoadFailed", "ProfileQRPageLoadFailed")}
v1[EventNames.QRPageFriendRequestBannerShown] = {
    name = game:DefineFastString("ProfileQRPageFriendRequestBannerShown", "ProfileQRPageFriendRequestBannerShown"),
}
v1[EventNames.QRPageFriendRequestBannerAccepted] = {
    name = game:DefineFastString("ProfileQRPageFriendRequestBannerAccepted", "ProfileQRPageFriendRequestBannerAccepted"),
}
v1[EventNames.QRPageFriendRequestBannerDismissed] = {
    name = game:DefineFastString("ProfileQRPageFriendRequestBannerDismissed", "ProfileQRPageFriendRequestBannerDismissed"),
}

return v1