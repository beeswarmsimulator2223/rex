-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfilePlatformPage.viewerRelationshipUtils
-- Decompile time: 4.12 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
require(ProfilePlatform.Common.Types)

local getDeepValue = require(ProfilePlatform.Utils.getDeepValue)
local Enums = require(ProfilePlatform.Common.Enums)
local FriendStatus = require(ProfilePlatform.Analytics.FriendStatus)
local u21 = {
    Friends = FriendStatus.Friends,
    Self = FriendStatus.Self,
    RequestSent = FriendStatus.RequestSent,
    RequestReceived = FriendStatus.RequestReceived,
    None = FriendStatus.NotFriends,
    Invalid = FriendStatus.Unknown,
    Ineligible = FriendStatus.Ineligible,
    _ = FriendStatus.Unknown,
}

local function getTrustedFriendStatusString(a1) -- Line: 27
    if not a1 then
        return nil
    end

    return a1.trustedFriendStatus or nil
end

local function mapFriendshipStatusToAnalyticsFriendStatus(a1) -- Line: 35; upvalues: u21 (val); types: a1: string
    return u21[a1]
end

return {
    getViewerRelationshipFromProfileResponse = function(a1) -- Line: 19; upvalues: getDeepValue (val), Enums (val)
        return getDeepValue(a1, (("responseBody.components.%*.viewerRelationship"):format(Enums.Components.UserProfileHeader)))
    end,
    getContextualInformationFromProfileResponse = function(a1) -- Line: 23; upvalues: getDeepValue (val), Enums (val)
        return getDeepValue(a1, (("responseBody.components.%*.contextualInformation"):format(Enums.Components.UserProfileHeader)))
    end,
    mapViewerRelationshipAndContextToAnalyticsFriendStatus = function(a1, a2) -- Line: 39; upvalues: Enums (val), FriendStatus (val), u21 (val)
        local friendshipStatus = a1 and a1.friendshipStatus or "Invalid"

        if a2
            and a2.context == Enums.ContextualTypes.AccountDeleted
            and friendshipStatus == "Friends" then
            return FriendStatus.Ineligible
        end

        return u21[friendshipStatus]
    end,
    isViewerTrustedFriendsFromViewerRelationship = function(a1) -- Line: 53
        return (a1 and a1.trustedFriendStatus or nil) == "TrustedFriends"
    end,
}