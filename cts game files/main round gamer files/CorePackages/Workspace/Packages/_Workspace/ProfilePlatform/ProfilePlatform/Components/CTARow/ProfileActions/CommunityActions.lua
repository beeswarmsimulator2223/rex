-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.CommunityActions
-- Decompile time: 28.87 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Foundation = require(Parent.Foundation)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local ButtonVariant = Foundation.Enums.ButtonVariant
local AppPage = RobloxAppEnums.AppPage
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local UrlBase = require(Parent.UrlBuilder).UrlBase
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local Url = require(Parent.Http).Url
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local Contexts = require(Parent.SocialLuaAnalytics).Analytics.Enums.Contexts
local GroupsNetworking = require(ProfilePlatform.Networking.GroupsNetworking)
local getProfilePlatform = require(ProfilePlatform.Networking.getProfilePlatform)
local refreshProfilePlatform = require(ProfilePlatform.Networking.refreshProfilePlatform)
local getAvailableCommunityComponents = require(ProfilePlatform.Hooks.getAvailableCommunityComponents)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local makeViewGroupPage = require(ProfilePlatform.Utils.makeViewGroupPage)
local openViewGroupPage = require(ProfilePlatform.Utils.openViewGroupPage)
local notifyCommunityMembershipChanged = require(ProfilePlatform.Utils.notifyCommunityMembershipChanged)
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui
local FFlagEnableGroupHeader = require(Parent.SharedFlags).FFlagEnableGroupHeader
local ProfileTypes = Enums.ProfileTypes
local u118 = ("%*share/g/%%s"):format(Url.BASE_URL)
local v1 = {}

v1[Enums.ProfileActions.CopyLink] = function(a1)
    -- Line: 44
    -- upvalues: Enums (val), ProfileTypes (val), EventNames (val), default (val), Contexts (val), u118 (val)
    -- upvalues: SetCurrentToastMessage (val), TextKeys (val)
    local v1 = {text = a1.localized[Enums.ProfileActions.CopyLink]}
    local v2 = {}

    v2[ProfileTypes.Community] = function()
        -- Line: 48
        -- upvalues: a1 (val), EventNames (upval), default (upval), Contexts (upval), u118 (upval)
        -- upvalues: SetCurrentToastMessage (upval), TextKeys (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.ContextualMenuButtonCopyLink,
            {buttonSurface = a1.buttonSurface}
        )

        default:setClipboardText({
            context = Contexts.ProfileCard,
            text = string.format(u118, a1.profileId),
        })

        a1.dispatch(
            SetCurrentToastMessage({toastMessage = TextKeys.LinkCopied})
        )
    end

    v1.onActivated = v2

    return v1
end

