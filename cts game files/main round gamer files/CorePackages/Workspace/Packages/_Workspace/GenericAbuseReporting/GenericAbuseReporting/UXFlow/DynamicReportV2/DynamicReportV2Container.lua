-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.UXFlow.DynamicReportV2.DynamicReportV2Container
-- Decompile time: 23.40 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local CoreGui = game:GetService("CoreGui")
local Dash = require(Parent.Dash)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local InlineEventType = require(Parent.OnPlatformSurveys.InlineEventType)
local InlineSurvey = require(Parent.OnPlatformSurveys.InlineSurvey)
local SurveyEventPublisher = require(Parent.OnPlatformSurveys.SurveyEventPublisher)
local WebViewEventType = require(Parent.OnPlatformSurveys.WebViewEventType)
local DialogSize = Foundation.Enums.DialogSize
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local OverlayProvider = Foundation.OverlayProvider
local Sheet = Foundation.Sheet
local useIsSpatial = Responsive.useIsSpatial
local AbuseReportErrorBoundary = require(GenericAbuseReporting.BeduiV2.Components.AbuseReportErrorBoundary)

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local AbuseVector = require(GenericAbuseReporting.Enums.AbuseVector)
local analyticsService = require(GenericAbuseReporting.BeduiV2.Analytics.analyticsService)
local DynamicReportV2Error = require(script.Parent.DynamicReportV2Error)
local DynamicReportV2Loading = require(script.Parent.DynamicReportV2Loading)
local fetchConfigWithAttributes = require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.fetchConfigWithAttributes)
local getNewRunId = require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.reducer).getNewRunId
local AbuseReportContent = require(script.Parent.AbuseReportContent)
local sendBoundaryErrorTelemetry = require(GenericAbuseReporting.BeduiV2.Analytics.sendBoundaryErrorTelemetry)
local useFocusNavigationRefs = require(GenericAbuseReporting.BeduiV2.Hooks.FocusNavigation.useFocusNavigationRefs)
local useVrOverlay = require(GenericAbuseReporting.BeduiV2.Hooks.useVrOverlay)
local formatErrorDetailForAnalytics = analyticsService.formatErrorDetailForAnalytics
local sendAnalyticsEvent = analyticsService.sendAnalyticsEvent
local TelemetryEventType = analyticsService.TelemetryEventType
local u128 = game:DefineFastFlag("FixDynamicReportV2VRAsync", false)
local FFlagEnableInlineSurveyOnUserReport = require(Parent.SharedFlags).FFlagEnableInlineSurveyOnUserReport
local FFlagSurvBloxEventTypeEnabled = require(Parent.SharedFlags).FFlagSurvBloxEventTypeEnabled
local FFlagAbuseReportAttributes = require(Parent.SharedFlags).FFlagAbuseReportAttributes
local FFlagAbuseReportImproveErrorEvents = require(GenericAbuseReporting.Flags.FFlagAbuseReportImproveErrorEvents)

