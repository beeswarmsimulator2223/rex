-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Common.FriendsLandingCtaConfig
-- Decompile time: 0.89 ms

local Parent = script:FindFirstAncestor("FriendsLanding").Parent
return {
    supportedActions = {"Chat", "JoinExperience"},
    chatEntryPoint = (require(Parent.SocialCommon)).Enums.ChatEntryPointNames.FriendsLandingPage,
    analytics = {surface = (require(Parent.UserList)).Enums.CtaSurfaces.FriendsLandingPage},
}