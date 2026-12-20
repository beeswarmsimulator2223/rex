-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.UXFlow.DynamicReport.DynamicReport
-- Decompile time: 14.02 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local UIBlox = require(Parent.UIBlox)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local FFlagAddThumbnailSelectorReport = SharedFlags.FFlagAddThumbnailSelectorReport
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local ScrollView = Foundation.ScrollView
local View = Foundation.View
local useLayerCollector = UIBlox.Core.Layout.LayerCollector.useLayerCollector

require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)
require(GenericAbuseReporting.Enums.AbuseVector)

local BeduiAnalytics = require(GenericAbuseReporting.Bedui.Utils.BeduiAnalytics)
local ReportFlowHandler = require(GenericAbuseReporting.Bedui.ReportFlowHandler)
local useAnalyticsContext = require(GenericAbuseReporting.Bedui.Provider.useAnalyticsContext)
local useOnScreenKeyboardHeight = require(GenericAbuseReporting.Common.useOnScreenKeyboardHeight)
local useScrollbarOffset = require(GenericAbuseReporting.Common.useScrollbarOffset)
local sendAnalyticsEvent = BeduiAnalytics.sendAnalyticsEvent
local TelemetryEventType = BeduiAnalytics.TelemetryEventType

return React.memo(function(a1)
    -- Line: 45
    -- upvalues: useLayerCollector (val), React (val), useScrollbarOffset (val), useOnScreenKeyboardHeight (val)
    -- upvalues: useLocalization (val), useAnalyticsContext (val), useSelector (val), sendAnalyticsEvent (val)
    -- upvalues: TelemetryEventType (val), PartialPageModal (val), View (val), ScrollView (val)
    -- upvalues: FFlagAddThumbnailSelectorReport (val), ReportFlowHandler (val)
    -- types: a1: table
    local absoluteSize = useLayerCollector().absoluteSize
    local v1, u11 = React.useBinding(Vector2.new(0, 0))
    local v2, u19 = React.useState(Vector2.new(0, 0))
    local v3, u27 = React.useState(Vector2.new(0, 0))
    local v4 = useScrollbarOffset(v2, v3)
    local v5 = useOnScreenKeyboardHeight()
    local isKeyboardShowing = v5.isKeyboardShowing
    local onScreenKeyboardHeight = v5.onScreenKeyboardHeight
    local keyboardPositionY = v5.keyboardPositionY
    local v6 = useLocalization({reportTitle = "Feature.ReportAbuse.Label.Report"})
    local u41 = useAnalyticsContext()
    local isReportSubmitted = u41.isReportSubmitted
    local u45 = useSelector(function(a1) -- Line: 64
        if a1.GlobalGuiInset then
            return a1.GlobalGuiInset.top
        end

        return 0
    end)
    local useMemo = React.useMemo
    local v7 = {isKeyboardShowing, keyboardPositionY, onScreenKeyboardHeight, absoluteSize.Y, u45}
    local u55 = useMemo(
        function()
            -- Line: 69
            -- upvalues: isKeyboardShowing (val), keyboardPositionY (val), u45 (val), absoluteSize (val)
            -- upvalues: onScreenKeyboardHeight (val)
            if not isKeyboardShowing then
                return 0
            end

            local v1 = absoluteSize.Y - (keyboardPositionY - u45)

            if v1 <= 0 then
                return 0
            end

            return (math.min(v1, onScreenKeyboardHeight))
        end,
        v7
    )
    local v8 = {isKeyboardShowing, u55}
    local v9 = React.useMemo(
        function() -- Line: 92; upvalues: isKeyboardShowing (val), u55 (val)
            if not isKeyboardShowing then
                return 0
            end

            return -u55
        end,
        v8
    )
    local useEffect = React.useEffect
    local v10 = {sendAnalyticsEvent, a1.abuseVector}

    useEffect(
        function() -- Line: 100; upvalues: sendAnalyticsEvent (upval), TelemetryEventType (upval), a1 (val)
            sendAnalyticsEvent({
                eventType = TelemetryEventType.Rendered,
                context = {abuseVector = a1.abuseVector},
            })
        end,
        v10
    )

    local useCallback = React.useCallback
    v10 = {isReportSubmitted, sendAnalyticsEvent, u41, a1.onClose}
    v7 = useCallback(
        function()
            -- Line: 109
            -- upvalues: isReportSubmitted (val), sendAnalyticsEvent (upval), TelemetryEventType (upval), u41 (val)
            -- upvalues: a1 (val)
            if not isReportSubmitted then
                sendAnalyticsEvent({eventType = TelemetryEventType.Abandoned, context = u41})
            end

            a1.onClose()
        end,
        v10
    )
    local createElement = React.createElement
    local v11 = {
        title = v6.reportTitle,
        screenSize = Vector2.new(absoluteSize.X, absoluteSize.Y),
        position = if not isKeyboardShowing then nil else UDim2.new(0.5, 0, 1, v9),
        anchorPoint = if not isKeyboardShowing then nil else Vector2.new(0.5, 1),
        onCloseClicked = v7,
    }
    local v12 = {}
    local createElement_2 = React.createElement
    local v13 = {}
    local createElement_3 = React.createElement
    local v14 = {
        Size = v1:map(function(a1) -- Line: 130; upvalues: absoluteSize (val), u55 (val); types: a1: userdata
            return UDim2.new(1, 0, 0, (math.min(absoluteSize.Y - u55 - 100, (math.ceil(a1.Y)))))
        end),
        scroll = {
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new(1, 0, 0, 0),
            ScrollingDirection = Enum.ScrollingDirection.Y,
            VerticalScrollBarInset = if not FFlagAddThumbnailSelectorReport then nil else Enum.ScrollBarInset.ScrollBar,
        },
        onAbsoluteCanvasSizeChanged = function(a1) -- Line: 146; upvalues: u19 (val); types: a1: userdata
            u19(a1.AbsoluteCanvasSize)
        end,
        onAbsoluteWindowSizeChanged = function(a1) -- Line: 149; upvalues: u27 (val); types: a1: userdata
            u27(a1.AbsoluteWindowSize)
        end,
    }
    local v15 = {}
    local createElement_4 = React.createElement
    local v16 = {tag = "auto-xy padding-x-xxsmall padding-top-medium"}
    local v17 = if not FFlagAddThumbnailSelectorReport then
        UDim2.new(0, -v4, 0, 0)
    else
        UDim2.new(0, 0, 0, 0)
    v16.Size = v17

    function v16.onAbsoluteSizeChanged(a1) -- Line: 157; upvalues: u11 (val); types: a1: userdata
        u11(a1.AbsoluteSize)
    end

    v15.Content = createElement_4(
        View,
        v16,
        {
            ReportFlowHandler = React.createElement(
                ReportFlowHandler,
                {
                    targetId = a1.targetId,
                    abuseVector = a1.abuseVector,
                    onSubmit = a1.onSubmit,
                    custom = a1.custom,
                }
            ),
        }
    )
    v13.ScrollView = createElement_3(ScrollView, v14, v15)
    v12.View = createElement_2(
        View,
        {tag = "size-full-0 auto-y"},
        v13
    )

    return createElement(PartialPageModal, v11, v12)
end)