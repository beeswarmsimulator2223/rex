-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.SocialChipCountsRow.hooks.useSocialCountsActions
-- Decompile time: 10.17 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local NavigationRodux = require(Parent.NavigationRodux)
local RoactUtils = require(Parent.RoactUtils)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Url = require(Parent.Http).Url
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useProfileFormFactor = require(ProfilePlatform.Hooks.useProfileFormFactor)
local useNavigation = require(Parent.Navigation).useNavigation
local FFlagEnableSocialTabsPage = require(Parent.SharedFlags).FFlagEnableSocialTabsPage
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local FFlagSocialTabsPageIxpEnabled = require(ProfilePlatform.Flags.FFlagSocialTabsPageIxpEnabled)
local FStringSocialTabsPageIxpLayer = require(ProfilePlatform.Flags.FStringSocialTabsPageIxpLayer)
local IXPServiceWrapper = if not FFlagSocialTabsPageIxpEnabled then
    nil
else
    require(Parent.IXPServiceWrapper).IXPServiceWrapper

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 39
    -- upvalues: useDispatch (val), useNavigation (val), FFlagEnableSocialTabsPage (val), useProfileFormFactor (val)
    -- upvalues: React (val), AppPage (val), EventNames (val), FFlagSocialTabsPageIxpEnabled (val)
    -- upvalues: IXPServiceWrapper (val), FStringSocialTabsPageIxpLayer (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val), Url (val), TextKeys (val), UrlBuilder (val)
    -- types: a1: string, a2: boolean, a4: table?, a5: string?, a6: boolean?
    local u7 = useDispatch()
    local u9 = useNavigation()
    local u15 = if not FFlagEnableSocialTabsPage then nil else not useProfileFormFactor().isFullView

    return React.useMemo(
        function()
            -- Line: 53
            -- upvalues: a4 (val), AppPage (upval), a3 (val), EventNames (upval), FFlagSocialTabsPageIxpEnabled (upval)
            -- upvalues: IXPServiceWrapper (upval), FStringSocialTabsPageIxpLayer (upval)
            -- upvalues: FFlagEnableSocialTabsPage (upval), a2 (val), a1 (val), a5 (val), u15 (val)
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u7 (val), NavigateDown (upval)
            -- upvalues: Url (upval), TextKeys (upval), a6 (val), u9 (val), UrlBuilder (upval)
            local function buildTabConfig() -- Line: 54; upvalues: a4 (upval), AppPage (upval)
                local v1 = {}

                if a4 and #a4 > 0 then
                    table.insert(
                        v1,
                        {tabLabelKey = "Feature.Friends.Mutuals", id = AppPage.SocialTabsMutuals}
                    )
                end

                table.insert(
                    v1,
                    {
                        tabLabelKey = "CommonUI.Features.Label.Friends",
                        id = AppPage.SocialTabsFriends,
                    }
                )

                return v1
            end

            return {
                mutualFriendsCount = function()
                    -- Line: 67
                    -- upvalues: a3 (upval), EventNames (upval), FFlagSocialTabsPageIxpEnabled (upval)
                    -- upvalues: IXPServiceWrapper (upval), FStringSocialTabsPageIxpLayer (upval)
                    -- upvalues: FFlagEnableSocialTabsPage (upval), a2 (upval), AppPage (upval), a1 (upval), a5 (upval)
                    -- upvalues: buildTabConfig (val), u15 (upval), FFlagSignalsNavP3Dispatch (upval)
                    -- upvalues: NavigationCommands (upval), u7 (upval), NavigateDown (upval), a4 (upval)
                    local v1
                    a3.fireAnalyticsEvent(EventNames.MutualFriendsButton)

                    if FFlagSocialTabsPageIxpEnabled then
                        IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringSocialTabsPageIxpLayer)
                    end

                    if FFlagEnableSocialTabsPage and not a2 then
                        v1 = {
                            name = AppPage.SocialTabsPage,
                            extraProps = {
                                source = "ProfilePage",
                                profileId = a1,
                                title = a5,
                                initialTabId = AppPage.SocialTabsMutuals,
                                tabConfig = buildTabConfig(),
                                dockToProfilePanel = u15,
                            },
                        }

                        if FFlagSignalsNavP3Dispatch then
                            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                            return
                        end

                        u7(NavigateDown(v1))

                        return
                    end

                    v1 = {name = AppPage.MutualConnectionList, extraProps = {mutualFriendIds = a4}}

                    if FFlagSignalsNavP3Dispatch then
                        NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                        return
                    end

                    u7(NavigateDown(v1))
                end,
                followersCount = function()
                    -- Line: 106
                    -- upvalues: a3 (upval), EventNames (upval), AppPage (upval), Url (upval), a1 (upval)
                    -- upvalues: TextKeys (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
                    -- upvalues: u7 (upval), NavigateDown (upval)
                    a3.fireAnalyticsEvent(EventNames.FollowersButton)

                    local v1 = {name = AppPage.GenericWebPage}
                    local v2 = a1
                    v1.detail = ("%*users/%*/friends#!/followers"):format(Url.BASE_URL, v2)
                    v1.extraProps = {titleKey = TextKeys.Followers}

                    if FFlagSignalsNavP3Dispatch then
                        NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                        return
                    end

                    u7(NavigateDown(v1))
                end,
                followingsCount = function()
                    -- Line: 122
                    -- upvalues: a3 (upval), EventNames (upval), AppPage (upval), Url (upval), a1 (upval)
                    -- upvalues: TextKeys (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
                    -- upvalues: u7 (upval), NavigateDown (upval)
                    a3.fireAnalyticsEvent(EventNames.FollowingsButton)

                    local v1 = {name = AppPage.GenericWebPage}
                    local v2 = a1
                    v1.detail = ("%*users/%*/friends#!/following"):format(Url.BASE_URL, v2)
                    v1.extraProps = {titleKey = TextKeys.Following}

                    if FFlagSignalsNavP3Dispatch then
                        NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                        return
                    end

                    u7(NavigateDown(v1))
                end,
                friendsCount = function()
                    -- Line: 138
                    -- upvalues: a3 (upval), EventNames (upval), FFlagSocialTabsPageIxpEnabled (upval), a2 (upval)
                    -- upvalues: a6 (upval), IXPServiceWrapper (upval), FStringSocialTabsPageIxpLayer (upval)
                    -- upvalues: u9 (upval), AppPage (upval), FFlagEnableSocialTabsPage (upval), a1 (upval), a5 (upval)
                    -- upvalues: buildTabConfig (val), u15 (upval), FFlagSignalsNavP3Dispatch (upval)
                    -- upvalues: NavigationCommands (upval), u7 (upval), NavigateDown (upval), UrlBuilder (upval)
                    -- upvalues: TextKeys (upval)
                    local v1
                    a3.fireAnalyticsEvent(EventNames.FriendsButton)

                    if FFlagSocialTabsPageIxpEnabled and not a2 and a6 then
                        IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringSocialTabsPageIxpLayer)
                    end

                    if a2 then
                        u9.navigate(AppPage.CoHubMyConnections)
                        return
                    end

                    if FFlagEnableSocialTabsPage then
                        v1 = {
                            name = AppPage.SocialTabsPage,
                            extraProps = {
                                source = "ProfilePage",
                                profileId = a1,
                                title = a5,
                                initialTabId = AppPage.SocialTabsFriends,
                                tabConfig = buildTabConfig(),
                                dockToProfilePanel = u15,
                            },
                        }

                        if FFlagSignalsNavP3Dispatch then
                            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                            return
                        end

                        u7(NavigateDown(v1))

                        return
                    end

                    v1 = {
                        name = AppPage.GenericWebPage,
                        detail = UrlBuilder.user.friends({userId = a1}),
                        extraProps = {titleKey = TextKeys.Friends},
                    }

                    if FFlagSignalsNavP3Dispatch then
                        NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                        return
                    end

                    u7(NavigateDown(v1))
                end,
            }
        end,
        {
            a1,
            a2,
            a3,
            u7,
            a4,
            if not FFlagEnableSocialTabsPage then nil else a5 or "",
            if not FFlagEnableSocialTabsPage then nil else u15,
            if not FFlagEnableSocialTabsPage then nil else u9,
            if not FFlagSocialTabsPageIxpEnabled then nil else a6,
        }
    )
end