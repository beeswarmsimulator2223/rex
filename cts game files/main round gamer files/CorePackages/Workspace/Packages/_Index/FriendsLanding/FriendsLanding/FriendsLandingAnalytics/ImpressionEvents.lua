-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.FriendsLandingAnalytics.ImpressionEvents
-- Decompile time: 0.41 ms

return require((script:FindFirstAncestor("FriendsLanding")).dependencies).enumerate(
    script.Name,
    {
        ContactWarningSeen = "contactWarningSeen",
        ContactImporterBannerSeen = "contactImporterBannerSeen",
        ContactImporterOnAddFriends = "contactImporterOnAddFriends",
        FriendPruningTooltipSeen = "friendPruningTooltipSeen",
        FriendPruningNewBadgeSeen = "friendPruningNewBadgeSeen",
        ProfileQRCodeBannerSeen = "profileQRCodeBannerSeen",
    }
)