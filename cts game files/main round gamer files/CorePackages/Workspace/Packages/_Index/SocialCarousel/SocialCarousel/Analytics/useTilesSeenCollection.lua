-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Analytics.useTilesSeenCollection
-- Decompile time: 9.80 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local React = require(Parent.React)
local Impressions = require(Parent.Impressions)
local SharedFlags = require(Parent.SharedFlags)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local getFriendStatusFromTileType = require(SocialCarousel.Analytics.getFriendStatusFromTileType)
local useSocialCarouselAnalytics = require(SocialCarousel.Analytics.useSocialCarouselAnalytics)
local Tile = (require(SocialCarousel.Common.Enums)).Tile
local buildUserSeenCollectionPayload = SocialLuaAnalytics.Analytics.buildUserSeenCollectionPayload
local useBatchedImpressions = Impressions.useBatchedImpressions
local FIntUserSeenCollectionBatchTimeMs = SharedFlags.FIntUserSeenCollectionBatchTimeMs
local FFlagLuaAppPYMKSendUserSeenCollection = SharedFlags.FFlagLuaAppPYMKSendUserSeenCollection
local FFlagLuaAppUserSeenCollectionUnifiedFields = SharedFlags.FFlagLuaAppUserSeenCollectionUnifiedFields
local FFlagShowRequestsInCarouselForAllUsers = SharedFlags.FFlagShowRequestsInCarouselForAllUsers

