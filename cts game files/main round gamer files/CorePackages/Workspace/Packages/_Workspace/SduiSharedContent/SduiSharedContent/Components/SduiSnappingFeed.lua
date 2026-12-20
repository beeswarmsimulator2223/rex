-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiSnappingFeed
-- Decompile time: 19.75 ms

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local GuiService = game:GetService("GuiService")
local React = require(Parent.React)
local AppCommonLib = require(Parent.AppCommonLib)
local Foundation = require(Parent.Foundation)
local Responsive = require(Parent.Responsive)

require(Parent.SduiCompat)

local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SnapScroll = require(Parent.SnapScroll)
local findAnalyticsField = SduiCoreSystem.findAnalyticsField
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper
local SduiBuilder = SduiCoreSystem.SduiBuilder
local SduiErrors = SduiCoreSystem.SduiErrors
local FFlagSnapScrollOnSnapStart = SnapScroll.FFlagSnapScrollOnSnapStart
local useSnapScroll = SnapScroll.useSnapScroll
local FFlagSnapScrollInputModeSwitchFix = SnapScroll.FFlagSnapScrollInputModeSwitchFix
local FFlagSnapScrollFocusNavInput = SnapScroll.FFlagSnapScrollFocusNavInput
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens
local useSnappingFeedFocusPaging = require(SduiSharedContent.Components.useSnappingFeedFocusPaging).useSnappingFeedFocusPaging
local SduiFeedContext = require(Parent.SduiSharedUtilities).SduiFeedContext
local useSnappingFeedImpressions = require(SduiSharedContent.Components.useSnappingFeedImpressions)
local FIntSduiSnappingFeedDragDistancePercent = require(SduiSharedContent.Flags.FIntSduiSnappingFeedDragDistancePercent)
local FIntSduiSnappingFeedFlickVelocity = require(SduiSharedContent.Flags.FIntSduiSnappingFeedFlickVelocity)
local u67 = table.freeze({})
local u70 = table.freeze({})
local u82 = table.freeze({
    flickVelocity = math.max(FIntSduiSnappingFeedFlickVelocity, 1),
    distanceFraction = math.max(FIntSduiSnappingFeedDragDistancePercent, 1) / 100,
})

local function SnappingFeedPage(a1)
    -- Line: 81
    -- upvalues: React (val), getSduiComponentWrapper (val), FFlagSnapScrollFocusNavInput (val)
    -- types: a1: table
    local index = a1.index
    local registerPage = a1.registerPage
    local v1 = {index, registerPage}
    local v2 = React.useCallback(
        function(a1) -- Line: 84; upvalues: registerPage (val), index (val); types: a1: userdata?
            registerPage(index, a1)
        end,
        v1
    )
    local v3 = getSduiComponentWrapper(a1.config)
    local createElement = React.createElement
    local v4 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        SelectionGroup = true,
        ref = v2,
        Size = UDim2.new(1, 0, 0, a1.pageHeight),
        Position = UDim2.fromOffset(0, (index - 1) * (a1.pageHeight + a1.gap)),
    }
    v4.SelectionBehaviorUp = if not FFlagSnapScrollFocusNavInput then
        nil
    else
        if not a1.stopsFocusAtTop then nil else Enum.SelectionBehavior.Stop
    v4.SelectionBehaviorDown = if not FFlagSnapScrollFocusNavInput then
        nil
    else
        if not a1.stopsFocusAtBottom then nil else Enum.SelectionBehavior.Stop

    return createElement(
        "Frame",
        v4,
        {
            Item = React.createElement(
                v3,
                {
                    debugName = ("%*.Page_%*"):format(a1.debugName, index),
                    componentConfig = a1.config,
                    sduiContext = a1.sduiContext,
                    localAnalyticsData = {
                        feedItemPosition = index,
                        itemComponentType = a1.componentType,
                        componentType = a1.componentType,
                        collectionPosition = index,
                    },
                    extraLocalProps = {index = index},
                }
            ),
        }
    )
end

