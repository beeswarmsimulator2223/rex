-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.sduiReportGamePlayIntent
-- Decompile time: 5.84 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local calculateRowPositionFields = require(Parent.UnifiedLogging).calculateRowPositionFields
local SetGamePlaySession = (require(Parent.RobloxAppSessionization)).SetGamePlaySession
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local gamePlayIntent = DiscoveryAnalytics.Events.gamePlayIntent
local sponsoredGamesRecordClick = DiscoveryAnalytics.Requests.sponsoredGamesRecordClick
local findAnalyticsFieldInAncestors = require(Parent.SduiCoreSystem).findAnalyticsFieldInAncestors

return function(a1)
    -- Line: 29
    -- upvalues: findAnalyticsFieldInAncestors (val), SetGamePlaySession (val), sponsoredGamesRecordClick (val)
    -- upvalues: calculateRowPositionFields (val), gamePlayIntent (val)
    -- types: a1: table
    local sduiContext = a1.sduiContext
    local analyticsContext = a1.analyticsContext
    local universeId = a1.universeId
    local placeId = a1.placeId
    local v1 = a1.rootPlaceId or placeId
    local appliedFilters = a1.appliedFilters
    local launchData = a1.launchData
    local eventIngest = sduiContext.dependencies.eventIngest
    local sessionService = sduiContext.dependencies.sessionService
    local collectionPosition = nil
    local collectionId = nil
    local itemsPerRow = nil
    local startRowNumber = nil
    local v2 = analyticsContext.getCollectionData and analyticsContext.getCollectionData() or nil

    if v2 then
        collectionPosition = v2.collectionPosition
        collectionId = v2.collectionId
        itemsPerRow = v2.itemsPerRow
        startRowNumber = v2.startRowNumber
    end

    local v3 = collectionPosition or findAnalyticsFieldInAncestors("collectionIndex", analyticsContext)
    local v4 = collectionId or findAnalyticsFieldInAncestors("collectionId", analyticsContext)
    local v5 = findAnalyticsFieldInAncestors("gameSetTargetId", analyticsContext)
    local v6 = findAnalyticsFieldInAncestors("itemPosition", analyticsContext, -1)
    local v7 = findAnalyticsFieldInAncestors("topicDataPosition", analyticsContext, v6)
    local v8 = findAnalyticsFieldInAncestors("heroUnitId", analyticsContext)
    local v9 = findAnalyticsFieldInAncestors("eventContext", analyticsContext, "ExperienceTile")
    local v10 = findAnalyticsFieldInAncestors("referralSource", analyticsContext)
    local v11 = findAnalyticsFieldInAncestors("gamePlaySessionType", analyticsContext)

    if v11 then
        SetGamePlaySession(sessionService, v11, true)
    end

    local v12 = findAnalyticsFieldInAncestors("nativeAdData", analyticsContext)

    if v12 == nil then
        v12 = findAnalyticsFieldInAncestors("adId", analyticsContext)
    end

    if v12 then
        sponsoredGamesRecordClick(sduiContext.dependencies.networking, (tostring(v12)))
    end

    local v13 = if typeof(v6) ~= "number" then
        {}
    else
        if typeof(itemsPerRow) ~= "number" then
            {}
        else
            if typeof(startRowNumber) ~= "number" then
                {}
            else
                if v6 == -1 then
                    {}
                else
                    if itemsPerRow == -1 then
                        {}
                    else
                        if startRowNumber == -1 then
                            {}
                        else
                            calculateRowPositionFields(v6, itemsPerRow, startRowNumber)
    local v14 = findAnalyticsFieldInAncestors("tileType", analyticsContext, "GameTile")
    local v15 = tostring(v9)
    local v16 = {
        placeId = tostring(placeId or v1),
        rootPlaceId = tonumber(v1),
        universeId = tostring(universeId),
    }
    v16.sortIndex = if not v3 then nil else tostring(v3)
    v16.sortEntryIndex = if typeof(v6) ~= "number" then
        nil
    else
        if v6 == -1 then nil else tostring(v6)
    v16.referralSource = v10
    v16.gameSetTypeId = if not v4 then nil else tostring(v4)
    v16.gameSetTargetId = v5
    v16.appliedFilters = appliedFilters
    v16.topicDataPosition = not (typeof(v7) ~= "number") and not (v7 == -1) and v7 or nil
    v16.nativeAdData = v12
    v16.pageName = sduiContext.appPage
    v16.positionInRow = v13.positionInRow
    v16.rowNumber = v13.rowInSort
    v16.feedRowNumber = v13.rowOnPage
    v16.heroUnitId = v8
    v16.tileType = v14
    v16.launchData = launchData
    v16.actionType = a1.actionType

    gamePlayIntent(eventIngest, v15, v16)
end