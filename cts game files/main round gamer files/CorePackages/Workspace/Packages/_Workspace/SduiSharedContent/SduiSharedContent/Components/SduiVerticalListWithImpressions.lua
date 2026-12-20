-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiVerticalListWithImpressions
-- Decompile time: 22.34 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local React = require(Parent.React)

require(Parent.AppCommonLib)

local Impressions = require(Parent.Impressions)
local FrameBoundsImpressionsTracker = Impressions.FrameBoundsImpressionsTracker
local ImpressionsTagUtility = Impressions.ImpressionsTagUtility

require(Parent.UnifiedLogging)

local SduiCoreSystem = require(Parent.SduiCoreSystem)
local findAnalyticsField = SduiCoreSystem.findAnalyticsField
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper
local reportUnifiedLoggingImpressions = SduiCoreSystem.reportUnifiedLoggingImpressions
local SduiBuilder = SduiCoreSystem.SduiBuilder
local SduiCollectionAnalyticsBuilder = SduiCoreSystem.SduiCollectionAnalyticsBuilder
local SduiErrors = SduiCoreSystem.SduiErrors
local addSduiErrorContextFields = SduiCoreSystem.addSduiErrorContextFields
local SduiFeedContext = require(Parent.SduiSharedUtilities).SduiFeedContext
local SduiView = require(script.Parent.SduiView)
local useCollectionAnalyticsContext = require(script.Parent.useCollectionAnalyticsContext)
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppRespectClipAncestorImpressions = SharedFlags.FFlagLuaAppRespectClipAncestorImpressions
local FFlagSduiCarouselUseNestedImpressionsFeedContext = SharedFlags.FFlagSduiCarouselUseNestedImpressionsFeedContext
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local u56 = table.freeze({})