return React.memo(function(a1)
    -- Line: 123
    -- upvalues: u67 (val), useTokens (val), React (val), AppCommonLib (val), Responsive (val), usePreferences (val)
    -- upvalues: FFlagSnapScrollOnSnapStart (val), useSnappingFeedImpressions (val), useSnapScroll (val)
    -- upvalues: FFlagSnapScrollInputModeSwitchFix (val), u82 (val), FFlagSnapScrollFocusNavInput (val)
    -- upvalues: useSnappingFeedFocusPaging (val), GuiService (val), findAnalyticsField (val), u70 (val)
    -- upvalues: SduiBuilder (val), SduiErrors (val), SnappingFeedPage (val), SduiFeedContext (val)
    -- types: a1: table
    local v1, v2, v3, v4
    local sduiContext = a1.sduiContext
    local feedItems = a1.feedItems or u67
    local v5 = a1.debugName or "SnappingFeed"
    local v6 = math.max(a1.gapBetweenFeedItems or 0, 0)
    local v7 = useTokens()
    local v8, u18 = React.useState(nil)
    local u547 = React.useRef(nil)
    local v9, u27 = React.useState(0)
    local u595 = React.useCallback(
        function(a1) -- Line: 136; upvalues: u547 (val), u18 (val), u27 (val); types: a1: userdata?
            u547.current = a1
            u18(a1)

            if a1 then
                u27(a1.AbsoluteSize.Y)
            end
        end,
        {}
    )
    local v10 = React.useCallback(
        function(a1) -- Line: 144; upvalues: u27 (val); types: a1: userdata
            u27(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local v11 = React.useRef(nil)

    if v11.current == nil then
        v11.current = AppCommonLib.Signal.new()
    end

    local current = v11.current
    local v12 = {current}
    local v13 = React.useCallback(
        function() -- Line: 153; upvalues: current (val)
            current:fire()
        end,
        v12
    )
    v12 = Responsive.usePreferredInput() == Responsive.Input.Touch
    local reducedMotion = usePreferences().reducedMotion
    local onActiveItemChanged = a1.onActiveItemChanged
    local v14 = {onActiveItemChanged}
    local v15 = React.useCallback(
        function(a1) -- Line: 164; upvalues: onActiveItemChanged (val); types: a1: number
            if onActiveItemChanged then
                onActiveItemChanged(
                    nil,
                    nil,
                    {activeIndex = a1}
                )
            end
        end,
        v14
    )
    local v16 = #feedItems
    v14 = if not FFlagSnapScrollOnSnapStart then
        nil
    else
        useSnappingFeedImpressions({sduiContext = sduiContext, feedItems = feedItems, scrollingFrame = v8})
    local v17 = useSnapScroll({
        scrollingFrame = v8,
        count = v16,
        distanceBetweenItemStarts = if not (v9 > 0) then 0 else v9 + v6,
        initialIndex = a1.initialIndex,
        nativeScrollEnabled = v12,
        nativeScrollFollowsTouch = if not FFlagSnapScrollInputModeSwitchFix then nil else true,
        animated = not reducedMotion,
        releaseConfig = u82,
        onActiveIndexChanged = v15,
        onSnapStart = v14,
    })
    local scrollToIndex = v17.scrollToIndex
    local u133 = React.useRef({})
    local v18 = React.useCallback(
        function(a1, a2) -- Line: 196; upvalues: u133 (val); types: a1: number, a2: userdata?
            if a2 then
                u133.current[a1] = a2
                return
            end

            u133.current[a1] = nil
        end,
        {}
    )
    local v19 = nil

    if FFlagSnapScrollFocusNavInput then
        v3 = {u595}
        v2 = React.useCallback(
            function(a1) -- Line: 208; upvalues: u595 (val); types: a1: userdata?
                u595(if not a1 then nil else if not a1:IsA("ScrollingFrame") then nil else a1)
            end,
            v3
        )
        v3 = {pageFramesRef = u133}
        local getTargetIndex = v17.getTargetIndex or v17.getActiveIndex
        v3.getDisplayedIndex = getTargetIndex
        v3.scrollToIndex = scrollToIndex
        v3.scrollingFrameRef = v2
        v19 = useSnappingFeedFocusPaging(v3)
    end

    if not FFlagSnapScrollFocusNavInput then
        v3 = {scrollToIndex}
        React.useEffect(
            function() -- Line: 223; upvalues: u133 (val), scrollToIndex (val), GuiService (upval)
                local function onSelectionChanged(a1)
                    -- Line: 224
                    -- upvalues: u133 (upval), scrollToIndex (upval)
                    -- types: a1: userdata?
                    if a1 == nil then
                        return
                    end

                    for i, j in u133.current do
                        if a1 ~= j and not a1:IsDescendantOf(j) then
                            continue
                        end

                        scrollToIndex(i)

                        return
                    end
                end

                local u9 = (GuiService:GetPropertyChangedSignal("SelectedObject")):Connect(function()
                    -- Line: 236
                    -- upvalues: onSelectionChanged (val), GuiService (upval)
                    onSelectionChanged(GuiService.SelectedObject)
                end)
                local u18 = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(function()
                    -- Line: 239
                    -- upvalues: onSelectionChanged (val), GuiService (upval)
                    onSelectionChanged(GuiService.SelectedCoreObject)
                end)

                return function() -- Line: 242; upvalues: u9 (val), u18 (val)
                    u9:Disconnect()
                    u18:Disconnect()
                end
            end,
            v3
        )
    end

    v2 = nil
    local v20 = nil

    if not FFlagSnapScrollFocusNavInput or not (v9 > 0) then
        v1 = a1
    else
        local analyticsData
        local v21 = nil
        v4 = nil
        v1 = a1

        for i, j in feedItems, v21, v4 do
            analyticsData = j.analyticsData or u70

            if findAnalyticsField("componentType", analyticsData)
                or SduiBuilder.getComponentType(j, sduiContext) then
                v2 = v2 or i
                v20 = i
            end
        end
    end

    v3 = {}

    if v9 > 0 then
        local analyticsData_2, createElement, v22, v23, v24
        v4 = nil
        local v25 = nil

        for k, n in feedItems, v4, v25 do
            analyticsData_2 = n.analyticsData or u70
            v22 = findAnalyticsField("componentType", analyticsData_2)
                or SduiBuilder.getComponentType(n, sduiContext)

            if v22 then
                v23 = ("Page_%*_%*"):format(k, v22)
                createElement = React.createElement
                v24 = {config = n, componentType = v22, index = k}
                v24.stopsFocusAtTop = if not FFlagSnapScrollFocusNavInput then nil else k ~= v2
                v24.stopsFocusAtBottom = if not FFlagSnapScrollFocusNavInput then nil else k ~= v20
                v24.pageHeight = v9
                v24.gap = v6
                v24.sduiContext = sduiContext
                v24.debugName = v5
                v24.registerPage = v18
                v3[v23] = (createElement(SnappingFeedPage, v24))
            else
                sduiContext.dependencies.logger.reportError(
                    SduiErrors.SduiErrorType.NilComponentType,
                    {
                        componentType = "SnappingFeed",
                        name = v5,
                        message = ("Nil componentType in SnappingFeed at index %*"):format(k),
                    },
                    sduiContext.appPage
                )
            end
        end
    end

    local backgroundStyle = v1.backgroundStyle or v7.Color.Surface.Surface_0

    return React.createElement(
        SduiFeedContext.Provider,
        {
            value = React.useMemo(
                function() -- Line: 300; upvalues: current (val), u547 (val)
                    return {scrollViewPositionChangedSignal = current, verticalScrollingFrameRef = u547}
                end,
                {current}
            ),
        },
        {
            Scroll = React.createElement(
                "ScrollingFrame",
                {
                    ref = if not FFlagSnapScrollFocusNavInput then u595 else v19,
                    LayoutOrder = v1.layoutOrder,
                    Size = UDim2.fromScale(1, 1),
                    CanvasSize = UDim2.fromOffset(0, if not (v16 > 0) then 0 else v16 * v9 + (v16 - 1) * v6),
                    BackgroundColor3 = backgroundStyle.Color3,
                    BackgroundTransparency = backgroundStyle.Transparency,
                    BorderSizePixel = 0,
                    ScrollBarThickness = 0,
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                    ScrollingEnabled = v12,
                    ElasticBehavior = Enum.ElasticBehavior.Never,
                    Selectable = false,
                    [React.Change.AbsoluteSize] = v10,
                    [React.Change.CanvasPosition] = v13,
                },
                v3
            ),
        }
    )
end)