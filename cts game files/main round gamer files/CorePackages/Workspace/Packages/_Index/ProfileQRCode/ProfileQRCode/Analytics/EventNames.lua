-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Analytics.EventNames
-- Decompile time: 0.47 ms

return require((script:FindFirstAncestor("ProfileQRCode")).Parent.Enumerate)(
    script.Name,
    {
        QRPageLoad = "QRPageLoad",
        QRPageLoadFailed = "QRPageLoadFailed",
        QRPageFriendRequestBannerShown = "QRPageFriendRequestBannerShown",
        QRPageFriendRequestBannerAccepted = "QRPageFriendRequestBannerAccepted",
        QRPageFriendRequestBannerDismissed = "QRPageFriendRequestBannerDismissed",
        QRCodeScannerOpened = "QRCodeScannerOpened",
        QRCodeScannerTooltipShown = "QRCodeScannerTooltipShown",
        RefreshQrSession = "RefreshQrSession",
    }
)