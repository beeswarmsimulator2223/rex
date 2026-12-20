-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.Impressions.useGameSortImpressionsParams
-- Decompile time: 9.00 ms

local Parent = script:FindFirstAncestor("GameCollections").Parent
local React = require(Parent.React)
local useRoactService = (require(Parent.RobloxAppHooks)).useRoactService
local AppPage = require(Parent.RobloxAppEnums).AppPage
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local RoactAnalytics = require(Parent.RoactServiceTags).RoactAnalytics
local Signal = (require(Parent.AppCommonLib)).Signal
local DiscoveryTypes = require(Parent.DiscoveryTypes)
local GameSortLoadSource = (require(Parent.DiscoveryAvailability)).GameSortLoadSource
local reportWarning = require(Parent.DiscoveryAnalytics).Points.reportWarning
local LoggingProtocol = require(Parent.LoggingProtocol)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local ApportioningDiagnosticTelemetry = require(Parent.DiscoveryUtils).ApportioningDiagnosticTelemetry
local GameCollectionItemTypes = DiscoveryTypes.GameCollectionItemTypes
local SendGameImpressions = require(script.Parent.SendGameImpressions)
local FFlagLuaAppEnableNxMRoduxApportioning = require(Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppEnableNxMApportioningExtraLogging = (require(Parent.SharedFlags)).FFlagLuaAppEnableNxMApportioningExtraLogging

local function getGameSetTypeId(a1, a2) -- Line: 28; types: a2: boolean
    if a1 == nil then
        return nil
    end

    if a2 then
        return a1.topicId
    end

    return a1.gameSetTypeId
end

local function getGameSetTargetId(a1, a2) -- Line: 40; types: a2: boolean
    if not a2 and a1 ~= nil then
        return a1.gameSetTargetId
    end

    return nil
end

local function getAppliedFilters(a1, a2) -- Line: 50; types: a2: boolean
    if not a2 and a1 then
        return a1.appliedFilters
    end

    return nil
end

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13)
    -- Line: 66
    -- upvalues: useRoactService (val), AppEventIngestService (val), RoactAnalytics (val), AppPage (val)
    -- upvalues: GameSortLoadSource (val), React (val), DiscoveryEventErrorLogger (val)
    -- upvalues: FFlagLuaAppEnableNxMApportioningExtraLogging (val), GameCollectionItemTypes (val)
    -- upvalues: ApportioningDiagnosticTelemetry (val), FFlagLuaAppEnableNxMRoduxApportioning (val), reportWarning (val)
    -- upvalues: LoggingProtocol (val), SendGameImpressions (val), Signal (val)
    -- types: a2: boolean, a3: number, a4: string, a5: boolean?, a6: string?, a7: string?, a8: string, a10: number?
    -- types: a11: number?, a12: table?
    local u15 = useRoactService(AppEventIngestService)
    local u18 = useRoactService(RoactAnalytics)
    local u26 = if a4 ~= AppPage.Home then
        nil
    else
        if not a1 then
            nil
        else
            if not a1.topicId then nil else GameSortLoadSource.getSortLoadSource(a1.topicId)
    local sortSubId = if not a1 then nil else a1.sortSubId
    local analyticsData = if not a1 then nil else a1.analyticsData
    local v1 = {
        u15,
        u18,
        a3,
        a5,
        a6,
        a2,
        a1,
        a4,
        a10,
        a11,
        a7,
        a12,
        u26,
        sortSubId,
        analyticsData,
        a13,
        a8,
    }
    local v2 = React.useCallback(
        function(a1_2)
            -- Line: 94
            -- upvalues: a12 (val), DiscoveryEventErrorLogger (upval), a4 (val), a8 (val)
            -- upvalues: FFlagLuaAppEnableNxMApportioningExtraLogging (upval), GameCollectionItemTypes (upval)
            -- upvalues: ApportioningDiagnosticTelemetry (upval), a3 (val), a1 (val)
            -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (upval), AppPage (upval), a13 (val)
            -- upvalues: reportWarning (upval), LoggingProtocol (upval), SendGameImpressions (upval), u15 (val)
            -- upvalues: u18 (val), a10 (val), a11 (val), a5 (val), a6 (val), a2 (val), a7 (val), u26 (val)
            -- upvalues: sortSubId (val), analyticsData (val)
            if a12 ~= nil and #a12 ~= 0 then
                local v1

                if FFlagLuaAppEnableNxMApportioningExtraLogging then
                    local v2
                    v1 = 0
                    local v3 = 0
                    local v4 = 0
                    local v5 = nil
                    local v6 = nil

                    for i, v in ipairs(a1_2) do
                        if v5 == nil or v < v5 then
                            v5 = v
                        end

                        if v6 == nil or v6 < v then
                            v6 = v
                        end

                        v2 = a12 and a12[v]

                        if v2 == nil then
                            v4 = v4 + 1
                        elseif v2.gameCollectionItemTypeOverride
                            ~= GameCollectionItemTypes.GameCollectionItemType.Blank then
                            v3 = v3 + 1
                        else
                            v1 = v1 + 1
                        end
                    end

                    ApportioningDiagnosticTelemetry.log(
                        "ImpressionsBatchSent",
                        {
                            batchSize = #a1_2,
                            realTileCount = v3,
                            blankCount = v1,
                            missingCount = v4,
                            firstIndex = v5,
                            lastIndex = v6,
                            entriesCount = #a12,
                            pageContext = a4,
                            gameSortId = a8,
                            sortIndexOnPage = a3,
                            topicId = a1 and a1.topicId,
                            nxmApportioningFlagValue = FFlagLuaAppEnableNxMRoduxApportioning,
                        }
                    )
                end

                if a4 ~= AppPage.SearchPage then
                    local topicId_3 = if a1 == nil then
                        nil
                    else
                        if not a2 then a1.gameSetTypeId else a1.topicId
                    local gameSetTargetId = if a2 then
                        nil
                    else
                        if a1 == nil then nil else a1.gameSetTargetId
                    local appliedFilters = if a2 then nil else if not a1 then nil else a1.appliedFilters

                    SendGameImpressions.sendFromTopicContents(u15, u18, a1_2, a12, a4, topicId_3, a3, a11, gameSetTargetId, a7, a10, a5, a6, appliedFilters, u26, nil, sortSubId, analyticsData)

                    return
                end

                if not a13 then
                    reportWarning(LoggingProtocol.default, "useGameSortImpressionsParams_MissingSearchParams", "useGameSortImpressionsParams: searchParams is nil for search page game sort impressions")
                end

                v1 = {seeAllFlag = 1, searchUuid = a13 and a13.searchUuid}
                v1.emphasisFlag = if not a13 then 0 else if not a13.hasEmphasizedTile then 0 else 1
                v1.sortPos = a3
                v1.gameSetTypeId = a1 and a1.topicId

                SendGameImpressions.sendFromSearch(u15, u18, a1_2, a12, a4, v1, a10, a11, a5, a6)

                return
            end

            DiscoveryEventErrorLogger.reportError(
                "useGameSortImpressionsParams_MissingEntries",
                "useGameSortImpressionsParams: entries is nil or empty for game sort impressions",
                {pageContext = a4, gameSortId = a8}
            )
        end,
        v1
    )
    local v3 = React.useRef(nil)

    if v3.current == nil then
        v3.current = Signal.new()
    end

    local current = v3.current
    local v4 = {a9, current}

    React.useEffect(
        function() -- Line: 230; upvalues: current (val), a9 (val)
            current:fire()

            local u11 = nil

            if a9 then
                u11 = a9:connect(function() -- Line: 239; upvalues: current (upval)
                    current:fire()
                end)
            end

            return function() -- Line: 244; upvalues: u11 (ref)
                if u11 then
                    u11:disconnect()
                end
            end
        end,
        v4
    )

    v4 = {current}

    return v2, current,
        (React.useCallback(
            function() -- Line: 251; upvalues: current (val)
                current:fire()
            end,
            v4
        ))
end