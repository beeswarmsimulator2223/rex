-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Analytics.useUserSeenCollectionEvent
-- Decompile time: 7.75 ms

local HttpService = game:GetService("HttpService")
local Parent = script.Parent.Parent
local Constants = require(Parent.Common.Constants)
local dependencies = require(Parent.dependencies)
local Parent_2 = Parent.Parent
local React = dependencies.React
local useSelector = dependencies.Hooks.useSelector
local getDeepValue = dependencies.SocialLibraries.Dictionary.getDeepValue
local formatRecommendationContextType = dependencies.SocialLuaAnalytics.Analytics.Formatters.formatRecommendationContextType
local buildUserSeenCollectionPayload = dependencies.SocialLuaAnalytics.Analytics.buildUserSeenCollectionPayload
local repeatValue = dependencies.SocialLuaAnalytics.Analytics.Formatters.repeatValue
local DataHydration = require(Parent_2.DataHydration)
local Impressions = require(Parent_2.Impressions)
local SharedFlags = require(Parent_2.SharedFlags)
local EventNames = require(script.Parent.EventNames)
local getFriendStatus = require(script.Parent.getFriendStatus)
local useBatchedImpressions = Impressions.useBatchedImpressions
local FFlagMigrateFriendshipStatusesPYMK = require(Parent.Flags.FFlagMigrateFriendshipStatusesPYMK)
local FIntUserSeenCollectionBatchTimeMs = SharedFlags.FIntUserSeenCollectionBatchTimeMs
local FFlagLuaAppUserSeenCollectionUnifiedFields = SharedFlags.FFlagLuaAppUserSeenCollectionUnifiedFields
local FFlagLuaAppEnableSduiHomePage = SharedFlags.FFlagLuaAppEnableSduiHomePage
local FFlagPYMKCarouselStableSelectors = require(Parent.Flags.FFlagPYMKCarouselStableSelectors)
local FFlagPymkCarouselExtendProps = SharedFlags.FFlagPymkCarouselExtendProps
local u67 = table.freeze({})
local u71 = DataHydration.Presence.PresenceStore.get()
local u76 = if not FFlagMigrateFriendshipStatusesPYMK then
    nil
else
    DataHydration.Friends.FriendsStore.get()

local function getHydratedFriendshipStatus(a1) -- Line: 64; upvalues: u76 (val); types: a1: string
    local v1 = u76.GetFriendshipStatus(
        a1,
        {skipFetch = true}
    )

    if v1 then
        return (v1.data(false))
    end

    return nil
end

