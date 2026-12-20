-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.useGameSortAnalytics
-- Decompile time: 12.77 ms

local Parent = script:FindFirstAncestor("GameCollections").Parent
local React = require(Parent.React)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AppPage = require(Parent.RobloxAppEnums).AppPage
local RoactAnalyticsCommonGameEvents = require(Parent.RoactServiceTags).RoactAnalyticsCommonGameEvents
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local gamePlayIntent = require(Parent.DiscoveryAnalytics).Events.gamePlayIntent
local reportGameAttributionError = require(Parent.DiscoveryAnalytics).Events.reportGameAttributionError
local mutedError = require(Parent.Loggers).mutedError
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local GameCollectionItemTypes = require(Parent.DiscoveryTypes).GameCollectionItemTypes
local GameSortLoadSource = require(Parent.DiscoveryAvailability).GameSortLoadSource
local feedScroll = require(Parent.ScrollTelemetry).feedScroll
local calculateRowPositionFields = require(Parent.UnifiedLogging).calculateRowPositionFields
local Cryo = require(Parent.Cryo)
local FFlagLuaAppLogGameAttributionError = require(Parent.SharedFlags).FFlagLuaAppLogGameAttributionError
local FFlagLuaAppGameDetailsAttributionFix = require(Parent.SharedFlags).FFlagLuaAppGameDetailsAttributionFix
local u72 = {}

local function mergeAnalyticsData(a1, a2)
    -- Line: 28
    -- upvalues: Cryo (val), u72 (val)
    -- types: a1: table?, a2: table?
    if not a1 and not a2 then
        return nil
    end

    local v1 = Cryo.Dictionary.join(a1 or u72, a2 or u72)

    if next(v1) then
        return v1
    end

    return nil
end

local u75 = if not FFlagLuaAppLogGameAttributionError then
    nil
else
    {GameDetail = "GameDetail", PlayIntent = "PlayIntent"}

local function getGameSetTypeId(a1, a2, a3) -- Line: 49; types: a2: boolean, a3: boolean?
    if a1 == nil then
        return nil
    end

    if not a2 and not a3 then
        return a1.gameSetTypeId
    end

    return a1.topicId
end

local function getGameSetTargetId(a1, a2) -- Line: 61; types: a2: boolean
    if not a2 and a1 ~= nil then
        return a1.gameSetTargetId
    end

    return nil
end

local function getAppliedFilters(a1, a2) -- Line: 71; types: a2: boolean
    if not a2 and a1 then
        return a1.appliedFilters
    end

    return nil
end

