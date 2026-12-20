-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Analytics.EventStreamActionList
-- Decompile time: 2.00 ms

local Parent = script:FindFirstAncestor("ProfileQRCode").Parent
local Dash = require(Parent.Dash)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local BtnValues = require(script.Parent.Parent.Analytics.BtnValues)
local EventNames = require(script.Parent.EventNames)
local Enums = SocialLuaAnalytics.Analytics.Enums
local Contexts = Enums.Contexts
local EventTypes = Enums.EventTypes
local v1 = {}
v1[EventNames.QRPageLoad] = {
    context = Contexts.ProfileQRCode,
    eventType = EventTypes.PageLoad,
    formatRulesForAdditionalInfo = {shareLinkId = Dash.identity},
}
v1[EventNames.QRCodeScannerOpened] = {
    context = Contexts.ProfileQRCode,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = BtnValues.QRCodeScannerOpened},
}
v1[EventNames.QRCodeScannerTooltipShown] = {context = Contexts.ProfileQRCode, eventType = EventTypes.ProfileQRCodeTooltipShown}
v1[EventNames.QRPageLoadFailed] = {
    context = Contexts.ProfileQRCode,
    eventType = EventTypes.PageLoadFailed,
    formatRulesForAdditionalInfo = {errorReason = Dash.identity},
}
v1[EventNames.QRPageFriendRequestBannerShown] = {
    context = Contexts.ProfileQRCode,
    eventType = EventTypes.ProfileQRCodeNotificationBannerShown,
    formatRulesForAdditionalInfo = {qrCodeBannerQueueSize = Dash.identity},
}
v1[EventNames.QRPageFriendRequestBannerAccepted] = {
    context = Contexts.ProfileQRCode,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = BtnValues.FriendRequestBannerAccepted},
    formatRulesForAdditionalInfo = {qrCodeBannerQueueSize = Dash.identity},
}
v1[EventNames.QRPageFriendRequestBannerDismissed] = {
    context = Contexts.ProfileQRCode,
    eventType = EventTypes.ButtonClick,
    additionalInfo = {btn = BtnValues.FriendRequestBannerDismissed},
    formatRulesForAdditionalInfo = {qrCodeBannerQueueSize = Dash.identity},
}
v1[EventNames.RefreshQrSession] = {
    context = Contexts.ProfileQRCode,
    eventType = EventTypes.RefreshQrSession,
    formatRulesForAdditionalInfo = {success = Dash.identity, responseCode = Dash.identity},
}

return v1