return function()
    -- Line: 46
    -- upvalues: useSocialCarouselAnalytics (val), FFlagLuaAppPYMKSendUserSeenCollection (val), React (val)
    -- upvalues: getFriendStatusFromTileType (val), Tile (val), buildUserSeenCollectionPayload (val)
    -- upvalues: useBatchedImpressions (val), FIntUserSeenCollectionBatchTimeMs (val)
    -- upvalues: FFlagShowRequestsInCarouselForAllUsers (val), FFlagLuaAppUserSeenCollectionUnifiedFields (val)
    local v1
    local u1 = useSocialCarouselAnalytics()

    if FFlagLuaAppPYMKSendUserSeenCollection then
        local v2 = React.useCallback(
            function(a1, a2, a3)
                -- Line: 51
                -- upvalues: getFriendStatusFromTileType (upval), Tile (upval)
                -- types: a1: string, a2: number, a3: table?
                local v1 = {userId = a1, index = a2}
                v1.presence = if not a3 then
                    "Offline"
                else
                    if not a3.presence then "Offline" else a3.presence.userPresenceType
                local v2 = getFriendStatusFromTileType
                v1.friendStatus = v2(a3 and a3.tileType).Name
                v1.recommendationContextType = if not a3 then
                    "None"
                else
                    if not a3.recommendationContextType then "None" else a3.recommendationContextType
                v1.recommendationRank = if not a3 then
                    -1
                else
                    if not a3.recommendationRank then -1 else a3.recommendationRank
                v1.isRecommendation = a3 and a3.tileType == Tile.Recommendation
                v1.universeId = if not a3 then
                    -1
                else
                    if not a3.presence then
                        -1
                    else
                        if not a3.presence.universeId then
                            -1
                        else
                            if a3.presence.universeId == "" then
                                -1
                            else
                                a3.presence.universeId

                return v1
            end,
            {}
        )
        local tilesSeenCollection = u1.tilesSeenCollection
        local v3 = {tilesSeenCollection}
        local v4 = React.useCallback(
            function(a1, a2)
                -- Line: 78
                -- upvalues: tilesSeenCollection (val), buildUserSeenCollectionPayload (upval)
                -- types: a1: table, a2: number
                if not tilesSeenCollection then
                    return
                end

                tilesSeenCollection(buildUserSeenCollectionPayload(a1, a2))
            end,
            v3
        )
        local u23 = useBatchedImpressions({
            batchTimeMs = FIntUserSeenCollectionBatchTimeMs,
            mapItem = v2,
            onFlush = if not tilesSeenCollection then nil else v4,
        })
        local useCallback_3 = React.useCallback
        v1 = {u23.addImpression}
        local u29 = useCallback_3(
            function(a1, a2, a3)
                -- Line: 91
                -- upvalues: FFlagShowRequestsInCarouselForAllUsers (upval), Tile (upval), u23 (val)
                -- types: a1: string, a2: number, a3: table?
                if FFlagShowRequestsInCarouselForAllUsers
                    and a3
                    and a3.tileType == Tile.FriendRequest
                    and not a3.presence then
                    return
                end

                u23.addImpression(a1, a2, a3)
            end,
            v1
        )

        return React.useMemo(
            function() -- Line: 103; upvalues: u29 (val)
                return {addTileToCollection = u29}
            end,
            {u29}
        )
    end

    local u39 = React.useRef({})
    local u43 = React.useRef(nil)
    local u47 = React.useRef({})
    local u51 = React.useRef({})
    local u55 = React.useRef(0)
    local v5 = {u1}
    local u61 = React.useCallback(
        function()
            -- Line: 117
            -- upvalues: u39 (val), u47 (val), u1 (val), u55 (val), FFlagLuaAppUserSeenCollectionUnifiedFields (upval)
            -- upvalues: buildUserSeenCollectionPayload (upval), u51 (val)
            local current = u39.current

            if #current == 0 then
                return
            end

            local v1 = {}
            local v2 = {}
            local v3 = {}
            local v4 = {}
            local v5 = {}
            local v6 = {}
            local v7 = {}
            local v8 = {}

            for i, j in current do
                if j and j.userId and j.index then
                    u47.current[j.userId] = true
                    table.insert(v1, (tostring(j.userId)))
                    table.insert(v2, (tostring(j.index)))
                    table.insert(v5, j.friendStatus)
                    table.insert(v7, (tostring(j.isRecommendation)))
                    table.insert(v3, (tostring(j.presence)))
                    table.insert(v8, (tostring(j.universeId)))
                    table.insert(v6, (tostring(j.recommendationContextType)))
                    table.insert(v4, (tostring(j.recommendationRank)))
                end
            end

            if u1.tilesSeenCollection then
                u55.current = u55.current + 1
                u1.tilesSeenCollection(
                    if not FFlagLuaAppUserSeenCollectionUnifiedFields then
                        {
                            userIds = table.concat(v1, ","),
                            absolutePositions = table.concat(v2, ","),
                            presences = table.concat(v3, ","),
                            recommendationRanks = table.concat(v4, ","),
                            friendStatuses = table.concat(v5, ","),
                            recommendationContextTypes = table.concat(v6, ","),
                            isRecommendations = table.concat(v7, ","),
                            universeIds = table.concat(v8, ","),
                            tileCount = #v1,
                            sessionEventCount = u55.current,
                        }
                    else
                        buildUserSeenCollectionPayload(current, u55.current)
                )
            end

            u39.current = {}
            u51.current = {}
        end,
        v5
    )
    local v6 = {u61}
    v1 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 176
            -- upvalues: u47 (val), u51 (val), FFlagShowRequestsInCarouselForAllUsers (upval), Tile (upval), u39 (val)
            -- upvalues: getFriendStatusFromTileType (upval), u43 (val), FIntUserSeenCollectionBatchTimeMs (upval)
            -- upvalues: u61 (val)
            -- types: a1: string, a2: number, a3: table?
            if a1 and a2 and not u47.current[a1] and not u51.current[a1] then
                if FFlagShowRequestsInCarouselForAllUsers
                    and a3
                    and a3.tileType == Tile.FriendRequest
                    and not a3.presence then
                    return
                end

                u51.current[a1] = true
                local current = u39.current
                local v1 = {userId = a1, index = a2}
                v1.presence = if not a3 then
                    "Offline"
                else
                    if not a3.presence then "Offline" else a3.presence.userPresenceType
                local v2 = getFriendStatusFromTileType
                v1.friendStatus = v2(a3 and a3.tileType).Name
                v1.recommendationContextType = if not a3 then
                    "None"
                else
                    if not a3.recommendationContextType then "None" else a3.recommendationContextType
                v1.recommendationRank = if not a3 then
                    -1
                else
                    if not a3.recommendationRank then -1 else a3.recommendationRank
                v1.isRecommendation = a3 and a3.tileType == Tile.Recommendation
                v1.universeId = if not a3 then
                    -1
                else
                    if not a3.presence then
                        -1
                    else
                        if not a3.presence.universeId then
                            -1
                        else
                            if a3.presence.universeId == "" then
                                -1
                            else
                                a3.presence.universeId

                table.insert(current, v1)

                if u43.current then
                    pcall(task.cancel, u43.current)
                end

                u43.current = task.delay(FIntUserSeenCollectionBatchTimeMs * 0.001, u61)
            end
        end,
        v6
    )

    React.useEffect(
        function() -- Line: 222; upvalues: u43 (val), u61 (val)
            return function() -- Line: 223; upvalues: u43 (upval), u61 (upval)
                if u43.current then
                    pcall(task.cancel, u43.current)
                end

                u43.current = nil
                u61()
            end
        end,
        {}
    )

    return {addTileToCollection = v1}
end