-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Analytics.useSocialCarouselAnalytics
-- Decompile time: 9.49 ms

local HttpService = game:GetService("HttpService")
local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local UIBlox = require(Parent.UIBlox)
local useSocialCarouselContext = require(SocialCarousel.Contexts.useSocialCarouselContext)
local initializeSocialCarouselAnalytics = require(SocialCarousel.Analytics.initializeSocialCarouselAnalytics)
local EventNames = require(SocialCarousel.Analytics.EventNames)
local getFriendStatusFromTileType = require(SocialCarousel.Analytics.getFriendStatusFromTileType)

require(SocialCarousel.Common.Types)

local RetrievalStatus = UIBlox.App.Loading.Enum.RetrievalStatus
local FFlagSocialCarouselEnableUserSeenEvents = (require(SocialCarousel.Flags)).FFlagSocialCarouselEnableUserSeenEvents
local FFlagSocialCarouselLogNewFriendRequestsBadge = require(SocialCarousel.Flags.FFlagSocialCarouselLogNewFriendRequestsBadge)
local FFlagSocialCarouselShareQREnabled = SharedFlags.FFlagSocialCarouselShareQREnabled
local FFlagLuaAppUserSeenCollectionUnifiedFields = SharedFlags.FFlagLuaAppUserSeenCollectionUnifiedFields
local FFlagSocialCarouselInGamePlayIcon = SharedFlags.FFlagSocialCarouselInGamePlayIcon
local repeatValue = SocialLuaAnalytics.Analytics.Formatters.repeatValue

