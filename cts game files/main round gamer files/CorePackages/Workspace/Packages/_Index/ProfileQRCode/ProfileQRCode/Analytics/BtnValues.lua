-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Analytics.BtnValues
-- Decompile time: 0.43 ms

return require((script:FindFirstAncestor("ProfileQRCode")).Parent.Enumerate)(
    script.Name,
    {
        FriendRequestBannerAccepted = "friendRequestBannerAccepted",
        FriendRequestBannerDismissed = "friendRequestBannerDismissed",
        QRCodeScannerOpened = "qrCodeScannerOpened",
    }
)