v1[Enums.ProfileActions.JoinCommunity] = function(a1)
    -- Line: 65
    -- upvalues: ButtonVariant (val), Enums (val), ProfileTypes (val), EventNames (val), GroupsNetworking (val)
    -- upvalues: getProfilePlatform (val), getAvailableCommunityComponents (val), FFlagEnableGroupSidebarSdui (val)
    -- upvalues: notifyCommunityMembershipChanged (val)
    local v1 = {
        variant = ButtonVariant.Emphasis,
        text = a1.localized[Enums.ProfileActions.JoinCommunity],
    }
    local v2 = {}

    v2[ProfileTypes.Community] = function()
        -- Line: 70
        -- upvalues: a1 (val), EventNames (upval), GroupsNetworking (upval), getProfilePlatform (upval)
        -- upvalues: getAvailableCommunityComponents (upval), FFlagEnableGroupSidebarSdui (upval)
        -- upvalues: notifyCommunityMembershipChanged (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.CTAButtonJoinCommunity,
            {
                buttonSurface = a1.buttonSurface,
                btnContext = a1.profileWrapperContext.sourceInfo.source,
            }
        )
        return (a1.dispatch(
            (GroupsNetworking.JoinGroup.API({groupId = a1.profileId}))
        )):andThen(function()
            -- Line: 80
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

v1[Enums.ProfileActions.CancelJoinCommunityRequest] = function(a1)
    -- Line: 96
    -- upvalues: ButtonVariant (val), Enums (val), ProfileTypes (val), EventNames (val), GroupsNetworking (val)
    -- upvalues: refreshProfilePlatform (val), FFlagEnableGroupHeader (val), notifyCommunityMembershipChanged (val)
    local v1 = {
        variant = ButtonVariant.Standard,
        text = a1.localized[Enums.ProfileActions.CancelJoinCommunityRequest],
    }
    local v2 = {}

    v2[ProfileTypes.Community] = function()
        -- Line: 101
        -- upvalues: a1 (val), EventNames (upval), GroupsNetworking (upval), refreshProfilePlatform (upval)
        -- upvalues: Enums (upval), FFlagEnableGroupHeader (upval), notifyCommunityMembershipChanged (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.CTAButtonCancelJoinCommunityRequest,
            {
                buttonSurface = a1.buttonSurface,
                btnContext = a1.profileWrapperContext.sourceInfo.source,
            }
        )
        return (a1.dispatch(
            (GroupsNetworking.CancelJoinGroupRequest.API({groupId = a1.profileId, userId = a1.localUserId}))
        )):andThen(function()
            -- Line: 112
            -- upvalues: a1 (upval), refreshProfilePlatform (upval), Enums (upval), FFlagEnableGroupHeader (upval)
            -- upvalues: notifyCommunityMembershipChanged (upval)
            a1.dispatch(
                refreshProfilePlatform({
                    profileType = a1.profileType,
                    profileId = a1.profileId,
                    components = {Enums.Components.Actions},
                })
            )

            if FFlagEnableGroupHeader then
                notifyCommunityMembershipChanged()
            end
        end)
    end

    v1.onActivated = v2

    return v1
end

v1[Enums.ProfileActions.ViewCommunity] = function(a1)
    -- Line: 129
    -- upvalues: ButtonVariant (val), Enums (val), ProfileTypes (val), EventNames (val)
    -- upvalues: FFlagEnableGroupSidebarSdui (val), makeViewGroupPage (val), getProfilePlatform (val)
    -- upvalues: getAvailableCommunityComponents (val), openViewGroupPage (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val)
    local v1 = {
        variant = ButtonVariant.SubEmphasis,
        text = a1.localized[Enums.ProfileActions.ViewCommunity],
    }
    local v2 = {}

    v2[ProfileTypes.Community] = function()
        -- Line: 134
        -- upvalues: a1 (val), EventNames (upval), FFlagEnableGroupSidebarSdui (upval), makeViewGroupPage (upval)
        -- upvalues: getProfilePlatform (upval), getAvailableCommunityComponents (upval), openViewGroupPage (upval)
        -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), NavigateDown (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.CTAButtonViewCommunity,
            {
                buttonSurface = a1.buttonSurface,
                btnContext = a1.profileWrapperContext.sourceInfo.source,
            }
        )

        local source = if not FFlagEnableGroupSidebarSdui then
            nil
        else
            a1.profileWrapperContext.sourceInfo.source
        local v1 = makeViewGroupPage(
            a1.profileId,
            function()
                -- Line: 144
                -- upvalues: a1 (upval), getProfilePlatform (upval), getAvailableCommunityComponents (upval)
                a1.dispatch(
                    getProfilePlatform.API({
                        includeComponentOrdering = true,
                        profileType = a1.profileType,
                        profileId = a1.profileId,
                        components = getAvailableCommunityComponents(),
                    })
                )
            end,
            source
        )

        if FFlagEnableGroupSidebarSdui then
            openViewGroupPage(v1, a1.dispatch)
            return
        end

        if FFlagSignalsNavP3Dispatch then
            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
            return
        end

        a1.dispatch(NavigateDown(v1))
    end

    v1.onActivated = v2

    return v1
end

v1[Enums.ProfileActions.ViewFullProfile] = function(a1)
    -- Line: 165
    -- upvalues: ButtonVariant (val), Enums (val), ProfileTypes (val), EventNames (val), AppPage (val), UrlBuilder (val)
    -- upvalues: UrlBase (val), TextKeys (val), getProfilePlatform (val), getAvailableCommunityComponents (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    local v1 = {
        variant = ButtonVariant.SubEmphasis,
        text = a1.localized[Enums.ProfileActions.ViewFullProfile],
    }
    local v2 = {}

    v2[ProfileTypes.Community] = function()
        -- Line: 170
        -- upvalues: a1 (val), EventNames (upval), AppPage (upval), UrlBuilder (upval), UrlBase (upval)
        -- upvalues: TextKeys (upval), getProfilePlatform (upval), getAvailableCommunityComponents (upval)
        -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), NavigateDown (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.CTAButtonViewFullProfile,
            {
                buttonSurface = a1.buttonSurface,
                btnContext = a1.profileWrapperContext.sourceInfo.source,
            }
        )

        local v1 = {
            name = AppPage.GenericWebPage,
            detail = UrlBuilder.new({base = UrlBase.WWW, path = ("profiles/%*"):format(a1.profileId)})(),
            extraProps = {
                titleKey = TextKeys.Profile,
                onClose = function()
                    -- Line: 184
                    -- upvalues: a1 (upval), getProfilePlatform (upval), getAvailableCommunityComponents (upval)
                    a1.dispatch(
                        getProfilePlatform.API({
                            includeComponentOrdering = true,
                            profileType = a1.profileType,
                            profileId = a1.profileId,
                            components = getAvailableCommunityComponents(),
                        })
                    )
                end,
            },
        }

        if FFlagSignalsNavP3Dispatch then
            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
            return
        end

        a1.dispatch(NavigateDown(v1))
    end

    v1.onActivated = v2

    return v1
