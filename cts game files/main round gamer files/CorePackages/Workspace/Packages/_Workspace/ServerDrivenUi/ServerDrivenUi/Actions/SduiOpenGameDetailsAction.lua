-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenGameDetailsAction
-- Decompile time: 15.92 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local Cryo = require(Parent.Cryo)
local GetInputModeStore = (require(Parent.Responsive)).GetInputModeStore
local AppPage = require(Parent.RobloxAppEnums).AppPage
local OpenGameDetails = require(Parent.GameDetail).OpenGameDetails
local IntervalPerformanceTracker = require(Parent.IntervalPerformanceTracker).IntervalPerformanceTracker
local sponsoredGamesRecordClick = require(Parent.DiscoveryAnalytics).Requests.sponsoredGamesRecordClick
local calculateRowPositionFields = require(Parent.UnifiedLogging).calculateRowPositionFields
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local findAnalyticsFieldInAncestors = SduiCoreSystem.findAnalyticsFieldInAncestors
local SduiParsers = SduiCoreSystem.SduiParsers
local SduiErrors = SduiCoreSystem.SduiErrors
local filterAndStringifyAnalyticsData = require(ServerDrivenUi.Analytics.filterAndStringifyAnalyticsData)
local FFlagEnableExperienceDetailsBottomSheet = require(Parent.SharedFlags).FFlagEnableExperienceDetailsBottomSheet
local FFlagLuaAppEdpBottomSheetPeekViewEvents = require(Parent.SharedFlags).FFlagLuaAppEdpBottomSheetPeekViewEvents
local FFlagLuaAppSduiPassSortSubId = require(Parent.SharedFlags).FFlagLuaAppSduiPassSortSubId
local FFlagSduiFixSearchTelemetry = require(Parent.SharedFlags).FFlagSduiFixSearchTelemetry
local FFlagLuaAppSduiSponsoredTwoByOneTile = require(Parent.SharedFlags).FFlagLuaAppSduiSponsoredTwoByOneTile
local FFlagSduiForwardAnalyticsDataToGameClick = (require(Parent.SharedFlags)).FFlagSduiForwardAnalyticsDataToGameClick
local u68 = {}