return React.memo(function(a1)
    -- Line: 73
    -- upvalues: useRoactService (val), RoactNetworking (val), React (val), FFlagAbuseReportAttributes (val)
    -- upvalues: FFlagEnableInlineSurveyOnUserReport (val), Dash (val), fetchConfigWithAttributes (val)
    -- upvalues: sendAnalyticsEvent (val), TelemetryEventType (val), getNewRunId (val)
    -- upvalues: FFlagAbuseReportImproveErrorEvents (val), formatErrorDetailForAnalytics (val)
    -- upvalues: FFlagSurvBloxEventTypeEnabled (val), SurveyEventPublisher (val), WebViewEventType (val)
    -- upvalues: AbuseVector (val), sendBoundaryErrorTelemetry (val), useFocusNavigationRefs (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), CoreGui (val), useIsSpatial (val), u128 (val)
    -- upvalues: useVrOverlay (val), Sheet (val), DialogSize (val), AbuseReportErrorBoundary (val)
    -- upvalues: AbuseReportContent (val), DynamicReportV2Loading (val), DynamicReportV2Error (val)
    -- upvalues: OverlayProvider (val), InlineSurvey (val), InlineEventType (val)
    -- types: a1: table
    local v1, v2
    local u3 = useRoactService(RoactNetworking)
    local v3, u8 = React.useState(nil)
    local v4, u13 = React.useState(false)
    local v5, u18 = React.useState(true)
    local analyticsTargetId = if not FFlagAbuseReportAttributes then
        a1.targetId
    else
        a1.analyticsTargetId
    local u29 = nil

    if FFlagAbuseReportAttributes then
        u29 = React.useRef(analyticsTargetId)
        u29.current = analyticsTargetId
    end

    local v6 = nil
    local u40 = nil
    local u45 = nil

    if FFlagEnableInlineSurveyOnUserReport then
        local v7
        v7, v1 = React.useState(false)
        v6 = v7
        u40 = v1
        u45 = React.useRef(false)
    end

    local attributes = if not FFlagAbuseReportAttributes then a1.targetId else a1.attributes

    if FFlagAbuseReportAttributes then
        v1 = React.useRef(a1.attributes)

        if not Dash.shallowEqual(v1.current, a1.attributes) then
            v1.current = a1.attributes
        end

        attributes = v1.current or false
    end

    local useEffect = React.useEffect
    local v8 = {u3, a1.abuseVector, attributes}

    useEffect(
        function()
            -- Line: 106
            -- upvalues: fetchConfigWithAttributes (upval), u3 (val), a1 (val), FFlagAbuseReportAttributes (upval)
            -- upvalues: u8 (val), sendAnalyticsEvent (upval), u29 (ref), TelemetryEventType (upval), u13 (val)
            -- upvalues: getNewRunId (upval), FFlagAbuseReportImproveErrorEvents (upval)
            -- upvalues: formatErrorDetailForAnalytics (upval), Dash (upval)
            local u0 = false
            local UnixTimestampMillis = DateTime.now().UnixTimestampMillis

            ;((fetchConfigWithAttributes(
                u3,
                a1.abuseVector,
                if not FFlagAbuseReportAttributes then {targetId = a1.targetId} else a1.attributes
            )):andThen(function(a1_2)
                -- Line: 118
                -- upvalues: u0 (ref), UnixTimestampMillis (val), u8 (upval), sendAnalyticsEvent (upval), a1 (upval)
                -- upvalues: FFlagAbuseReportAttributes (upval), u29 (upval), TelemetryEventType (upval)
                if u0 then
                    return
                end

                local responseBody = a1_2.responseBody
                local v1 = DateTime.now().UnixTimestampMillis - UnixTimestampMillis

                u8(responseBody)

                local v2 = sendAnalyticsEvent
                local v3 = {run_id = "unknown", total_duration = 0, abuse_vector = a1.abuseVector}
                local current = if not FFlagAbuseReportAttributes then a1.targetId else u29.current
                v3.target_id = current
                v3.path = {}
                v3.config_name = responseBody.name

                v2(
                    v3,
                    {
                        sub_event_type = TelemetryEventType.ConfigLoaded,
                        config_load_detail = {cache_hit = false, retry_count = 0, load_duration_ms = v1},
                    }
                )
            end)):catch(function(a1_2)
                -- Line: 143
                -- upvalues: u0 (ref), u13 (upval), sendAnalyticsEvent (upval), a1 (upval)
                -- upvalues: FFlagAbuseReportAttributes (upval), u29 (upval), getNewRunId (upval)
                -- upvalues: TelemetryEventType (upval), FFlagAbuseReportImproveErrorEvents (upval)
                -- upvalues: formatErrorDetailForAnalytics (upval), Dash (upval)
                if u0 then
                    return
                end

                warn("Failed to fetch Dynamic Report V2 config:", a1_2)
                u13(true)

                local v1 = sendAnalyticsEvent
                local v2 = {total_duration = 0, abuse_vector = a1.abuseVector}
                local current = if not FFlagAbuseReportAttributes then a1.targetId else u29.current
                v2.target_id = current
                v2.run_id = getNewRunId()
                v2.path = {}

                v1(
                    v2,
                    {
                        sub_event_type = TelemetryEventType.Error,
                        error_detail = if not FFlagAbuseReportImproveErrorEvents then
                            {
                                error_message = "Failed to fetch config: "
                                    .. Dash.pretty(
                                        a1_2,
                                        {depth = 10, multiline = true}
                                    ),
                            }
                        else
                            formatErrorDetailForAnalytics("Failed to fetch config", a1_2),
                    }
                )
            end)

            return function() -- Line: 165; upvalues: u0 (ref)
                u0 = true
            end
        end,
        v8
    )

    local u105 = React.useRef(nil)
    local u109 = React.useRef(false)
    local u120 = nil
    local v9 = nil
    local u133 = nil
    local v10 = nil
    local v11 = nil

    if FFlagEnableInlineSurveyOnUserReport then
        u120 = React.useRef(false)
        local useCallback = React.useCallback
        v2 = {a1.onSubmit}
        v9 = useCallback(
            function(a1_2) -- Line: 189; upvalues: u120 (ref), a1 (val); types: a1_2: table
                if a1_2.didSubmit then
                    u120.current = true

                    if a1.onSubmit then
                        a1.onSubmit()
                    end
                end
            end,
            v2
        )
        u133 = React.useCallback(
            function()
                -- Line: 198
                -- upvalues: FFlagSurvBloxEventTypeEnabled (upval), SurveyEventPublisher (upval)
                -- upvalues: WebViewEventType (upval)
                if FFlagSurvBloxEventTypeEnabled then
                    SurveyEventPublisher.publishSurveyEvent(WebViewEventType.ReportSubmitted)
                end
            end,
            {}
        )
        v10 = React.useCallback(
            function() -- Line: 204; upvalues: u45 (ref)
                u45.current = true
            end,
            {}
        )
        local useCallback_4 = React.useCallback
        v2 = {u133, a1.onClose}
        v11 = useCallback_4(
            function() -- Line: 208; upvalues: u45 (ref), u133 (ref), a1 (val)
                if not u45.current then
                    u133()
                end

                a1.onClose()
            end,
            v2
        )
    end

    local v12 = React.useCallback(
        function() -- Line: 216; upvalues: u109 (val), u18 (val)
            u109.current = true
            u18(false)
        end,
        {}
    )
    local useCallback_6 = React.useCallback
    local v13 = {a1.onClose, a1.abuseVector, u133}
    local v14 = useCallback_6(
        function()
            -- Line: 224
            -- upvalues: u109 (val), u105 (val), u18 (val), FFlagEnableInlineSurveyOnUserReport (upval), u120 (ref)
            -- upvalues: a1 (val), AbuseVector (upval), u40 (ref), u133 (ref)
            if not u109.current and u105.current then
                u105.current.requestClose()
            end

            u18(false)

            if FFlagEnableInlineSurveyOnUserReport then
                if not u120.current then
                    a1.onClose()
                    return
                end

                if a1.abuseVector == AbuseVector.UserProfile then
                    u40(true)
                    return
                end

                u133()
            end

            a1.onClose()
        end,
        v13
    )
    v2 = React.useCallback(
        function() -- Line: 248; upvalues: u13 (val)
            u13(true)
        end,
        {}
    )
    local useCallback_8 = React.useCallback
    local v15 = {a1.abuseVector, analyticsTargetId}
    v13 = useCallback_8(
        function(a1_2)
            -- Line: 252
            -- upvalues: sendBoundaryErrorTelemetry (upval), a1 (val), analyticsTargetId (val), u13 (val)
            warn("AbuseReportErrorBoundary caught:", a1_2)

            sendBoundaryErrorTelemetry(
                a1_2,
                {abuse_vector = a1.abuseVector, target_id = analyticsTargetId}
            )

            u13(true)
        end,
        v15
    )
    local u205 = useFocusNavigationRefs(
        FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
        function() -- Line: 261; upvalues: u18 (val)
            u18(false)
        end
    )
    local u209, u210 = React.useState(true)
    local v16 = React.useCallback(
        function(a1) -- Line: 265; upvalues: u210 (val); types: a1: boolean
            u210(not a1)
        end,
        {}
    )
    local v17 = {u209, u205}
    local v18 = React.useCallback(
        function(a1) -- Line: 268; upvalues: u209 (val), u205 (val); types: a1: userdata?
            local v1 = if not u209 then nil else a1

            if typeof(u205) == "function" then
                u205(v1)
                return
            end

            if u205 and typeof(u205) == "table" then
                u205.current = v1
            end
        end,
        v17
    )
    local VRCentralOverlay = CoreGui:FindFirstChild("VRCentralOverlay")
    local CentralOverlay_SurfaceGui = if not VRCentralOverlay then
        nil
    else
        VRCentralOverlay:FindFirstChild("CentralOverlay_SurfaceGui")
    local v19 = useIsSpatial()
    local v20 = if not u128 then CentralOverlay_SurfaceGui else useVrOverlay()
    local createElement = React.createElement
    local Root = Sheet.Root
    local v21 = {centerSheetHeight = 1, preferCenterSheet = true, isOpen = v5, onClose = v14}
    v21.snapPoints = {0.9}
    v21.size = DialogSize.Medium
    v21.ref = v18
    local v22 = createElement(
        Root,
        v21,
        {
            AbuseReportDialog = if not v3 or v4 then
                nil
            else
                React.createElement(
                    AbuseReportErrorBoundary,
                    {onError = v13},
                    {
                        AbuseReportContent = React.createElement(
                            AbuseReportContent,
                            {
                                ref = u105,
                                rawConfig = v3,
                                abuseVector = a1.abuseVector,
                                analyticsTargetId = analyticsTargetId,
                                onClose = v12,
                                open = v5,
                                takeoverFocus = v16,
                                onResolveError = v2,
                                onCustomSubmit = a1.onCustomSubmit,
                                clientActionHandlers = a1.clientActionHandlers,
                                onFinish = v9,
                            }
                        ),
                    }
                ),
            LoadingDialog = if v3 then nil else if v4 then nil else React.createElement(DynamicReportV2Loading, nil),
            ErrorDialog = if not v4 then nil else React.createElement(DynamicReportV2Error, nil),
        }
    )

    if u128 and v19 and not v20 then
        return nil
    end

    if FFlagEnableInlineSurveyOnUserReport and v6 then
        return (React.createElement(
            OverlayProvider,
            {gui = v20},
            {
                Survey = React.createElement(
                    InlineSurvey,
                    {
                        eventType = InlineEventType.UserReportButtonClicked,
                        onEligible = v10,
                        onClose = v11,
                    }
                ),
            }
        ))
    end

    return (React.createElement(
        OverlayProvider,
        {gui = v20},
        {Sheet = v22}
    ))
end)