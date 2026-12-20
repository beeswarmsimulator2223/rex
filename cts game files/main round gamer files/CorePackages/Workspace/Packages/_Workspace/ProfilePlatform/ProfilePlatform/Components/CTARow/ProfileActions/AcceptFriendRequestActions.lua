-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.AcceptFriendRequestActions
-- Decompile time: 6.98 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Foundation = require(Parent.Foundation)
local Images = require(Parent.UIBlox).App.ImageSet.Images
local ButtonVariant = Foundation.Enums.ButtonVariant
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local NetworkingFriends = require(ProfilePlatform.Networking.NetworkingFriends)
local refreshProfilePlatformActionInfo = require(ProfilePlatform.Networking.refreshProfilePlatformActionInfo)
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = Enums.ProfileTypes
local u50 = (require(Parent.DataHydration)).Friends.FriendsStore.get()
local v1 = {}

v1[Enums.ProfileActions.AcceptFriendRequest] = function(a1)
    -- Line: 20
    -- upvalues: Enums (val), ButtonVariant (val), ProfileTypes (val), EventNames (val), u50 (val)
    -- upvalues: SetCurrentToastMessage (val), Images (val), refreshProfilePlatformActionInfo (val)
    local v1 = {
        text = a1.localized[Enums.ProfileActions.AcceptFriendRequest],
        variant = ButtonVariant.Emphasis,
    }
    local v2 = {}

    v2[ProfileTypes.User] = function()
        -- Line: 25
        -- upvalues: a1 (val), EventNames (upval), Enums (upval), u50 (upval), SetCurrentToastMessage (upval)
        -- upvalues: Images (upval), refreshProfilePlatformActionInfo (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.CTAButtonAcceptFriendRequest,
            {
                buttonSurface = a1.buttonSurface,
                absolutePosition = a1.profileWrapperContext.sourceInfo.homepageCarouselAbsolutePosition,
                isHomePageCarousel = a1.profileWrapperContext.sourceInfo.source
                    == Enums.Sources.HomepageFriendsCarousel,
                isRecommendation = a1.profileWrapperContext.sourceInfo.isRecommendation,
                source = a1.profileWrapperContext.sourceInfo.source,
                contextualInfoType = a1.profileWrapperContext.sourceInfo.contextualInfoType,
                recommendationContextType = a1.profileWrapperContext.sourceInfo.recommendationContextType,
                recommendationRank = a1.profileWrapperContext.sourceInfo.recommendationRank,
                recommendationSessionId = a1.profileWrapperContext.sourceInfo.recommendationSessionId,
            }
        )
        return (u50.AcceptFriendRequest(a1.profileId)):andThen(function()
            -- Line: 39
            -- upvalues: a1 (upval), SetCurrentToastMessage (upval), Images (upval)
            -- upvalues: refreshProfilePlatformActionInfo (upval)
            a1.dispatch(
                SetCurrentToastMessage({
                    isLocalized = true,
                    toastMessage = a1.localized.friendAcceptedToast,
                    toastIcon = Images["icons/actions/friends/friendAdd"],
                })
            )
            return a1.dispatch(refreshProfilePlatformActionInfo(a1.profileId, a1.actionsComponentRequest))
        end)
    end

    v1.onActivated = v2

    return v1
end

v1[Enums.ProfileActions.AcceptOffNetworkFriendRequest] = function(a1)
    -- Line: 54
    -- upvalues: Enums (val), ProfileTypes (val), EventNames (val), NetworkingFriends (val)
    -- upvalues: SetCurrentToastMessage (val), Images (val), refreshProfilePlatformActionInfo (val)
    local v1 = {text = a1.localized[Enums.ProfileActions.AcceptOffNetworkFriendRequest]}
    local v2 = {}

    v2[ProfileTypes.User] = function()
        -- Line: 58
        -- upvalues: a1 (val), EventNames (upval), NetworkingFriends (upval), SetCurrentToastMessage (upval)
        -- upvalues: Images (upval), refreshProfilePlatformActionInfo (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.CTAButtonAddFriendFromContacts,
            {shareLinkId = a1.profileWrapperContext.sourceInfo.shareLinkId}
        )
        return (a1.dispatch(
            (NetworkingFriends.AcceptFriendRequestWithToken.API({
                targetUserId = a1.profileId,
                currentUserId = a1.localUserId,
                friendingToken = a1.profileWrapperContext.offNetworkFriendRequestToken,
            }))
        )):andThen(function()
            -- Line: 68
            -- upvalues: a1 (upval), SetCurrentToastMessage (upval), Images (upval)
            -- upvalues: refreshProfilePlatformActionInfo (upval)
            a1.dispatch(
                SetCurrentToastMessage({
                    isLocalized = true,
                    toastMessage = a1.localized.friendAcceptedToast,
                    toastIcon = Images["icons/actions/friends/friendAdd"],
                })
            )
            return a1.dispatch(refreshProfilePlatformActionInfo(a1.profileId, a1.actionsComponentRequest))
        end)
    end

    v1.onActivated = v2

    return v1
end

return v1