return function()
    -- Line: 28
    -- upvalues: useSocialCarouselContext (val), React (val), initializeSocialCarouselAnalytics (val), EventNames (val)
    -- upvalues: getFriendStatusFromTileType (val), HttpService (val), FFlagSocialCarouselInGamePlayIcon (val)
    -- upvalues: FFlagSocialCarouselEnableUserSeenEvents (val), FFlagLuaAppUserSeenCollectionUnifiedFields (val)
    -- upvalues: repeatValue (val), FFlagSocialCarouselShareQREnabled (val)
    -- upvalues: FFlagSocialCarouselLogNewFriendRequestsBadge (val), RetrievalStatus (val)
    local v1, v2, v3
    local u1 = useSocialCarouselContext()
    local useMemo = React.useMemo
    local v4 = {u1.sortAnalyticsData}
    local u7 = useMemo(
        function() -- Line: 31; upvalues: u1 (val), initializeSocialCarouselAnalytics (upval)
            local sortAnalyticsData = u1.sortAnalyticsData
            local v1 = initializeSocialCarouselAnalytics
            local v2 = {}
            local v3 = {
                rowNumber = 1,
                sortIndex = sortAnalyticsData and sortAnalyticsData.sortIndex or nil,
            }
            v3.sortId = sortAnalyticsData and sortAnalyticsData.sortId or nil
            v3.appPage = sortAnalyticsData and sortAnalyticsData.appPage or nil
            v3.feedRowNumber = sortAnalyticsData and sortAnalyticsData.startRow or nil
            v2.infoForAllEvents = v3

            return v1(v2)
        end,
        v4
    )
    local u9 = u1.source or ""
    local v5 = {u9, u7}
    v4 = React.useCallback(
        function(a1, a2)
            -- Line: 52
            -- upvalues: u7 (val), EventNames (upval), getFriendStatusFromTileType (upval), u9 (val)
            -- upvalues: HttpService (upval), FFlagSocialCarouselInGamePlayIcon (upval)
            u7.fireAnalyticsEvent(
                EventNames.UserPressed,
                {
                    presence = if not a1.presence then "Offline" else a1.presence.userPresenceType,
                    absolutePosition = a2.absolutePosition,
                    positionInRow = a2.absolutePosition,
                    friendId = a1.id,
                    friendStatus = getFriendStatusFromTileType(a1.tileType),
                    recommendationContextType = a1.contextType,
                    recommendationRank = a1.rank,
                    isRecommendation = not not a1.contextType,
                    universeId = if not a1.presence then nil else a1.presence.universeId,
                    source = u9,
                    interactionUuid = HttpService:GenerateGUID(false),
                    tileClickTarget = if not FFlagSocialCarouselInGamePlayIcon then nil else a2.tileClickTarget,
                }
            )
        end,
        v5
    )

    if not FFlagSocialCarouselEnableUserSeenEvents then
        v1 = nil
    else
        v2 = {u9}
        v1 = React.useCallback(
            function(a1, a2)
                -- Line: 75
                -- upvalues: u7 (val), EventNames (upval), getFriendStatusFromTileType (upval), u9 (val)
                u7.fireAnalyticsEvent(
                    EventNames.UserSeen,
                    {
                        userId = a1.id,
                        presence = if not a1.presence then "Offline" else a1.presence.userPresenceType,
                        absolutePosition = a2.absolutePosition,
                        friendStatus = getFriendStatusFromTileType(a1.tileType),
                        recommendationContextType = a1.contextType,
                        recommendationRank = if not a1.contextType then nil else a1.rank,
                        isRecommendation = not not a1.contextType,
                        source = u9,
                        universeId = if not a1.presence then nil else a1.presence.universeId,
                    }
                )
            end,
            v2
        )
    end

    local useCallback_3 = React.useCallback
    local v6 = {u9, u7, u1.sortAnalyticsData, u1.tiles}
    v5 = useCallback_3(
        function(a1)
            -- Line: 91
            -- upvalues: FFlagLuaAppUserSeenCollectionUnifiedFields (upval), u1 (val), u7 (val), EventNames (upval)
            -- upvalues: u9 (val), HttpService (upval), repeatValue (upval)
            -- types: a1: table
            local sortAnalyticsData = if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                u1.sortAnalyticsData
            local startRow = if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                if not sortAnalyticsData then nil else sortAnalyticsData.startRow
            local fireAnalyticsEvent = u7.fireAnalyticsEvent
            local TilesSeenCollection = EventNames.TilesSeenCollection
            local v1 = {
                userId = a1.userIds,
                absolutePosition = a1.absolutePositions,
                presence = a1.presences,
                recommendationRank = a1.recommendationRanks,
                friendStatus = a1.friendStatuses,
                recommendationContextType = a1.recommendationContextTypes,
                isRecommendation = a1.isRecommendations,
                universeId = a1.universeIds,
                tileCount = a1.tileCount,
                source = u9,
                sessionEventCount = a1.sessionEventCount,
            }
            v1.contentType = if not FFlagLuaAppUserSeenCollectionUnifiedFields then nil else a1.contentType
            v1.interactionUuid = if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                HttpService:GenerateGUID(false)
            v1.collectionId = if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                if not sortAnalyticsData then nil else sortAnalyticsData.sortId
            v1.collectionPosition = if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                if not sortAnalyticsData then nil else sortAnalyticsData.sortIndex
            v1.positionsInRow = if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                a1.absolutePositions
            v1.rowNumbers = if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                repeatValue(1, a1.tileCount)
            v1.feedRowNumbers = if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                if not startRow then nil else repeatValue(startRow, a1.tileCount)
            v1.totalNumberOfItems = if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                #u1.tiles

            fireAnalyticsEvent(TilesSeenCollection, v1)
        end,
        v6
    )
    local v7 = {u9, u7}
    v2 = React.useCallback(
        function(a1) -- Line: 155; upvalues: u7 (val), EventNames (upval), u9 (val); types: a1: number
            u7.fireAnalyticsEvent(
                EventNames.StartSquadPressed,
                {absolutePosition = a1, source = u9}
            )
        end,
        v7
    )

    if not FFlagSocialCarouselShareQREnabled then
        v6 = nil
    else
        v3 = {u9, u7}
        v6 = React.useCallback(
            function(a1) -- Line: 169; upvalues: u7 (val), EventNames (upval), u9 (val); types: a1: number
                u7.fireAnalyticsEvent(
                    EventNames.ShareQRPressed,
                    {absolutePosition = a1, source = u9}
                )
            end,
            v3
        )
    end

    local useCallback_6 = React.useCallback
    local v8 = {u1.friendCount, u1.recommendationCount, u1.friendRequestCount, u9, u7}
    v7 = useCallback_6(
        function(a1)
            -- Line: 183
            -- upvalues: u7 (val), EventNames (upval), u1 (val), u9 (val), HttpService (upval)
            -- types: a1: number
            u7.fireAnalyticsEvent(
                EventNames.ViewAddFriends,
                {
                    friendCount = u1.friendCount,
                    absolutePosition = a1,
                    positionInRow = a1,
                    recommendationCount = u1.recommendationCount,
                    requestCount = u1.friendRequestCount,
                    source = u9,
                    interactionUuid = HttpService:GenerateGUID(false),
                }
            )
        end,
        v8
    )

    if not FFlagSocialCarouselLogNewFriendRequestsBadge then
        v3 = nil
    else
        local v9 = {u9, u7}
        v3 = React.useCallback(
            function(a1) -- Line: 204; upvalues: u7 (val), EventNames (upval), u9 (val); types: a1: table
                u7.fireAnalyticsEvent(
                    EventNames.AddFriendsTileSeen,
                    {
                        newRequestCount = a1.newRequestCount,
                        previousCount = a1.previousCount,
                        trigger = a1.trigger,
                        badgeEnabled = a1.badgeEnabled,
                        badgeShown = a1.badgeShown,
                        badgeCapped = a1.badgeCapped,
                        absolutePosition = a1.absolutePosition,
                        source = u9,
                    }
                )
            end,
            v9
        )
    end

    local useCallback_8 = React.useCallback
    local v10 = {u1.friendCount, u1.recommendationCount, u9, u7}
    local v11 = {u9, u7}

    return {
        userPressed = v4,
        userSeen = if not FFlagSocialCarouselEnableUserSeenEvents then nil else v1,
        tilesSeenCollection = v5,
        addFriendsPressed = v7,
        addFriendsTileSeen = if not FFlagSocialCarouselLogNewFriendRequestsBadge then nil else v3,
        friendsHeaderPressed = useCallback_8(
            function() -- Line: 227; upvalues: u7 (val), EventNames (upval), u1 (val), u9 (val)
                u7.fireAnalyticsEvent(
                    EventNames.ViewAllFriends,
                    {
                        friendCount = u1.friendCount,
                        recommendationCount = u1.recommendationCount,
                        source = u9,
                    }
                )
            end,
            v10
        ),
        reportLoadingEvent = React.useCallback(
            function(a1, a2)
                -- Line: 243
                -- upvalues: u7 (val), EventNames (upval), RetrievalStatus (upval), u9 (val)
                -- types: a1: string, a2: number
                local v1 = if not a2 then
                    0
                else
                    if typeof(a2) ~= "number" then 0 else if not (a2 < 0) then a2 else 0
                u7.fireAnalyticsEvent(
                    EventNames.FriendsCarouselUILoadingTime,
                    {
                        loadingTime = v1,
                        fetch = a1,
                        status = RetrievalStatus.Done.rawValue(),
                        source = u9,
                    }
                )
            end,
            v11
        ),
        startSquadPressed = v2,
        shareQRPressed = if not FFlagSocialCarouselShareQREnabled then nil else v6,
    }
end