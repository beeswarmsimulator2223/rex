-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.FollowActions
-- Decompile time: 11.79 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Foundation = require(Parent.Foundation)
local FFlagSocialFollowAttribution = require(Parent.SharedFlags).FFlagSocialFollowAttribution
local FollowAttribution = if not FFlagSocialFollowAttribution then
    nil
else
    require(Parent.SocialCommon.FollowAttribution)
local ButtonVariant = Foundation.Enums.ButtonVariant
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local GroupsNetworking = require(ProfilePlatform.Networking.GroupsNetworking)
local notifyCommunityMembershipChanged = require(ProfilePlatform.Utils.notifyCommunityMembershipChanged)
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui
local getProfilePlatform = require(ProfilePlatform.Networking.getProfilePlatform)
local refreshProfilePlatformActionInfo = require(ProfilePlatform.Networking.refreshProfilePlatformActionInfo)
local getAvailableCommunityComponents = require(ProfilePlatform.Hooks.getAvailableCommunityComponents)
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = Enums.ProfileTypes
local FFlagProfilePlatformEnableUserFollow = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableUserFollow)
local Following = require(Parent.DataHydration.Following)
local FollowingStore = Following.FollowingStore
local FollowingUpdateErrorTypeEnum = Following.FollowingUpdateErrorTypeEnum
local createChallengeNetwork = require(Parent.GenericChallenges).Middleware.createChallengeNetwork

local function handleUpdateUserFollowStatus(a1, a2, a3, a4)
    -- Line: 30
    -- upvalues: createChallengeNetwork (val), FFlagSocialFollowAttribution (val), SetCurrentToastMessage (val)
    -- upvalues: refreshProfilePlatformActionInfo (val), FollowingUpdateErrorTypeEnum (val)
    -- types: a2: function, a3: string, a4: function?
    return (a2(a1.profileId, createChallengeNetwork())):andThen(
        function()
            -- Line: 36
            -- upvalues: FFlagSocialFollowAttribution (upval), a4 (val), a1 (val), SetCurrentToastMessage (upval)
            -- upvalues: a3 (val), refreshProfilePlatformActionInfo (upval)
            if FFlagSocialFollowAttribution and a4 then
                a4()
            end

            a1.dispatch(
                SetCurrentToastMessage({isLocalized = true, toastMessage = a3})
            )

            return a1.dispatch(refreshProfilePlatformActionInfo(a1.profileId, a1.actionsComponentRequest))
        end,
        function(a1_2)
            -- Line: 45
            -- upvalues: a1 (val), SetCurrentToastMessage (upval), FollowingUpdateErrorTypeEnum (upval)
            local dispatch = a1.dispatch
            local v1 = {isLocalized = true}
            local userNotPassedCaptchaError = if a1_2 == nil then
                a1.localized.somethingIsWrongToast
            else
                if a1_2.errorType ~= FollowingUpdateErrorTypeEnum.Captcha then
                    a1.localized.somethingIsWrongToast
                else
                    a1.localized.userNotPassedCaptchaError
            v1.toastMessage = userNotPassedCaptchaError

            dispatch(SetCurrentToastMessage(v1))
        end
    )
end

local v1 = {}

