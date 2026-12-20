-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.Feedback
-- Decompile time: 9.90 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local Motion = require(Parent.Motion)
local React = require(Parent.React)
local AlertSeverity = Foundation.Enums.AlertSeverity
local FeedbackAlert = Foundation.FeedbackAlert
local View = Foundation.View
local AbuseReportAnalyticsContext = require(GenericAbuseReporting.BeduiV2.Analytics.AbuseReportAnalyticsContext)
local TelemetryEventType = (require(GenericAbuseReporting.BeduiV2.Analytics.analyticsService)).TelemetryEventType
local useAbuseReportAnalytics = AbuseReportAnalyticsContext.useAbuseReportAnalytics
local FFlagAbuseReportImproveErrorEvents = require(GenericAbuseReporting.Flags.FFlagAbuseReportImproveErrorEvents)
local u49 = Motion.createState(
    {groupTransparency = 1, sizeY = 0, position = UDim2.new(0, 0, -0.5, 0)},
    {
        default = Motion.transition(
            Motion.TransitionPreset.Default,
            {duration = 0.15}
        ),
    }
)
local u50 = {
    error = AlertSeverity.Error,
    warning = AlertSeverity.Warning,
    info = AlertSeverity.Info,
    success = AlertSeverity.Success,
}

return React.memo(function(a1)
    -- Line: 47
    -- upvalues: Motion (val), u49 (val), React (val), useAbuseReportAnalytics (val), u50 (val)
    -- upvalues: TelemetryEventType (val), FFlagAbuseReportImproveErrorEvents (val), View (val), FeedbackAlert (val)
    -- upvalues: AlertSeverity (val)
    -- types: a1: table
    local u3 = Motion.usePresence()
    local v1, u8 = Motion.useMotion(u49)
    local u12 = React.useRef(0)
    local u16 = React.useRef(u3.isPresent)
    local sendEvent = useAbuseReportAnalytics().sendEvent
    local useEffect = React.useEffect
    local v2 = {a1.severity, sendEvent}

    useEffect(
        function()
            -- Line: 54
            -- upvalues: u50 (upval), a1 (val), sendEvent (val), TelemetryEventType (upval)
            -- upvalues: FFlagAbuseReportImproveErrorEvents (upval)
            if not u50[a1.severity] then
                sendEvent({
                    sub_event_type = TelemetryEventType.Error,
                    error_detail = if not FFlagAbuseReportImproveErrorEvents then
                        {
                            error_message = "feedback missing correct severity, received type: " .. tostring(a1.severity),
                        }
                    else
                        {
                            error_message = "feedback missing correct severity",
                            error_metadata = {received_severity = a1.severity},
                        },
                })
            end
        end,
        v2
    )

    local useEffect_2 = React.useEffect
    v2 = {u3.isPresent}

    useEffect_2(
        function() -- Line: 73; upvalues: u16 (val), u3 (val)
            u16.current = u3.isPresent
        end,
        v2
    )

    local useEffect_3 = React.useEffect
    v2 = {u3.isPresent, u8, u3.onExitComplete, a1.bottomMargin}

    useEffect_3(
        function() -- Line: 77; upvalues: u3 (val), u12 (val), u8 (val), a1 (val)
            if not u3.isPresent then
                u8(
                    {groupTransparency = 1, sizeY = 0, position = UDim2.new(0, 0, -0.5, 0)},
                    {
                        onAnimationComplete = function(a1) -- Line: 92; upvalues: u3 (upval)
                            if a1 == true then
                                u3.onExitComplete()
                            end
                        end,
                    }
                )
                return
            end

            if not (0 < u12.current) then
                return
            end

            u8({
                groupTransparency = 0,
                position = UDim2.new(0, 0, 0, 1),
                sizeY = u12.current + 2 + (a1.bottomMargin or 0),
            })
        end,
        v2
    )

    local useCallback = React.useCallback
    v2 = {u8, a1.bottomMargin}
    local v3 = useCallback(
        function(a1_2) -- Line: 101; upvalues: u12 (val), u16 (val), u8 (val), a1 (val)
            local Y = a1_2.AbsoluteSize.Y

            if not (Y <= 0) and Y ~= u12.current then
                u12.current = Y

                if u16.current then
                    u8({
                        groupTransparency = 0,
                        position = UDim2.new(0, 0, 0, 1),
                        sizeY = Y + 2 + (a1.bottomMargin or 0),
                    })
                end
            end
        end,
        v2
    )
    local maxWidth = a1.maxWidth
    local createElement = React.createElement
    local v4 = {
        ClipsDescendants = true,
        Size = v1.sizeY:map(function(a1) -- Line: 120; upvalues: maxWidth (val); types: a1: number
            if maxWidth ~= nil then
                return UDim2.new(0, maxWidth, 0, a1)
            end

            return UDim2.new(1, 0, 0, a1)
        end),
        LayoutOrder = a1.layoutOrder,
    }
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        GroupTransparency = v1.groupTransparency,
        Position = v1.position,
        [React.Change.AbsoluteSize] = v3,
    }
    local v7 = {
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, 1),
                PaddingBottom = UDim.new(0, 1),
                PaddingLeft = UDim.new(0, 1),
                PaddingRight = UDim.new(0, 1),
            }
        ),
    }
    local createElement_4 = React.createElement
    local v8 = {}
    local Info = u50[a1.severity] or AlertSeverity.Info
    v8.severity = Info
    v8.title = a1.title
    v8.subtitle = a1.subtitle
    v8.onClose = a1.onClose
    v7.Alert = createElement_4(FeedbackAlert, v8)
    v5.Content = createElement_2("CanvasGroup", v6, v7)

    return createElement(View, v4, v5)
end)