return function(a1, a2, a3)
    -- Line: 34
    -- upvalues: SduiErrors (val), GetInputModeStore (val), u68 (val), findAnalyticsFieldInAncestors (val)
    -- upvalues: IntervalPerformanceTracker (val), FFlagSduiFixSearchTelemetry (val), SduiParsers (val)
    -- upvalues: FFlagLuaAppSduiSponsoredTwoByOneTile (val), Cryo (val), sponsoredGamesRecordClick (val)
    -- upvalues: calculateRowPositionFields (val), FFlagLuaAppSduiPassSortSubId (val)
    -- upvalues: FFlagSduiForwardAnalyticsDataToGameClick (val), filterAndStringifyAnalyticsData (val)
    -- upvalues: OpenGameDetails (val), FFlagLuaAppEdpBottomSheetPeekViewEvents (val)
    -- upvalues: FFlagEnableExperienceDetailsBottomSheet (val), AppPage (val)
    local v1
    a3.dependencies.logger.reportCounter(
        SduiErrors.SduiCounterName.OpenGameDetailsAction,
        {name = GetInputModeStore(false).getLastInputType(false)},
        true
    )

    local actionParams = a1 and a1.actionParams or u68
    local v2 = findAnalyticsFieldInAncestors("itemComponentType", a2)

    if v2 == "Tile" or v2 == "GameTile" then
        IntervalPerformanceTracker:startTracking("AppGameTile_to_GameDetail", 2)
    end

    local placeId = actionParams.placeId or findAnalyticsFieldInAncestors("placeId", a2)
    local universeId = actionParams.universeId or findAnalyticsFieldInAncestors("universeId", a2)
    local v3 = findAnalyticsFieldInAncestors("itemPosition", a2)
    local v4 = if not FFlagSduiFixSearchTelemetry then
        v3
    else
        findAnalyticsFieldInAncestors("topicDataPosition", a2, v3)
    local v5 = SduiParsers.safeParseBoolean(findAnalyticsFieldInAncestors("adFlag", a2, false), a3, a2)
    local v6 = findAnalyticsFieldInAncestors("nativeAdData", a2)

    if v6 == nil then
        v6 = findAnalyticsFieldInAncestors("adId", a2)
    end

    local placeIdOverride = nil
    local v7 = nil
    local v8 = nil

    if FFlagLuaAppSduiSponsoredTwoByOneTile then
        placeIdOverride = actionParams.placeIdOverride
        v8 = findAnalyticsFieldInAncestors("tileType", a2)
        v7 = Cryo.Dictionary.join(
            actionParams.experienceJoinData or u68,
            {nativeAdData = v6, tileType = v8}
        )
    end

    local v9 = findAnalyticsFieldInAncestors("navigationUniverseId", a2, universeId)
    local collectionPosition = nil
    local collectionId = nil
    local totalNumberOfItems = nil
    local itemsPerRow = nil
    local startRowNumber = nil
    local v10 = a2.getCollectionData and a2.getCollectionData() or nil

    if v10 then
        collectionPosition = v10.collectionPosition
        collectionId = v10.collectionId
        totalNumberOfItems = v10.totalNumberOfItems
        itemsPerRow = v10.itemsPerRow
        startRowNumber = v10.startRowNumber
    end

    local v11 = collectionPosition or findAnalyticsFieldInAncestors("collectionIndex", a2)
    local v12 = collectionId or findAnalyticsFieldInAncestors("collectionId", a2)
    local v13 = totalNumberOfItems or findAnalyticsFieldInAncestors("totalNumberOfItems", a2)
    local v14 = findAnalyticsFieldInAncestors("gameSetTargetId", a2)
    local v15 = findAnalyticsFieldInAncestors("heroUnitId", a2)
    local v16 = tonumber((findAnalyticsFieldInAncestors("seeAllFlag", a2))) or 0
    local dependencies_2 = a3.dependencies

    if v5 and v6 then
        sponsoredGamesRecordClick(dependencies_2.networking, (tostring(v6)))
    end

    local v17 = calculateRowPositionFields(v3, itemsPerRow, startRowNumber)
    local v18 = findAnalyticsFieldInAncestors("appliedFilters", a2)
    local v19 = if not FFlagLuaAppSduiPassSortSubId then
        nil
    else
        findAnalyticsFieldInAncestors("sortSubId", a2)
    local v20 = if not FFlagSduiForwardAnalyticsDataToGameClick then
        nil
    else
        filterAndStringifyAnalyticsData(Cryo.Dictionary.join(v10 or u68, a2.ancestorAnalyticsData or u68, a2.analyticsData or u68))

    if not (actionParams.inheritReferralSession == true) then
        local v21 = if not FFlagSduiForwardAnalyticsDataToGameClick then nil else v20
        dependencies_2.gameAnalytics.reportOpenGameDetailWithId(if not FFlagLuaAppSduiSponsoredTwoByOneTile then placeId else if not placeIdOverride then placeId else placeIdOverride, tostring(v12), v14, v11, v3, v13, v5, v6, tostring(universeId), a3.appPage, tostring(v9), v18, v4, true, v17.positionInRow, v17.rowInSort, v17.rowOnPage, v15, nil, if not FFlagLuaAppSduiSponsoredTwoByOneTile then nil else if not v8 then nil else v8, if not FFlagLuaAppSduiPassSortSubId then nil else if not v19 then nil else tostring(v19), v21, v16)
    else
        v1 = findAnalyticsFieldInAncestors("hostUniverseId", a2)
        dependencies_2.gameAnalytics.reportOpenGameDetailFromGameDetail(if not FFlagLuaAppSduiSponsoredTwoByOneTile then placeId else if not placeIdOverride then placeId else placeIdOverride, v3, v13, v5, v6, tostring(universeId), a3.appPage, v1)
    end

    v1 = dependencies_2.getNavigation()
    local dispatch = dependencies_2.dispatch
    local v22 = tostring(v9)
    local v23 = {index = v3}
    v23.placeIdOverride = if not FFlagLuaAppSduiSponsoredTwoByOneTile then
        nil
    else
        if not placeIdOverride then nil else placeIdOverride
    v23.experienceJoinData = if not FFlagLuaAppSduiSponsoredTwoByOneTile then
        nil
    else
        if not v7 then nil else v7
    v23.mountAsFullView = if not FFlagLuaAppEdpBottomSheetPeekViewEvents then
        if not FFlagEnableExperienceDetailsBottomSheet then
            nil
        else
            a3.appPage == AppPage.GameDetail
    else
        nil

    dispatch(OpenGameDetails(v22, v1, v23, dependencies_2.networking))

    a3.dependencies.logger.reportCounter(
        SduiErrors.SduiCounterName.OpenGameDetailsActionFinish,
        {name = GetInputModeStore(false).getLastInputType(false)},
        true
    )
end