-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialExperienceJoin.SocialExperienceJoin.Components.UnableToJoinExperienceModal.UnableToJoinExperienceModalContainer
-- Decompile time: 3.11 ms

local SocialExperienceJoin = script:FindFirstAncestor("SocialExperienceJoin")
local Parent = SocialExperienceJoin.Parent
local React = require(Parent.React)
local Navigation = require(Parent.Navigation)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local UserProfiles = require(Parent.UserProfiles)
local RobloxAppNavigation = require(Parent.RobloxAppNavigation)
local initializeSocialExperienceJoinAnalytics = require(SocialExperienceJoin.Analytics.initializeSocialExperienceJoinAnalytics)
local EventNames = require(SocialExperienceJoin.Analytics.EventNames)
local useNavigation = Navigation.useNavigation
local useNavigationProps = RobloxAppNavigation.useNavigationProps
local useScreenSize = RobloxAppHooks.useScreenSize
local UnableToJoinExperienceModal = require(script.Parent.UnableToJoinExperienceModal)

return function(a1)
    -- Line: 25
    -- upvalues: useNavigation (val), useNavigationProps (val), React (val)
    -- upvalues: initializeSocialExperienceJoinAnalytics (val), useScreenSize (val), UserProfiles (val)
    -- upvalues: EventNames (val), UnableToJoinExperienceModal (val)
    -- types: a1: table
    local u2 = useNavigation()
    local u5 = useNavigationProps(function(a1, a2) -- Line: 27
        return {
            universeId = a1,
            userId = a2.userId,
            openGameDetailsPeekViewClosed = a2.openGameDetailsPeekViewClosed,
            analyticProps = a2.analyticProps,
        }
    end)
    local useMemo = React.useMemo
    local v1 = {u5.analyticProps}
    local u11 = useMemo(
        function() -- Line: 36; upvalues: initializeSocialExperienceJoinAnalytics (upval), u5 (val)
            return initializeSocialExperienceJoinAnalytics(u5.analyticProps)
        end,
        v1
    )
    local v2 = useScreenSize()
    v1 = UserProfiles.Hooks.useUserProfilesFetch({
        userIds = {u5.userId},
        query = UserProfiles.Queries.userProfilesCombinedNameByUserIds,
    })
    local v3 = if not v1.data then
        ""
    else
        UserProfiles.Selectors.getCombinedNameFromId(v1.data, u5.userId)
    local v4 = {u2}
    local u38 = React.useCallback(
        function() -- Line: 49; upvalues: u2 (val)
            u2.pop()
        end,
        v4
    )

    return React.createElement(
        UnableToJoinExperienceModal,
        {
            cancel = React.useCallback(
                function() -- Line: 53; upvalues: u11 (val), EventNames (upval), u5 (val), u38 (val)
                    u11.fireAnalyticsEvent(
                        EventNames.UnableToJoinCancel,
                        {universeId = u5.universeId, profileUserId = u5.userId}
                    )

                    u38()
                end,
                {u38}
            ),
            openGameDetailsPeekView = React.useCallback(
                function() -- Line: 63; upvalues: u11 (val), EventNames (upval), u5 (val), u38 (val), a1 (val)
                    u11.fireAnalyticsEvent(
                        EventNames.UnableToJoinViewDetails,
                        {universeId = u5.universeId, profileUserId = u5.userId}
                    )

                    u38()

                    a1.openGameDetailsPeekView(
                        u5.universeId,
                        {
                            mountAsFullView = true,
                            showBackButton = true,
                            onPeekViewClosed = u5.openGameDetailsPeekViewClosed,
                        }
                    )
                end,
                {
                    u2,
                    u5.universeId,
                    u5.userId,
                    u5.openGameDetailsPeekViewClosed,
                    a1.openGameDetailsPeekView,
                    u38,
                }
            ),
            screenSize = v2,
            userPrimaryName = v3,
        }
    )
end