v1[Enums.ProfileActions.Follow] = function(a1)
    -- Line: 56
    -- upvalues: ButtonVariant (val), Enums (val), ProfileTypes (val), FFlagProfilePlatformEnableUserFollow (val)
    -- upvalues: EventNames (val), handleUpdateUserFollowStatus (val), FollowingStore (val)
    -- upvalues: FFlagSocialFollowAttribution (val), FollowAttribution (val), GroupsNetworking (val)
    -- upvalues: getProfilePlatform (val), getAvailableCommunityComponents (val), FFlagEnableGroupSidebarSdui (val)
    -- upvalues: notifyCommunityMembershipChanged (val)
    local v1 = {
        variant = ButtonVariant.Standard,
        text = a1.localized[Enums.ProfileActions.Follow],
    }
    local v2 = {}
    local User = ProfileTypes.User
    v2[User] = if not FFlagProfilePlatformEnableUserFollow then
        nil
    else
        function()
            -- Line: 62
            -- upvalues: a1 (val), EventNames (upval), handleUpdateUserFollowStatus (upval), FollowingStore (upval)
            -- upvalues: FFlagSocialFollowAttribution (upval), FollowAttribution (upval)
            a1.analytics.fireAnalyticsEvent(
                EventNames.CTAButtonFollow,
                {buttonSurface = a1.buttonSurface}
            )
            return handleUpdateUserFollowStatus(
                a1,
                FollowingStore.get().Follow,
                a1.localized.followedToast,
                if not FFlagSocialFollowAttribution then
                    nil
                else
                    function() -- Line: 71; upvalues: FollowAttribution (upval), a1 (upval)
                        FollowAttribution.reportFollowSuccess({
                            surface = FollowAttribution.Surface.Profile,
                            source = a1.profileWrapperContext.sourceInfo.source,
                        })
                    end
            )
        end

    v2[ProfileTypes.Community] = function()
        -- Line: 81
        -- upvalues: a1 (val), EventNames (upval), GroupsNetworking (upval), getProfilePlatform (upval)
        -- upvalues: getAvailableCommunityComponents (upval), FFlagEnableGroupSidebarSdui (upval)
        -- upvalues: notifyCommunityMembershipChanged (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.CTAButtonFollow,
            {buttonSurface = a1.buttonSurface}
        )
        return (a1.dispatch(
            (GroupsNetworking.JoinGroup.API({groupId = a1.profileId}))
        )):andThen(function()
            -- Line: 89
            -- upvalues: a1 (upval), getProfilePlatform (upval), getAvailableCommunityComponents (upval)
            -- upvalues: FFlagEnableGroupSidebarSdui (upval), notifyCommunityMembershipChanged (upval)
            a1.dispatch(
                getProfilePlatform.API({
                    includeComponentOrdering = true,
                    profileType = a1.profileType,
                    profileId = a1.profileId,
                    components = getAvailableCommunityComponents(),
                })
            )

            if FFlagEnableGroupSidebarSdui then
                notifyCommunityMembershipChanged()
            end
        end)
    end

    v1.onActivated = v2

    return v1
end

v1[Enums.ProfileActions.Unfollow] = function(a1)
    -- Line: 105
    -- upvalues: ProfileTypes (val), Enums (val), FFlagProfilePlatformEnableUserFollow (val), EventNames (val)
    -- upvalues: handleUpdateUserFollowStatus (val), FollowingStore (val), GroupsNetworking (val)
    -- upvalues: getProfilePlatform (val), getAvailableCommunityComponents (val), FFlagEnableGroupSidebarSdui (val)
    -- upvalues: notifyCommunityMembershipChanged (val)
    if a1.profileType == ProfileTypes.Community and a1.viewerOwnsOpenCommunity then
        return nil
    end

    local v1 = {text = a1.localized[Enums.ProfileActions.Unfollow]}
    local v2 = {}
    local User = ProfileTypes.User
    v2[User] = if not FFlagProfilePlatformEnableUserFollow then
        nil
    else
        function()
            -- Line: 114
            -- upvalues: a1 (val), EventNames (upval), handleUpdateUserFollowStatus (upval), FollowingStore (upval)
            a1.analytics.fireAnalyticsEvent(
                EventNames.ContextualMenuButtonUnfollow,
                {buttonSurface = a1.buttonSurface}
            )
            return handleUpdateUserFollowStatus(a1, FollowingStore.get().Unfollow, a1.localized.unfollowedToast)
        end

    v2[ProfileTypes.Community] = function()
        -- Line: 125
        -- upvalues: a1 (val), EventNames (upval), GroupsNetworking (upval), getProfilePlatform (upval)
        -- upvalues: getAvailableCommunityComponents (upval), FFlagEnableGroupSidebarSdui (upval)
        -- upvalues: notifyCommunityMembershipChanged (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.ContextualMenuButtonUnfollow,
            {buttonSurface = a1.buttonSurface}
        )
        return (a1.dispatch(
            (GroupsNetworking.LeaveGroup.API({groupId = a1.profileId, userId = a1.localUserId}))
        )):andThen(function()
            -- Line: 135
            -- upvalues: a1 (upval), getProfilePlatform (upval), getAvailableCommunityComponents (upval)
            -- upvalues: FFlagEnableGroupSidebarSdui (upval), notifyCommunityMembershipChanged (upval)
            a1.dispatch(
                getProfilePlatform.API({
                    includeComponentOrdering = true,
                    profileType = a1.profileType,
                    profileId = a1.profileId,
                    components = getAvailableCommunityComponents(),
                })
            )

            if FFlagEnableGroupSidebarSdui then
                notifyCommunityMembershipChanged()
            end
        end)
    end

    v1.onActivated = v2

    return v1
end

return v1