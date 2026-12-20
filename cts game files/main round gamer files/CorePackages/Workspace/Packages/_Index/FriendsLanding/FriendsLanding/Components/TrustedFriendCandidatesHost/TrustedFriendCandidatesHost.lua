-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.TrustedFriendCandidatesHost.TrustedFriendCandidatesHost
-- Decompile time: 2.09 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local React = require(Parent.React)

require(Parent.AppCommonLib)

local useNavigation = require(Parent.Navigation).useNavigation
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Sources = require(Parent.SocialLuaAnalytics).Analytics.Enums.Sources
local TrustedFriendCandidatesSection = require(Parent.TrustedFriendCandidates).TrustedFriendCandidatesSection
local FFlagEnableSplitPane = require(Parent.SharedFlags).FFlagEnableSplitPane
local FFlagFriendsLandingRefreshKeepsFilter = require(Parent.SharedFlags).FFlagFriendsLandingRefreshKeepsFilter
local Constants = require(FriendsLanding.Common.Constants)
local EnumScreens = require(FriendsLanding.EnumScreens)

return function(a1)
    -- Line: 21
    -- upvalues: useNavigation (val), React (val), AppPage (val), Sources (val), FFlagEnableSplitPane (val)
    -- upvalues: Constants (val), TrustedFriendCandidatesSection (val), EnumScreens (val)
    -- upvalues: FFlagFriendsLandingRefreshKeepsFilter (val)
    -- types: a1: table
    local u2 = useNavigation()
    return React.createElement(
        TrustedFriendCandidatesSection,
        {
            onAddPress = React.useCallback(
                function(a1, a2)
                    -- Line: 24
                    -- upvalues: u2 (val), AppPage (upval), Sources (upval)
                    -- types: a1: string, a2: function
                    u2.push(
                        AppPage.TrustedContactsModal,
                        {
                            props = {
                                userId = a1,
                                source = Sources.FriendsLandingTrustedCandidates,
                                onRequestSent = a2,
                            },
                        }
                    )
                end,
                {u2}
            ),
            onAcceptPress = React.useCallback(
                function(a1) -- Line: 35; upvalues: u2 (val), AppPage (upval), Sources (upval); types: a1: string
                    u2.push(
                        AppPage.TrustedContactsModal,
                        {
                            props = {userId = a1, source = Sources.FriendsLandingTrustedCandidates},
                        }
                    )
                end,
                {u2}
            ),
            onRowSelected = React.useCallback(
                function(a1)
                    -- Line: 44
                    -- upvalues: FFlagEnableSplitPane (upval), u2 (val), AppPage (upval), Constants (upval)
                    -- types: a1: string
                    (if not FFlagEnableSplitPane then u2.navigate else u2.push)(
                        AppPage.ProfilePlatform,
                        {
                            detail = a1,
                            extraProps = {source = Constants.FriendsLandingTrustedCandidatesSourceName},
                        }
                    )
                end,
                {u2}
            ),
            pageContext = EnumScreens.FriendsLanding,
            layoutOrder = a1.layoutOrder,
            refreshSignal = if not FFlagFriendsLandingRefreshKeepsFilter then nil else a1.refreshSignal,
        }
    )
end