-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Impressions.SduiGameImpressionsHandler
-- Decompile time: 29.15 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local Cryo = require(Parent.Cryo)
local SendGameImpressions = require(Parent.GameCollections).SendGameImpressions
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local SduiParsers = SduiCoreSystem.SduiParsers
local FFlagSduiSearchResultsPageEnabled = require(Parent.SharedFlags).FFlagSduiSearchResultsPageEnabled
local FFlagSduiFixSearchTelemetry = require(Parent.SharedFlags).FFlagSduiFixSearchTelemetry
local FFlagLuaAppSponsoredGamePreviewVideo = require(Parent.SharedFlags).FFlagLuaAppSponsoredGamePreviewVideo
local FFlagLuaAppSduiPassSortSubId = require(Parent.SharedFlags).FFlagLuaAppSduiPassSortSubId
local u43 = {}
local u50 = if not require(Parent.SharedFlags).FFlagSduiForwardAnalyticsDataToGameClick then
    function(a1) -- Line: 28
        if a1 and type(a1) == "table" then
            local v1 = {}
            local v2 = nil
            local v3 = nil

            for i, j in a1, v2, v3 do
                if type(i) == "string" then
                    if type(j) == "string" or type(j) == "number" or type(j) == "boolean" then
                        v1[i] = (tostring(j))
                    end
                end
            end

            if not next(v1) then
                return nil
            end

            return v1
        end

        return nil
    end
else
    require(ServerDrivenUi.Analytics.filterAndStringifyAnalyticsData)

return function(a1, a2, a3, a4, a5)
    -- Line: 52
    -- upvalues: SduiErrors (val), FFlagSduiFixSearchTelemetry (val), u43 (val), Cryo (val), u50 (ref)
    -- upvalues: SduiParsers (val), FFlagLuaAppSponsoredGamePreviewVideo (val), AppPage (val)
    -- upvalues: FFlagSduiSearchResultsPageEnabled (val), SendGameImpressions (val), SduiParseHelpers (val)
    -- upvalues: FFlagLuaAppSduiPassSortSubId (val)
    -- types: a2: table, a3: table, a5: number?
    local None, join, v1, v2

    if not a4 then
        a1.dependencies.logger.reportError(
            SduiErrors.SduiErrorType.FailedToLogGameImpressions,
            {name = "SduiGameImpressionsHandler", message = "Missing collectionAnalyticsData"},
            a1.appPage
        )
        return
    end

    local v3 = {}
    local v4 = if not FFlagSduiFixSearchTelemetry then nil else 0
    local v5 = a3 or u43
    local v6 = nil
    local v7 = nil
    local v8, v9 = a2, a5

    for i, j in v5, v6, v7 do
        join = Cryo.Dictionary.join
        v2 = {}
        None = u50(j) or Cryo.None
        v2.analyticsData = None
        v2.isSponsored = SduiParsers.safeParseBoolean(j.adFlag or false, a1, u43)
        v2.gameCollectionItemTypeOverride = if not FFlagSduiFixSearchTelemetry then nil else j.tileType
        v2.sponsoredGamePreviewVideoEligible = if not FFlagLuaAppSponsoredGamePreviewVideo then
            nil
        else
            SduiParsers.safeParseBoolean(j.sponsoredGamePreviewVideoEligible or false, a1, u43)
        v1 = join(j, v2)

        if not FFlagSduiFixSearchTelemetry then
            table.insert(v3, v1)
        else
            v3[i] = v1
            v4 = v4 + 1
        end
    end

    if #v8 ~= 0 then
        v5 = if not FFlagSduiFixSearchTelemetry then #v3 == 0 else v4 == 0

        if not v5 then
            v5 = v3[v8[1]]
            local itemComponentType = if not v5 then "unknown" else v5.itemComponentType

            if a1.appPage == AppPage.SearchPage then
                SendGameImpressions.sendFromSearch(
                    a1.dependencies.eventIngest,
                    a1.dependencies.appAnalytics,
                    v8,
                    v3,
                    a1.appPage,
                    {
                        searchUuid = a4.searchUuid,
                        emphasisFlag = if not FFlagSduiSearchResultsPageEnabled then
                            0
                        else
                            if not a4.hasEmphasizedTile then 0 else 1,
                        seeAllFlag = FFlagSduiSearchResultsPageEnabled and tonumber(a4.seeAllFlag) or 0,
                        sortPos = a4.collectionPosition,
                        gameSetTypeId = tostring(a4.collectionId),
                    },
                    a4.itemsPerRow,
                    v9,
                    a4.isWideTiles or false,
                    itemComponentType
                )
                return
            end

            if a1.appPage ~= AppPage.ExperienceDetail
                and a1.appPage ~= AppPage.GameDetail then
                if a4.seeAllFlag then
                    SendGameImpressions.sendFromSeeAll(a1.dependencies.eventIngest, a1.dependencies.appAnalytics, v8, v3, a1.appPage, tostring(a4.collectionId), a4.gameSetTargetId, nil, a4.appliedFilters, a4.isWideTiles or false)
                    return
                end

                SendGameImpressions.sendFromTopicContents(
                    a1.dependencies.eventIngest,
                    a1.dependencies.appAnalytics,
                    v8,
                    v3,
                    a1.appPage,
                    tostring(a4.collectionId),
                    a4.collectionPosition,
                    v9,
                    a4.gameSetTargetId,
                    nil,
                    a4.itemsPerRow,
                    a4.isWideTiles or false,
                    itemComponentType,
                    a4.appliedFilters,
                    nil,
                    function(a1_2)
                        -- Line: 173
                        -- upvalues: SduiParseHelpers (upval), a4 (val), a1 (val), SduiErrors (upval)
                        -- upvalues: itemComponentType (val)
                        -- types: a1_2: string
                        local v1 = SduiParseHelpers.stringifyValue(a4)
                        a1.dependencies.logger.reportError(
                            SduiErrors.SduiErrorType.FailedToLogGameImpressions,
                            {
                                name = "SduiGameImpressionsHandler",
                                componentType = itemComponentType,
                                message = ("Failed to log game impressions. reason: %*. analyticsContext: %*"):format(a1_2, v1),
                            },
                            a1.appPage
                        )
                    end,
                    if not FFlagLuaAppSduiPassSortSubId or not a4.sortSubId then nil else tostring(a4.sortSubId),
                    u50(a4)
                )

                return
            end

            SendGameImpressions.sendFromGameDetails(a1.dependencies.eventIngest, a1.dependencies.appAnalytics, v8, v3, (tostring(a4.refId)))

            return
        end
    end

    a1.dependencies.logger.reportError(
        SduiErrors.SduiErrorType.FailedToLogGameImpressions,
        {
            name = "SduiGameImpressionsHandler",
            message = ("No entries to log: impressionIndexes=%*, gameImpressionEntries=%*"):format(#v8, if not FFlagSduiFixSearchTelemetry then #v3 else v4),
        },
        a1.appPage
    )
end