return function(a1, a2)
    -- Line: 76
    -- upvalues: FFlagMigrateFriendshipStatusesPYMK (val), useSelector (val), getDeepValue (val), Constants (val)
    -- upvalues: FFlagPYMKCarouselStableSelectors (val), u67 (val), FFlagLuaAppEnableSduiHomePage (val), React (val)
    -- upvalues: buildUserSeenCollectionPayload (val), EventNames (val)
    -- upvalues: FFlagLuaAppUserSeenCollectionUnifiedFields (val), HttpService (val), repeatValue (val), u71 (val)
    -- upvalues: getFriendStatus (val), u76 (val), FFlagPymkCarouselExtendProps (val)
    -- upvalues: formatRecommendationContextType (val), useBatchedImpressions (val)
    -- upvalues: FIntUserSeenCollectionBatchTimeMs (val)
    -- types: a1: function, a2: table?
    local u7 = nil

    if not FFlagMigrateFriendshipStatusesPYMK then
        u7 = useSelector(function(a1)
            -- Line: 82
            -- upvalues: getDeepValue (upval), Constants (upval), FFlagPYMKCarouselStableSelectors (upval), u67 (upval)
            local v1 = getDeepValue(a1, string.format("%s.Friends.friendshipStatus", Constants.RODUX_KEY))

            if not v1 then
                if FFlagPYMKCarouselStableSelectors then
                    return u67
                end

                v1 = {}
            end

            return v1
        end)
    end

    local u13 = nil

    if not FFlagLuaAppEnableSduiHomePage then
        u13 = useSelector(function(a1)
            -- Line: 89
            -- upvalues: getDeepValue (upval), Constants (upval), FFlagPYMKCarouselStableSelectors (upval), u67 (upval)
            local v1 = getDeepValue(a1, string.format("%s.Friends.recommendations.hasIncomingFriendRequest", Constants.RODUX_KEY))

            if not v1 then
                if FFlagPYMKCarouselStableSelectors then
                    return u67
                end

                v1 = {}
            end

            return v1
        end)
    end

    local v1 = React.useCallback(
        function(a1_2, a2_2)
            -- Line: 98
            -- upvalues: buildUserSeenCollectionPayload (upval), a1 (val), EventNames (upval)
            -- upvalues: FFlagLuaAppUserSeenCollectionUnifiedFields (upval), HttpService (upval), a2 (val)
            -- upvalues: repeatValue (upval)
            -- types: a1_2: table, a2_2: number
            local v1 = buildUserSeenCollectionPayload(a1_2, a2_2)
            local UserSeenCollection = EventNames.UserSeenCollection
            local v2 = {
                userId = v1.userIds,
                absolutePosition = v1.absolutePositions,
                presence = v1.presences,
                recommendationRank = v1.recommendationRanks,
                friendStatus = v1.friendStatuses,
                recommendationContextType = v1.recommendationContextTypes,
                isRecommendation = v1.isRecommendations,
                universeId = v1.universeIds,
                tileCount = v1.tileCount,
                sessionEventCount = v1.sessionEventCount,
            }
            v2.contentType = if not FFlagLuaAppUserSeenCollectionUnifiedFields then nil else v1.contentType
            v2.interactionUuid = if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                HttpService:GenerateGUID(false)
            v2.collectionId = if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                if not a2 then nil else a2.collectionId
            v2.collectionPosition = if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                if not a2 then nil else a2.collectionPosition
            v2.positionsInRow = if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                v1.absolutePositions
            v2.rowNumbers = if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                repeatValue(1, v1.tileCount)
            v2.feedRowNumbers = if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                if not a2 then
                    nil
                else
                    if not a2.feedRowNumber then
                        nil
                    else
                        repeatValue(a2.feedRowNumber, v1.tileCount)
            v2.totalNumberOfItems = if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                if not a2 then nil else a2.totalNumberOfItems

            a1(UserSeenCollection, v2)
        end,
        {
            a1,
            if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                if not a2 then nil else a2.collectionId,
            if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                if not a2 then nil else a2.collectionPosition,
            if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                if not a2 then nil else a2.feedRowNumber,
            if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                nil
            else
                if not a2 then nil else a2.totalNumberOfItems,
        }
    )
    local v2 = {if FFlagMigrateFriendshipStatusesPYMK then nil else u7, u13}
    local u127 = useBatchedImpressions({
        batchTimeMs = FIntUserSeenCollectionBatchTimeMs,
        mapItem = React.useCallback(
            function(a1, a2, a3)
                -- Line: 145
                -- upvalues: u71 (upval), getFriendStatus (upval), FFlagMigrateFriendshipStatusesPYMK (upval)
                -- upvalues: u76 (upval), u7 (ref), FFlagPymkCarouselExtendProps (upval)
                -- upvalues: FFlagLuaAppEnableSduiHomePage (upval), u13 (ref), formatRecommendationContextType (upval)
                -- types: a1: string, a2: number, a3: table?
                if a3 and not a3.isButtonTile and not a3.isTooltip then
                    local v1
                    local v2 = u71.GetPresenceByUserId(
                        tostring(a1),
                        {skipFetch = true}
                    ).data(false)
                        or {}
                    local universeId_2 = if v2.universeId == nil then
                        -1
                    else
                        if tostring(v2.universeId) == "" then -1 else v2.universeId
                    local v3 = {
                        isRecommendation = true,
                        userId = a1,
                        index = a3.absolutePosition or a2,
                        presence = v2.userPresenceType or "Offline",
                    }
                    local v4 = getFriendStatus

                    if not FFlagMigrateFriendshipStatusesPYMK then
                        v1 = u7[a1]
                    else
                        local v5 = u76.GetFriendshipStatus(
                            a1,
                            {skipFetch = true}
                        )
                        v1 = if not v5 then nil else v5.data(false)
                    end

                    v3.friendStatus = v4(v1, if not FFlagPymkCarouselExtendProps then if not FFlagLuaAppEnableSduiHomePage then u13[a1] else a3.hasIncomingFriendRequest else if FFlagLuaAppEnableSduiHomePage then a3.hasIncomingFriendRequest else if a3.hasIncomingFriendRequest == nil then u13[a1] else a3.hasIncomingFriendRequest)
                    v3.recommendationContextType = if not a3.recommendationContextType then
                        "None"
                    else
                        formatRecommendationContextType(a3.recommendationContextType)
                    v3.recommendationRank = a3.recommendationRank or -1
                    v3.universeId = universeId_2

                    return v3
                end

                return nil
            end,
            v2
        ),
        onFlush = v1,
    })

    return (React.useMemo(
        function() -- Line: 192; upvalues: u127 (val)
            return {addTileToCollection = u127.addImpression}
        end,
        {u127.addImpression}
    ))
end