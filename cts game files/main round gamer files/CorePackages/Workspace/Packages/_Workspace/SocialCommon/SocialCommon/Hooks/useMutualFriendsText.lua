-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Hooks.useMutualFriendsText
-- Decompile time: 1.11 ms

local SocialCommon = script:FindFirstAncestor("SocialCommon")
local Parent = SocialCommon.Parent
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local getMutualFriendsText = require(SocialCommon.Utils.getMutualFriendsText)

return function(a1) -- Line: 12; upvalues: useLocalization (val), getMutualFriendsText (val); types: a1: number
    return getMutualFriendsText({
        mutualFriendsCount = a1,
        localized = useLocalization({
            singularMutualConnection = "Feature.Friends.Label.MutualFriendTitle",
            mutualConnections = {"Feature.Friends.Label.MutualFriendsTitle", numConnections = a1},
        }),
    })
end