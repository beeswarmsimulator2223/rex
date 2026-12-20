-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Hooks.useAddFriendsTileSeenImpression
-- Decompile time: 12.30 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local React = require(Parent.React)
local Navigation = require(Parent.Navigation)
local RoactAppExperiment = require(Parent.RoactAppExperiment)
local useSignalState = require(Parent.SignalsReact).useSignalState
local UnseenRequestsStore = (require(Parent.DataHydration.FriendsRequests)).UnseenRequestsStore
local useNavigationFocus = Navigation.useNavigationFocus
local useSocialCarouselAnalytics = require(SocialCarousel.Analytics.useSocialCarouselAnalytics)
local getBadgeAnalyticsFields = require(SocialCarousel.Analytics.getBadgeAnalyticsFields)
local FStringNewFriendRequestsBadgeLayer = require(Parent.SharedFlags).FStringNewFriendRequestsBadgeLayer
local FFlagSocialCarouselEnableNewFriendRequestsBadgeForAll = require(SocialCarousel.Flags.FFlagSocialCarouselEnableNewFriendRequestsBadgeForAll)

return function(a1)
    -- Line: 25
    -- upvalues: useSocialCarouselAnalytics (val), useNavigationFocus (val), React (val)
    -- upvalues: FFlagSocialCarouselEnableNewFriendRequestsBadgeForAll (val), RoactAppExperiment (val)
    -- upvalues: FStringNewFriendRequestsBadgeLayer (val), UnseenRequestsStore (val), useSignalState (val)
    -- upvalues: getBadgeAnalyticsFields (val)
    -- types: a1: number?
    local addFriendsTileSeen = useSocialCarouselAnalytics().addFriendsTileSeen
    local u5 = useNavigationFocus()
    local u9 = React.useRef(nil)
    local u13 = React.useRef(nil)
    local u23 = if not FFlagSocialCarouselEnableNewFriendRequestsBadgeForAll then
        RoactAppExperiment.useUserExperiment(
            {FStringNewFriendRequestsBadgeLayer},
            function(a1) -- Line: 38; upvalues: FStringNewFriendRequestsBadgeLayer (upval)
                local v1 = a1[FStringNewFriendRequestsBadgeLayer] or {}
                return v1.showNewFriendRequestsBadge == true
            end
        )
    else
        true
    local v1 = React.useMemo(
        function() -- Line: 44; upvalues: UnseenRequestsStore (upval)
            return UnseenRequestsStore.get().getUnseenRequestCount()
        end,
        {}
    )
    local v2 = useSignalState(v1.data)
    local u36 = useSignalState(v1.status) == "Ready"
    local u38 = v2 or 0
    local v3 = {a1, u5, u38, u23, u36, addFriendsTileSeen}

    React.useEffect(
        function()
            -- Line: 54
            -- upvalues: u36 (val), a1 (val), getBadgeAnalyticsFields (upval), u38 (val), u23 (ref), u9 (val), u13 (val)
            -- upvalues: u5 (val), addFriendsTileSeen (val)
            if u36 and a1 ~= nil then
                local v1 = getBadgeAnalyticsFields(u38, u23)
                local current = u9.current

                if current == u38 and u13.current == v1.badgeShown then
                    return
                end

                if not u5 or not addFriendsTileSeen then
                    return
                end

                addFriendsTileSeen({
                    newRequestCount = v1.newRequestCount,
                    previousCount = current,
                    trigger = if current ~= nil then "valueChanged" else "initial",
                    badgeEnabled = v1.badgeEnabled,
                    badgeShown = v1.badgeShown,
                    badgeCapped = v1.badgeCapped,
                    absolutePosition = a1,
                })

                u9.current = u38
                u13.current = v1.badgeShown
            end
        end,
        v3
    )
end