return function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 84
    -- upvalues: useStore (val), useRoactService (val), RoactAnalyticsCommonGameEvents (val)
    -- upvalues: AppEventIngestService (val), AppPage (val), GameSortLoadSource (val), React (val)
    -- upvalues: FFlagLuaAppGameDetailsAttributionFix (val), reportGameAttributionError (val), u75 (val)
    -- upvalues: mutedError (val), calculateRowPositionFields (val), Cryo (val), u72 (val)
    -- upvalues: GameCollectionItemTypes (val), FFlagLuaAppLogGameAttributionError (val), gamePlayIntent (val)
    -- upvalues: feedScroll (val)
    -- types: a2: boolean, a3: number, a4: string, a5: table?, a6: table?, a7: number, a8: number?
    local u9 = useStore()
    local u12 = useRoactService(RoactAnalyticsCommonGameEvents)
    local u15 = useRoactService(AppEventIngestService)
    local v1 = a4 == AppPage.SearchPage
    local gameSetTypeId = if a1 == nil then
        nil
    else
        if a2 then a1.topicId else if not v1 then a1.gameSetTypeId else a1.topicId
    local gameSetTargetId = if a2 then nil else if a1 == nil then nil else a1.gameSetTargetId
    local appliedFilters = if a2 then nil else if not a1 then nil else a1.appliedFilters
    local u54 = if a4 ~= AppPage.Home then
        nil
    else
        if not a1 then
            nil
        else
            if not a1.topicId then nil else GameSortLoadSource.getSortLoadSource(a1.topicId)
    local sortSubId = if not a1 then nil else a1.sortSubId
    local analyticsData = if not a1 then nil else a1.analyticsData
    local v2 = {
        u12,
        a3,
        a4,
        gameSetTypeId,
        gameSetTargetId,
        a6,
        a7,
        a8,
        u54,
        sortSubId,
        analyticsData,
    }
    local v3 = React.useCallback(
        function(a1, a2)
            -- Line: 114
            -- upvalues: FFlagLuaAppGameDetailsAttributionFix (upval), a6 (val), reportGameAttributionError (upval)
            -- upvalues: a4 (val), u75 (upval), gameSetTypeId (val), gameSetTargetId (val), a3 (val), mutedError (upval)
            -- upvalues: calculateRowPositionFields (upval), a7 (val), a8 (val), analyticsData (val), Cryo (upval)
            -- upvalues: u72 (upval), u12 (val), appliedFilters (val), u54 (val), GameCollectionItemTypes (upval)
            -- upvalues: sortSubId (val)
            -- types: a1: number?, a2: string?
            local v1, v2

            if FFlagLuaAppGameDetailsAttributionFix then
                v2 = nil

                if not a1 or not a6 then
                    v1 = true
                else
                    v2 = a6[a1]
                    v1 = not v2 or v2.universeId ~= a2
                end

                if v1 then
                    reportGameAttributionError(
                        a4,
                        {
                            errorType = u75.GameDetail,
                            clickedUniverseId = a2,
                            universeId = if not v2 then nil else v2.universeId,
                            gameSetTypeId = gameSetTypeId,
                            gameSetTargetId = gameSetTargetId,
                            sortIndex = a3,
                            sortEntryIndex = a1 or nil,
                        }
                    )
                end
            end

            if a1 ~= nil and a6 ~= nil then
                local v3
                v1 = a6[a1]

                if not v1 then
                    mutedError("reportGameDetailOpened requires a valid entry")
                end

                v2 = calculateRowPositionFields(a1, a7, a8)
                local v4 = analyticsData
                local analyticsData_2 = v1.analyticsData

                if v4 or analyticsData_2 then
                    local v5 = v4 or u72
                    local v6 = analyticsData_2 or u72
                    local v7 = Cryo.Dictionary.join(v5, v6)
                    v3 = if not next(v7) then nil else v7
                else
                    v3 = nil
                end

                u12.reportOpenGameDetailWithId(v1.placeIdOverride or v1.placeId, gameSetTypeId, gameSetTargetId, a3, a1, #a6, v1.isSponsored, v1.adId, v1.universeId, a4, a2, appliedFilters, v1.topicContentsIndex or a1, nil, v2.positionInRow, v2.rowInSort, v2.rowOnPage, nil, u54, v1.tileType or GameCollectionItemTypes.GameCollectionItemType.GameTile, sortSubId, v3)
            end
        end,
        v2
    )
    local v4 = {
        a3,
        u15,
        gameSetTypeId,
        gameSetTargetId,
        if not FFlagLuaAppLogGameAttributionError then nil else a6,
        a4,
        a7,
        a8,
        u54,
        sortSubId,
        analyticsData,
    }
    local v5 = React.useCallback(
        function(a1, a2, a3_2, a4_2, a5, a6_2)
            -- Line: 192
            -- upvalues: FFlagLuaAppLogGameAttributionError (upval), a6 (val), reportGameAttributionError (upval)
            -- upvalues: u75 (upval), gameSetTypeId (val), gameSetTargetId (val), a3 (val)
            -- upvalues: calculateRowPositionFields (upval), a7 (val), a8 (val), analyticsData (val), Cryo (upval)
            -- upvalues: u72 (upval), gamePlayIntent (upval), u15 (val), appliedFilters (val), a4 (val), u54 (val)
            -- upvalues: sortSubId (val), GameCollectionItemTypes (upval)
            -- types: a2: string?, a3_2: string?, a4_2: string, a5: number?, a6_2: string?
            local v1, v2, v3

            if FFlagLuaAppLogGameAttributionError then
                v3 = nil

                if not a5 or not a6 then
                    v2 = true
                else
                    v3 = a6[a5]
                    v2 = not v3 or v3.universeId ~= a1.universeId
                end

                if v2 then
                    reportGameAttributionError(
                        a4_2,
                        {
                            errorType = u75.PlayIntent,
                            clickedUniverseId = a1.universeId,
                            universeId = if not v3 then nil else v3.universeId,
                            gameSetTypeId = gameSetTypeId,
                            gameSetTargetId = gameSetTargetId,
                            sortIndex = a3,
                            sortEntryIndex = a5 or nil,
                        }
                    )
                end
            end

            v2 = calculateRowPositionFields(a5, a7, a8)
            local v4 = analyticsData
            local analyticsData_2 = a1.analyticsData

            if v4 or analyticsData_2 then
                v1 = v4 or u72
                local v5 = analyticsData_2 or u72
                local v6 = Cryo.Dictionary.join(v1, v5)
                v3 = if not next(v6) then nil else v6
            else
                v3 = nil
            end

            v4 = gamePlayIntent
            v1 = {}
            local placeIdOverride = a1.placeIdOverride or a1.placeId
            v1.placeId = placeIdOverride
            v1.rootPlaceId = tonumber(a1.placeId)
            v1.universeId = a1.universeId
            v1.sortIndex = tostring(a3)
            v1.sortEntryIndex = if not a5 then nil else tostring(a5)
            v1.referralSource = a2
            v1.gameSetTypeId = gameSetTypeId
            v1.gameSetTargetId = gameSetTargetId
            v1.appliedFilters = appliedFilters
            v1.topicDataPosition = a1.topicContentsIndex or a5
            v1.nativeAdData = a1.adId
            v1.pageName = a4
            v1.positionInRow = v2.positionInRow
            v1.rowNumber = v2.rowInSort
            v1.feedRowNumber = v2.rowOnPage
            v1.loadSource = u54
            v1.launchData = a1.launchDataOverride
            v1.sortSubId = sortSubId
            local tileType = a1.tileType or GameCollectionItemTypes.GameCollectionItemType.GameTile
            v1.tileType = tileType
            v1.analyticsData = v3
            v1.actionType = a6_2

            v4(u15, a4_2, v1)
        end,
        v4
    )
    local v6 = {u12, gameSetTypeId, gameSetTargetId, a3}
    local v7 = {u15, a3, a4, a5, gameSetTypeId, gameSetTargetId, u9}

    return v3, v5,
        (React.useCallback(
            function() -- Line: 273; upvalues: u12 (val), gameSetTypeId (val), gameSetTargetId (val), a3 (val)
                u12.reportSeeAllWithId(gameSetTypeId, gameSetTargetId, a3)
            end,
            v6
        )),
        (React.useCallback(
            function(a1, a2, a3_2)
                -- Line: 286
                -- upvalues: a5 (val), mutedError (upval), u9 (val), a3 (val), gameSetTypeId (val)
                -- upvalues: gameSetTargetId (val), feedScroll (upval), u15 (val), a4 (val)
                -- types: a1: number, a2: number, a3_2: number
                if a5 and a5.current ~= nil then
                    local ScrollingDirection = a5.current.ScrollingDirection
                    local X = 0

                    if ScrollingDirection == Enum.ScrollingDirection.X then
                        X = a5.current.AbsoluteSize.X
                    elseif ScrollingDirection ~= Enum.ScrollingDirection.Y then
                        mutedError((("Direction %* is an unsupported option for feedScroll event"):format(ScrollingDirection.Name)))
                    else
                        X = a5.current.AbsoluteSize.Y
                    end

                    local ScreenSize = u9:getState().ScreenSize
                    local v1 = {
                        distance = a1,
                        screenSizeX = ScreenSize.X,
                        screenSizeY = ScreenSize.Y,
                        scrollAreaSize = X,
                        scrollDepth = if not (X > 0) then nil else a1 / X,
                        startDepth = if not (X > 0) then nil else a3_2 / X,
                        startPos = a3_2,
                        scrollDuration = a2,
                        sortPos = a3,
                        gameSetTypeId = gameSetTypeId,
                        gameSetTargetId = gameSetTargetId,
                    }

                    feedScroll(u15, a4, ScrollingDirection, v1)
                end
            end,
            v7
        ))
end