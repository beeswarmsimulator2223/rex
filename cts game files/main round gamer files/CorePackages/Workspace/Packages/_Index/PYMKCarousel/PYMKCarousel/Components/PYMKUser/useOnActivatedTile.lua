-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Components.PYMKUser.useOnActivatedTile
-- Decompile time: 4.75 ms

local HttpService = game:GetService("HttpService")
local Parent = script.Parent.Parent.Parent
local dependencies = require(Parent.dependencies)
local Parent_2 = Parent.Parent
local React = dependencies.React
local Constants = require(Parent.Common.Constants)
local SocialCommon = require(Parent_2.SocialCommon)

require(Parent_2.UserList)

local RecommendationContextType = dependencies.RoduxFriends.Enums.RecommendationContextType
local getRecommendationContextualInfoType = SocialCommon.Utils.getRecommendationContextualInfoType
local Analytics = require(Parent.Analytics)
local getFriendStatus = require(Parent.Analytics.getFriendStatus)
local EventNames = Analytics.EventNames

require(Parent.Analytics.AnalyticsTypes)

local FFlagPymkCarouselExtendProps = require(Parent_2.SharedFlags).FFlagPymkCarouselExtendProps
local FFlagPYMKViewProfileAfterAccept = require(Parent.Flags.FFlagPYMKViewProfileAfterAccept)
local useGetFriendshipStatus = (require(Parent_2.FriendsHydrationReact)).useGetFriendshipStatus
local u53 = {skipFetch = true}

return function(a1)
    -- Line: 51
    -- upvalues: FFlagPYMKViewProfileAfterAccept (val), useGetFriendshipStatus (val), u53 (val), React (val)
    -- upvalues: FFlagPymkCarouselExtendProps (val), Constants (val), getRecommendationContextualInfoType (val)
    -- upvalues: RecommendationContextType (val), EventNames (val), getFriendStatus (val), HttpService (val)
    -- types: a1: table
    local friendshipStatus = a1.friendshipStatus

    if FFlagPYMKViewProfileAfterAccept then
        friendshipStatus = useGetFriendshipStatus(a1.userId, u53)
    end

    local useMemo = React.useMemo
    local v1 = {a1.recommendation.mutualFriendsCount, a1.recommendation.mutualFriendsList}
    local u17 = useMemo(
        function() -- Line: 58; upvalues: a1 (val)
            if a1.recommendation.mutualFriendsCount then
                return a1.recommendation.mutualFriendsCount
            end

            if a1.recommendation.mutualFriendsList then
                return #a1.recommendation.mutualFriendsList
            end

            return nil
        end,
        v1
    )
    local useCallback = React.useCallback
    local v2 = {}
    local openProfilePeekView = a1.openProfilePeekView
    local userId = a1.userId
    local absolutePosition = a1.absolutePosition
    local recommendationSessionId = a1.recommendationSessionId
    local recommendation = a1.recommendation
    local analyticsSurface = if not FFlagPymkCarouselExtendProps then nil else a1.analyticsSurface
    v2[1] = openProfilePeekView
    v2[2] = userId
    v2[3] = absolutePosition
    v2[4] = u17
    v2[5] = recommendationSessionId
    v2[6] = recommendation
    v2[7] = analyticsSurface
    local u41 = useCallback(
        function()
            -- Line: 71
            -- upvalues: a1 (val), FFlagPymkCarouselExtendProps (upval), Constants (upval), u17 (val)
            -- upvalues: getRecommendationContextualInfoType (upval), RecommendationContextType (upval)
            local openProfilePeekView = a1.openProfilePeekView
            local userId = a1.userId
            local v1 = {isRecommendation = true, absolutePosition = a1.absolutePosition}
            local source = if not FFlagPymkCarouselExtendProps then
                Constants.HomepagePYMKCarouselSourceName
            else
                if not a1.analyticsSurface then
                    Constants.HomepagePYMKCarouselSourceName
                else
                    a1.analyticsSurface.source
            v1.source = source
            v1.mutualFriendsCount = u17
            v1.recommendationSessionId = a1.recommendationSessionId
            v1.recommendationRank = a1.recommendation.rank
            local v2 = a1.recommendation.contextType
                and a1.recommendation.contextType.rawValue()
                or nil
            v1.recommendationContextType = v2
            v1.contextualInfoType = getRecommendationContextualInfoType(a1.recommendation)

            if a1.recommendation.contextType ~= RecommendationContextType.Contacts then
                v2 = nil
            else
                v2 = {contactId = a1.userId}
                v2.avatarImageUrl = if not a1.recommendation.thumbnailEntities then
                    nil
                else
                    a1.recommendation.thumbnailEntities.avatarImageUrl
                v2.contactName = a1.recommendation.entityDisplayName
            end

            v1.contactProps = v2
            v1.profileType = if a1.recommendation.contextType
                ~= RecommendationContextType.Contacts then
                nil
            else
                "FromContacts"

            openProfilePeekView(userId, v1)
        end,
        v2
    )

    return (React.useCallback(
        function()
            -- Line: 116
            -- upvalues: u41 (val), a1 (val), EventNames (upval), getFriendStatus (upval), friendshipStatus (ref)
            -- upvalues: RecommendationContextType (upval), HttpService (upval)
            u41()

            a1.fireAnalyticsEvent(
                EventNames.UserPressed,
                {
                    recommendationId = a1.userId,
                    friendStatus = getFriendStatus(friendshipStatus, a1.recommendation.hasIncomingFriendRequest),
                    recommendationContextType = a1.recommendation.contextType,
                    recommendationRank = a1.recommendation.rank,
                    absolutePosition = a1.absolutePosition,
                    positionInRow = a1.absolutePosition,
                    contactId = if a1.recommendation.contextType ~= RecommendationContextType.Contacts then
                        nil
                    else
                        a1.userId,
                    presence = a1.userPresenceType,
                    interactionUuid = HttpService:GenerateGUID(false),
                }
            )
        end,
        {
            u41,
            a1.fireAnalyticsEvent,
            a1.userId,
            friendshipStatus,
            a1.absolutePosition,
            a1.userPresenceType,
            a1.recommendation.hasIncomingFriendRequest,
            a1.recommendation.contextType,
            a1.recommendation.rank,
        }
    ))
end