local function ImpressionTaggedSduiItem(a1)
    -- Line: 77
    -- upvalues: React (val), ImpressionsTagUtility (val), getSduiComponentWrapper (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local useEffect = React.useEffect
    local v1 = {a1.impressionsTag, a1.index}

    useEffect(
        function() -- Line: 80; upvalues: a1 (val), ImpressionsTagUtility (upval), u4 (val)
            if not a1.impressionsTag then
                return
            end

            ImpressionsTagUtility.AddTag(u4, a1.impressionsTag, a1.index)

            return function() -- Line: 85; upvalues: ImpressionsTagUtility (upval), u4 (upval), a1 (upval)
                ImpressionsTagUtility.RemoveTag(u4, a1.impressionsTag, a1.index)
            end
        end,
        v1
    )

    local useCallback = React.useCallback
    v1 = {a1.impressionsTag, a1.index}
    local v2 = useCallback(
        function(a1_2) -- Line: 90; upvalues: u4 (val), a1 (val), ImpressionsTagUtility (upval)
            u4.current = a1_2

            if a1_2 and a1.impressionsTag then
                ImpressionsTagUtility.AddTag(u4, a1.impressionsTag, a1.index)
            end
        end,
        v1
    )
    local v3 = getSduiComponentWrapper(a1.item)
    local createElement = React.createElement
    local v4 = {
        BackgroundTransparency = 1,
        ref = v2,
        LayoutOrder = a1.index,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {
        componentConfig = a1.item,
        sduiContext = a1.sduiContext,
        parentAnalyticsContext = if not a1.item.__isClientBinding then a1.collectionAnalyticsContext else nil,
        extraLocalProps = {
            index = a1.index,
            layoutOrder = a1.index,
            scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal,
            verticalScrollingFrameRef = a1.verticalScrollingFrameRef,
        },
    }
    local v7 = if not a1.debugName then
        ("Item_%*"):format(a1.index)
    else
        ("%*.Item_%*"):format(a1.debugName, a1.index)
    v6.debugName = v7
    v6.localAnalyticsData = a1.localAnalyticsData
    v5.Item = createElement_2(v3, v6)

    return createElement("Frame", v4, v5)
end

local function resolveImpressionsTag(a1, a2, a3, a4, a5, a6)
    -- Line: 123
    -- upvalues: SduiErrors (val)
    -- types: a1: table, a3: string?, a4: string?, a5: number
    local current = a1.current

    if not current then
        a6.dependencies.logger.reportError(
            SduiErrors.SduiErrorType.GetImpressionsTagMissingCollectionData,
            {name = a4},
            a6.appPage
        )
        return nil
    end

    local collectionComponentType = current.collectionComponentType

    if not collectionComponentType then
        a6.dependencies.logger.reportError(
            SduiErrors.SduiErrorType.GetImpressionsTagMissingCollectionComponentType,
            {name = a4},
            a6.appPage
        )

        collectionComponentType = a2
    end

    local collectionId = current.collectionId

    if collectionId ~= nil and collectionId ~= -1 then
        return (("%*_%*_%*_%*_%*"):format(a4, collectionComponentType, a3, collectionId, a5))
    end

    a6.dependencies.logger.reportError(
        SduiErrors.SduiErrorType.GetImpressionsTagMissingCollectionId,
        {name = a4},
        a6.appPage
    )

    return nil
end

return React.memo(function(a1)
    -- Line: 165
    -- upvalues: u56 (val), React (val), SduiFeedContext (val), FFlagSduiCarouselUseNestedImpressionsFeedContext (val)
    -- upvalues: findAnalyticsField (val), SduiBuilder (val), useCollectionAnalyticsContext (val)
    -- upvalues: resolveImpressionsTag (val), SduiParseHelpers (val), SduiErrors (val)
    -- upvalues: reportUnifiedLoggingImpressions (val), FFlagSduiErrorPaths (val), addSduiErrorContextFields (val)
    -- upvalues: SduiCollectionAnalyticsBuilder (val), ImpressionTaggedSduiItem (val), getSduiComponentWrapper (val)
    -- upvalues: SduiView (val), FrameBoundsImpressionsTracker (val), FFlagLuaAppRespectClipAncestorImpressions (val)
    -- types: a1: table
    local sduiContext = a1.sduiContext
    local items = a1.items

    if not items then
        items = u56
    end

    local v1 = #items
    local v2 = React.useContext(SduiFeedContext)
    local scrollViewPositionChangedSignal = v2.scrollViewPositionChangedSignal

    if not scrollViewPositionChangedSignal then
        scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal
    end

    local verticalScrollingFrameRef = v2.verticalScrollingFrameRef

    if not verticalScrollingFrameRef then
        verticalScrollingFrameRef = a1.verticalScrollingFrameRef
    end

    local v3 = React.useRef(nil)
    local v4 = (if not FFlagSduiCarouselUseNestedImpressionsFeedContext then
        nil
    else
        v2.impressionsParentScrollingFrameRef)
        or v3
    local u49 = findAnalyticsField("componentType", a1.analyticsContext.analyticsData or u56)

    if not u49 then
        u49 = SduiBuilder.getComponentType(a1.componentConfig, sduiContext)
    end

    local u67, u68 = useCollectionAnalyticsContext(a1.analyticsContext, u49, 1, v1, sduiContext, a1.startRow, a1.componentConfig.__isClientBinding)
    local u72 = React.useRef({})
    local routeName = sduiContext.routeName or sduiContext.appPage
    local u89 = resolveImpressionsTag(u68, u49, routeName, a1.debugName, a1.index or 0, sduiContext)
    local useCallback = React.useCallback
    local v5 = {
        items,
        sduiContext,
        u72,
        u68,
        u67,
        u49,
        u89,
        a1.startRow,
        a1.impressionEventName,
        a1.skipItemImpressionsLog,
    }
    local v6 = useCallback(
        function(a1_2)
            -- Line: 215
            -- upvalues: items (val), u67 (val), SduiParseHelpers (upval), sduiContext (val), SduiErrors (upval)
            -- upvalues: u49 (val), u89 (val), reportUnifiedLoggingImpressions (upval), u72 (val), u68 (val), a1 (val)
            -- types: a1_2: table
            if #items ~= 0 then
                reportUnifiedLoggingImpressions(sduiContext, a1_2, u72.current, u68.current, a1.startRow, a1.impressionEventName, a1.skipItemImpressionsLog, u89)
                return
            end

            if a1_2 and #a1_2 > 0 then
                sduiContext.dependencies.logger.reportError(
                    SduiErrors.SduiErrorType.FailedToLogImpressions,
                    {
                        componentType = u49,
                        name = u89,
                        message = ("Failed to log impressions. No configs. indexes: %* analytics: %*"):format(table.concat(a1_2, ","), if not u67 then nil else SduiParseHelpers.stringifyValue(u67.analyticsData)),
                    },
                    sduiContext.appPage
                )
            end
        end,
        v5
    )
    local useMemo = React.useMemo
    local v7 = {
        items,
        sduiContext,
        u67,
        u49,
        scrollViewPositionChangedSignal,
        verticalScrollingFrameRef,
        u89,
        a1.debugName,
    }
    local v8 = useMemo(
        function()
            -- Line: 256
            -- upvalues: items (val), sduiContext (val), SduiErrors (upval), u49 (val), u89 (val)
            -- upvalues: findAnalyticsField (upval), u56 (upval), SduiBuilder (upval), FFlagSduiErrorPaths (upval)
            -- upvalues: addSduiErrorContextFields (upval), SduiCollectionAnalyticsBuilder (upval), React (upval)
            -- upvalues: ImpressionTaggedSduiItem (upval), a1 (val), u67 (val), scrollViewPositionChangedSignal (val)
            -- upvalues: verticalScrollingFrameRef (val), u72 (val)
            local analyticsData, analyticsData_2, buildAndValidateItemAnalyticsData, errorContext, v1, v2, v3
            local v4 = {}
            local v5 = {}
            local v6 = nil
            local v7 = nil

            for i, j in items, v6, v7 do
                if j then
                    v1 = findAnalyticsField
                    analyticsData = j.analyticsData or u56
                    v1 = v1("componentType", analyticsData)
                        or SduiBuilder.getComponentType(j, sduiContext)

                    if v1 then
                        v2 = {itemPosition = i, itemComponentType = v1, componentType = v1}
                        buildAndValidateItemAnalyticsData = SduiCollectionAnalyticsBuilder.buildAndValidateItemAnalyticsData
                        analyticsData_2 = j.analyticsData
                        errorContext = if not FFlagSduiErrorPaths then nil else j.errorContext
                        v5[i] = (buildAndValidateItemAnalyticsData(sduiContext, analyticsData_2, nil, v2, v1, nil, errorContext))
                        v3 = ("Item_%*"):format(i)
                        v4[v3] = (React.createElement(
                            ImpressionTaggedSduiItem,
                            {
                                item = j,
                                index = i,
                                debugName = a1.debugName,
                                impressionsTag = u89,
                                sduiContext = sduiContext,
                                collectionAnalyticsContext = u67,
                                localAnalyticsData = v2,
                                scrollViewPositionChangedSignal = scrollViewPositionChangedSignal,
                                verticalScrollingFrameRef = verticalScrollingFrameRef,
                            }
                        ))
                    else
                        v2 = {
                            componentType = u49,
                            name = u89,
                            message = ("Nil componentType in SduiVerticalListWithImpressions at index %*"):format(i),
                        }

                        if FFlagSduiErrorPaths then
                            addSduiErrorContextFields(v2, j.errorContext)
                        end

                        sduiContext.dependencies.logger.reportError(SduiErrors.SduiErrorType.NilComponentType, v2, sduiContext.appPage)
                    end
                else
                    sduiContext.dependencies.logger.reportError(
                        SduiErrors.SduiErrorType.NilItem,
                        {
                            componentType = u49,
                            name = u89,
                            message = ("Nil item in SduiVerticalListWithImpressions at index %*"):format(i),
                        },
                        sduiContext.appPage
                    )
                end
            end

            u72.current = v5

            return v4
        end,
        v7
    )

    if not a1.view then
        v5 = React.createElement(
            SduiView,
            {containerRef = v3, layoutOrder = a1.layoutOrder},
            v8
        )
    else
        v7 = getSduiComponentWrapper(a1.view)
        v5 = React.createElement(
            v7,
            {
                componentConfig = a1.view,
                sduiContext = sduiContext,
                parentAnalyticsContext = if not a1.view.__isClientBinding then u67 else nil,
                debugName = if not a1.debugName then "View" else ("%*.View"):format(a1.debugName),
                extraLocalProps = {containerRef = v3, children = v8, layoutOrder = a1.layoutOrder},
            }
        )
    end

    local createElement_3 = React.createElement
    local Fragment = React.Fragment
    local v9 = {Content = v5}
    v9.ImpressionDetector = if not u89 then
        nil
    else
        React.createElement(
            FrameBoundsImpressionsTracker,
            {
                parentRef = v4,
                pageContext = routeName,
                impressionsTag = u89,
                scrollViewPositionChangedSignal = scrollViewPositionChangedSignal,
                sendImpressions = v6,
                dataUpdatedTimestamp = sduiContext.dataUpdatedTimestamp,
                respectClipAncestors = if not FFlagLuaAppRespectClipAncestorImpressions then nil else a1.respectClipAncestors,
            }
        )

    return createElement_3(Fragment, nil, v9)
end)