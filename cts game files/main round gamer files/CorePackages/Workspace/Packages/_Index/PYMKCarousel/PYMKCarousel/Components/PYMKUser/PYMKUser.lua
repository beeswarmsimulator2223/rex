-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Components.PYMKUser.PYMKUser
-- Decompile time: 4.02 ms

local Parent = script.Parent.Parent.Parent
local dependencies = require(Parent.dependencies)
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local ImpressionsTagUtility = require(Parent_2.Impressions).ImpressionsTagUtility
local RoduxFriends = dependencies.RoduxFriends
local useSelector = dependencies.Hooks.useSelector
local getDeepValue = dependencies.SocialLibraries.Dictionary.getDeepValue
local usePrimaryCta = require(Parent.Components.PYMKUser.usePrimaryCta)
local useContextualInfo = require(Parent.Components.PYMKUser.useContextualInfo)
local useUserPresence = require(Parent.Components.PYMKUser.useUserPresence)
local useOnActivatedTile = require(Parent.Components.PYMKUser.useOnActivatedTile)

require(Parent.Common.DirectRecommendationTypes)
require(Parent.Analytics.AnalyticsTypes)

local FFlagPYMKViewProfileAfterAccept = require(Parent.Flags.FFlagPYMKViewProfileAfterAccept)
local FFlagLuaAppEnableSduiHomePage = require(Parent_2.SharedFlags).FFlagLuaAppEnableSduiHomePage
local FFlagPymkCarouselExtendProps = require(Parent_2.SharedFlags).FFlagPymkCarouselExtendProps
local FFlagProfilePlatformSeededPymk = require(Parent_2.SharedFlags).FFlagProfilePlatformSeededPymk

require(Parent_2.UserList)

return function(a1)
    -- Line: 49
    -- upvalues: React (val), ImpressionsTagUtility (val), FFlagLuaAppEnableSduiHomePage (val), useSelector (val)
    -- upvalues: FFlagPymkCarouselExtendProps (val), getDeepValue (val), RoduxFriends (val), useContextualInfo (val)
    -- upvalues: FFlagProfilePlatformSeededPymk (val), useUserPresence (val), useOnActivatedTile (val)
    -- upvalues: usePrimaryCta (val), FFlagPYMKViewProfileAfterAccept (val)
    -- types: a1: table
    local hasIncomingFriendRequest, recommendation_2
    local u4 = tostring(a1.entity.id)
    local u8 = React.useRef(nil)
    local useEffect = React.useEffect
    local v1 = {a1.impressionsTag, a1.absolutePosition}

    useEffect(
        function() -- Line: 53; upvalues: ImpressionsTagUtility (upval), u8 (val), a1 (val)
            ImpressionsTagUtility.AddTag(u8, a1.impressionsTag, a1.absolutePosition)
            return function() -- Line: 55; upvalues: ImpressionsTagUtility (upval), u8 (upval), a1 (upval)
                ImpressionsTagUtility.RemoveTag(u8, a1.impressionsTag, a1.absolutePosition)
            end
        end,
        v1
    )

    local u21 = nil

    if not FFlagLuaAppEnableSduiHomePage then
        u21 = useSelector(function(a1) -- Line: 62
            return (tostring(a1.LocalUserId))
        end)
    end

    if FFlagLuaAppEnableSduiHomePage then
        hasIncomingFriendRequest = if not a1.recommendation then
            nil
        else
            a1.recommendation.hasIncomingFriendRequest
        recommendation_2 = a1.recommendation or {}
    elseif not FFlagPymkCarouselExtendProps then
        hasIncomingFriendRequest = useSelector(function(a1) -- Line: 90; upvalues: getDeepValue (upval), u4 (val)
            return getDeepValue(a1, string.format("PYMKCarousel.Friends.recommendations.hasIncomingFriendRequest.%s", u4))
        end)
        recommendation_2 = useSelector(function(a1) -- Line: 96; upvalues: RoduxFriends (upval), u21 (ref), u4 (val)
            return (RoduxFriends.Selectors.selectRecommendationsForUserId(a1)(u21))[u4] or {}
        end)
    else
        hasIncomingFriendRequest = useSelector(function(a1) -- Line: 75; upvalues: getDeepValue (upval), u4 (val)
            return getDeepValue(a1, string.format("PYMKCarousel.Friends.recommendations.hasIncomingFriendRequest.%s", u4))
        end)
        recommendation_2 = useSelector(function(a1) -- Line: 81; upvalues: RoduxFriends (upval), u21 (ref), u4 (val)
            return (RoduxFriends.Selectors.selectRecommendationsForUserId(a1)(u21))[u4] or {}
        end)

        if a1.recommendation then
            hasIncomingFriendRequest = a1.recommendation.hasIncomingFriendRequest
            recommendation_2 = a1.recommendation
        end
    end

    local v2 = useSelector(function(a1) -- Line: 101; upvalues: RoduxFriends (upval), u4 (val)
        return (RoduxFriends.Selectors.selectFriendshipStatusesByUserIds(a1)({userId = u4}))[u4]
            or nil
    end)
    local v3 = useContextualInfo({
        recommendation = recommendation_2,
        hasIncomingFriendRequest = hasIncomingFriendRequest,
        seedUserDisplayName = if not FFlagProfilePlatformSeededPymk then nil else a1.seedUserDisplayName,
    })
    local v4 = {subtitle = false, contextualInfo = recommendation_2.contextType == nil}
    local v5 = useUserPresence({
        userId = u4,
        entityType = a1.entity.type,
        forceFetchUserPresence = a1.forceFetchUserPresence,
    })
    local v6 = useOnActivatedTile({
        userId = u4,
        openProfilePeekView = a1.openProfilePeekView,
        absolutePosition = a1.absolutePosition,
        recommendation = recommendation_2,
        recommendationSessionId = a1.recommendationSessionId,
        fireAnalyticsEvent = a1.fireAnalyticsEvent,
        friendshipStatus = v2,
        userPresenceType = v5,
        analyticsSurface = if not FFlagPymkCarouselExtendProps then nil else a1.analyticsSurface,
    })
    local v7 = {
        entityId = u4,
        showToast = a1.showToast,
        fireAnalyticsEvent = a1.fireAnalyticsEvent,
        absolutePosition = a1.absolutePosition,
        entityType = a1.entity.type,
    }
    v7.onViewProfile = if not FFlagPYMKViewProfileAfterAccept then nil else v6
    v7.recommendation = if FFlagPymkCarouselExtendProps then
        a1.recommendation
    else
        if not FFlagLuaAppEnableSduiHomePage then nil else a1.recommendation
    v7 = a1.createRow({
        primaryCta = usePrimaryCta(v7),
        contextualInfo = v3,
        loadingState = v4,
        presence = v5,
        onRowActivated = v6,
    })

    if v7 then
        return (React.cloneElement(
            v7,
            {ref = u8}
        ))
    end

    return nil
end