end

v1[Enums.ProfileActions.LeaveCommunity] = function(a1)
    -- Line: 204
    -- upvalues: ProfileTypes (val), Enums (val), EventNames (val), GroupsNetworking (val), getProfilePlatform (val)
    -- upvalues: getAvailableCommunityComponents (val), FFlagEnableGroupSidebarSdui (val)
    -- upvalues: notifyCommunityMembershipChanged (val)
    if a1.profileType == ProfileTypes.Community and a1.viewerOwnsOpenCommunity then
        return nil
    end

    local v1 = {text = a1.localized[Enums.ProfileActions.LeaveCommunity]}
    local v2 = {}

    v2[ProfileTypes.Community] = function()
        -- Line: 212
        -- upvalues: a1 (val), EventNames (upval), GroupsNetworking (upval), getProfilePlatform (upval)
        -- upvalues: getAvailableCommunityComponents (upval), FFlagEnableGroupSidebarSdui (upval)
        -- upvalues: notifyCommunityMembershipChanged (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.ContextualMenuButtonLeaveCommunity,
            {
                buttonSurface = a1.buttonSurface,
                btnContext = a1.profileWrapperContext.sourceInfo.source,
            }
        )
        return (a1.dispatch(
            (GroupsNetworking.LeaveGroup.API({groupId = a1.profileId, userId = a1.localUserId}))
        )):andThen(function()
            -- Line: 223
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

v1[Enums.ProfileActions.MakePrimaryCommunity] = function(a1)
    -- Line: 239
    -- upvalues: Enums (val), ProfileTypes (val), EventNames (val), GroupsNetworking (val), refreshProfilePlatform (val)
    -- upvalues: FFlagEnableGroupSidebarSdui (val), notifyCommunityMembershipChanged (val)
    local v1 = {text = a1.localized[Enums.ProfileActions.MakePrimaryCommunity]}
    local v2 = {}

    v2[ProfileTypes.Community] = function()
        -- Line: 243
        -- upvalues: a1 (val), EventNames (upval), GroupsNetworking (upval), refreshProfilePlatform (upval)
        -- upvalues: Enums (upval), FFlagEnableGroupSidebarSdui (upval), notifyCommunityMembershipChanged (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.ContextualMenuButtonMakePrimaryCommunity,
            {
                buttonSurface = a1.buttonSurface,
                btnContext = a1.profileWrapperContext.sourceInfo.source,
            }
        )
        return (a1.dispatch(
            (GroupsNetworking.MakePrimaryGroup.API({groupId = a1.profileId}))
        )):andThen(function()
            -- Line: 253
            -- upvalues: a1 (upval), refreshProfilePlatform (upval), Enums (upval), FFlagEnableGroupSidebarSdui (upval)
            -- upvalues: notifyCommunityMembershipChanged (upval)
            a1.dispatch(
                refreshProfilePlatform({
                    profileType = a1.profileType,
                    profileId = a1.profileId,
                    components = {Enums.Components.Actions},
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

v1[Enums.ProfileActions.RemovePrimaryCommunity] = function(a1)
    -- Line: 270
    -- upvalues: Enums (val), ProfileTypes (val), EventNames (val), GroupsNetworking (val), refreshProfilePlatform (val)
    -- upvalues: FFlagEnableGroupSidebarSdui (val), notifyCommunityMembershipChanged (val)
    local v1 = {text = a1.localized[Enums.ProfileActions.RemovePrimaryCommunity]}
    local v2 = {}

    v2[ProfileTypes.Community] = function()
        -- Line: 274
        -- upvalues: a1 (val), EventNames (upval), GroupsNetworking (upval), refreshProfilePlatform (upval)
        -- upvalues: Enums (upval), FFlagEnableGroupSidebarSdui (upval), notifyCommunityMembershipChanged (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.ContextualMenuButtonRemovePrimaryCommunity,
            {
                buttonSurface = a1.buttonSurface,
                btnContext = a1.profileWrapperContext.sourceInfo.source,
            }
        )
        return (a1.dispatch((GroupsNetworking.RemovePrimaryGroup.API()))):andThen(function()
            -- Line: 280
            -- upvalues: a1 (upval), refreshProfilePlatform (upval), Enums (upval), FFlagEnableGroupSidebarSdui (upval)
            -- upvalues: notifyCommunityMembershipChanged (upval)
            a1.dispatch(
                refreshProfilePlatform({
                    profileType = a1.profileType,
                    profileId = a1.profileId,
                    components = {Enums.Components.Actions},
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