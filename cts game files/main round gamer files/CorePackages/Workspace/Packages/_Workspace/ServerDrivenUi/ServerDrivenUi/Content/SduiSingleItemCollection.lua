-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiSingleItemCollection
-- Decompile time: 17.48 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths

require(Parent.AppCommonLib)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)

require(Parent.UnifiedLogging)

local SendGameImpressions = require(Parent.GameCollections).SendGameImpressions
local WaitForPropWrapper = require(Parent.GameCollections).WaitForPropWrapper
local Impressions = require(Parent.Impressions)
local ImpressionsTagUtility = Impressions.ImpressionsTagUtility
local ScreenSizeImpressionsTracker = Impressions.ScreenSizeImpressionsTracker
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local getImpressionsTag = require(ServerDrivenUi.Analytics.getImpressionsTag)
local reportUnifiedLoggingImpressions = SduiCoreSystem.reportUnifiedLoggingImpressions
local SduiCollectionAnalyticsBuilder = SduiCoreSystem.SduiCollectionAnalyticsBuilder
local findAnalyticsField = SduiCoreSystem.findAnalyticsField
local SduiBuilder = SduiCoreSystem.SduiBuilder
local SduiParsers = SduiCoreSystem.SduiParsers
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper
local u48 = {}

return React.memo(function(a1)
    -- Line: 73
    -- upvalues: React (val), Cryo (val), u48 (val), findAnalyticsField (val), SduiBuilder (val)
    -- upvalues: SduiCollectionAnalyticsBuilder (val), getImpressionsTag (val), ImpressionsTagUtility (val)
    -- upvalues: reportUnifiedLoggingImpressions (val), SduiParsers (val), SendGameImpressions (val)
    -- upvalues: FFlagSduiErrorPaths (val), getSduiComponentWrapper (val), ScreenSizeImpressionsTracker (val)
    -- upvalues: WaitForPropWrapper (val)
    -- types: a1: table
    local layoutOrder = a1.layoutOrder
    local anchorPoint = a1.anchorPoint
    local automaticSize = a1.automaticSize
    local size = a1.size
    local position = a1.position
    local sduiContext = a1.sduiContext
    local children = a1.children
    local u11 = React.useRef(nil)
    local u15 = React.useRef({})
    local v1 = {u11}
    local u21 = React.useCallback(
        function() -- Line: 90; upvalues: u11 (val)
            return u11.current
        end,
        v1
    )
    local useMemo = React.useMemo
    local v2 = {u21, a1.analyticsContext, a1.componentConfig.__isClientBinding}
    local u30 = useMemo(
        function() -- Line: 96; upvalues: a1 (val), u21 (val), Cryo (upval), u48 (upval)
            if a1.componentConfig.__isClientBinding then
                a1.analyticsContext.getCollectionData = u21
            end

            return Cryo.Dictionary.join(
                a1.analyticsContext or u48,
                {getCollectionData = u21}
            )
        end,
        v2
    )
    local useMemo_2 = React.useMemo
    local v3 = {
        sduiContext,
        a1.analyticsContext,
        a1.componentConfig,
        a1.index,
        a1.startRow,
    }
    u11.current = useMemo_2(
        function()
            -- Line: 116
            -- upvalues: findAnalyticsField (upval), a1 (val), u48 (upval), SduiBuilder (upval), sduiContext (val)
            -- upvalues: SduiCollectionAnalyticsBuilder (upval)
            local v1 = findAnalyticsField
            local analyticsData = a1.analyticsContext.analyticsData or u48
            v1 = v1("componentType", analyticsData)
                or SduiBuilder.getComponentType(a1.componentConfig, sduiContext)

            return SduiCollectionAnalyticsBuilder.buildAndValidateCollectionAnalyticsData(sduiContext, a1.analyticsContext.ancestorAnalyticsData, a1.analyticsContext.analyticsData, v1, 1, 1, nil, ("SingleItemCollection_%*"):format(a1.index), a1.startRow)
        end,
        v3
    )
    local u46 = getImpressionsTag(a1.index, u11.current, sduiContext, a1.debugName)
    local u50 = React.useRef(nil)
    local v4 = {u50, u46}

    React.useEffect(
        function() -- Line: 148; upvalues: ImpressionsTagUtility (upval), u50 (val), u46 (val)
            ImpressionsTagUtility.AddTag(u50, u46, 1)
            return function() -- Line: 151; upvalues: ImpressionsTagUtility (upval), u50 (upval), u46 (upval)
                ImpressionsTagUtility.RemoveTag(u50, u46, 1)
            end
        end,
        v4
    )

    local useCallback_2 = React.useCallback
    v4 = {
        a1.item,
        a1.index,
        a1.startRow,
        sduiContext,
        u11,
        u15,
        u30,
        a1.impressionEventName,
        a1.skipItemImpressionsLog,
        u46,
    }
    v3 = useCallback_2(
        function(a1_2)
            -- Line: 158
            -- upvalues: a1 (val), u11 (val), reportUnifiedLoggingImpressions (upval), sduiContext (val), u15 (val)
            -- upvalues: u46 (val), u48 (upval), Cryo (upval), SduiParsers (upval), u30 (val)
            -- upvalues: SendGameImpressions (upval)
            -- types: a1_2: table
            if a1.item == nil then
                return
            end

            assert(a1.item, "props.item must exist")

            if not a1.impressionEventName
                and u11.current
                and u11.current.contentType == "Game" then
                if u11.current then
                    local analyticsData, join, v1, v2

                    if u11.current.contentType == "HeroUnit" then
                        analyticsData = a1.item.analyticsData
                            and a1.item.analyticsData.universeId ~= nil

                        if analyticsData then
                            v2 = {}

                            for i, j in u15.current or u48 do
                                join = Cryo.Dictionary.join
                                v1 = {
                                    isSponsored = SduiParsers.safeParseBoolean(j.adFlag, sduiContext, u30),
                                }

                                table.insert(v2, (join(j, v1)))
                            end

                            SendGameImpressions.sendFromTopicContents(sduiContext.dependencies.eventIngest, sduiContext.dependencies.appAnalytics, a1_2, v2, sduiContext.appPage, tostring(u11.current.collectionId), a1.index, a1.startRow, nil, nil, 1, false, "HeroUnit", nil)
                        end
                    elseif u11.current.contentType == "Game" then
                        analyticsData = a1.item.analyticsData
                            and a1.item.analyticsData.universeId ~= nil

                        if analyticsData then
                            v2 = {}

                            for k, n in u15.current or u48 do
                                join = Cryo.Dictionary.join
                                v1 = {
                                    isSponsored = SduiParsers.safeParseBoolean(n.adFlag, sduiContext, u30),
                                }

                                table.insert(v2, (join(n, v1)))
                            end

                            SendGameImpressions.sendFromTopicContents(sduiContext.dependencies.eventIngest, sduiContext.dependencies.appAnalytics, a1_2, v2, sduiContext.appPage, tostring(u11.current.collectionId), a1.index, a1.startRow, nil, nil, 1, false, "HeroUnit", nil)
                        end
                    end
                end

                reportUnifiedLoggingImpressions(sduiContext, a1_2, u15.current, u11.current)

                return
            end

            reportUnifiedLoggingImpressions(sduiContext, a1_2, u15.current, u11.current, a1.startRow, a1.impressionEventName, a1.skipItemImpressionsLog, u46)
        end,
        v4
    )
    local useMemo_3 = React.useMemo
    local v5 = {
        a1.item,
        a1.scrollViewPositionChangedSignal,
        a1.verticalScrollingFrameRef,
        u11,
        children,
        sduiContext,
        a1.pageSideMargin,
        a1.disableSelectionOrder,
        a1.selectionOrderBase,
    }
    local v6 = useMemo_3(
        function()
            -- Line: 247
            -- upvalues: a1 (val), React (upval), u30 (val), findAnalyticsField (upval), u48 (upval)
            -- upvalues: SduiBuilder (upval), sduiContext (val), u15 (val), SduiCollectionAnalyticsBuilder (upval)
            -- upvalues: FFlagSduiErrorPaths (upval), getSduiComponentWrapper (upval)
            local v1 = {}

            if a1.children then
                for i, j in a1.children do
                    v1[i] = (React.cloneElement(
                        j,
                        {parentAnalyticsContext = u30}
                    ))
                end
            end

            assert(v1, "result must exist")

            if a1.item then
                local v2 = findAnalyticsField
                local analyticsData = a1.item.analyticsData or u48
                v2 = v2("componentType", analyticsData)
                    or SduiBuilder.getComponentType(a1.componentConfig, sduiContext)
                local v3 = ("SingleItemCollection_%*"):format(v2)
                local v4 = {itemPosition = 1, itemComponentType = v2}
                u15.current[1] = (SduiCollectionAnalyticsBuilder.buildAndValidateItemAnalyticsData(sduiContext, a1.item.analyticsData, nil, v4, v2, nil, if not FFlagSduiErrorPaths then nil else a1.item.errorContext))
                local v5 = getSduiComponentWrapper(a1.item)
                v1[v3] = (React.createElement(
                    v5,
                    {
                        componentConfig = a1.item,
                        sduiContext = sduiContext,
                        parentAnalyticsContext = if not a1.item.__isClientBinding then u30 else nil,
                        extraLocalProps = {
                            index = 1,
                            scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal,
                            verticalScrollingFrameRef = a1.verticalScrollingFrameRef,
                            pageSideMargin = a1.pageSideMargin,
                            selectionOrder = if a1.disableSelectionOrder then nil else a1.selectionOrderBase,
                        },
                        debugName = v3,
                        localAnalyticsData = v4,
                    }
                ))
            end

            return v1
        end,
        v5
    )
    local createElement = React.createElement
    local v7 = {parentRef = a1.verticalScrollingFrameRef}
    local routeName = sduiContext.routeName or sduiContext.appPage
    v7.pageContext = routeName
    v7.impressionsTag = u46
    v7.scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal
    v7.sendImpressions = v3
    v7.dataUpdatedTimestamp = a1.sduiContext.dataUpdatedTimestamp

    return React.createElement(
        React.Fragment,
        nil,
        {
            Content = React.createElement(
                "Frame",
                {
                    ref = u50,
                    Position = position,
                    Size = size or UDim2.new(1, 0, 0, 0),
                    AutomaticSize = automaticSize or Enum.AutomaticSize.Y,
                    LayoutOrder = layoutOrder,
                    AnchorPoint = anchorPoint,
                    BackgroundTransparency = 1,
                    [React.Tag] = "data-testid=--sdui-single-item-collection",
                },
                v6
            ),
            ImpressionDetector = React.createElement(
                WaitForPropWrapper,
                {
                    waitForProp = a1.startRow,
                    maxUpdatesToDelay = a1.numUpdatesToDelayImpressions,
                    wrappedComponent = createElement(ScreenSizeImpressionsTracker, v7),
                }
            ),
        }
    )
end)