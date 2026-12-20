-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.Nodes.InExpSceneSelectionNode
-- Decompile time: 7.93 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)
local AbuseReportAnalyticsContext = require(GenericAbuseReporting.BeduiV2.Analytics.AbuseReportAnalyticsContext)
local analyticsService = require(GenericAbuseReporting.BeduiV2.Analytics.analyticsService)
local inExpSceneSelectionAdapter = require(script.Parent.inExpSceneSelectionAdapter)
local getIsInExpSceneSelectionAvailable = require(script.Parent.getIsInExpSceneSelectionAvailable)
local LayoutSlots = require(GenericAbuseReporting.BeduiV2.Components.LayoutSlots)
local TextWithTranslation = require(GenericAbuseReporting.BeduiV2.Utils.Translate.TextWithTranslation)

require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)

local SubmitSource = analyticsService.SubmitSource
local TelemetryEventType = analyticsService.TelemetryEventType
local useAbuseReportAnalytics = AbuseReportAnalyticsContext.useAbuseReportAnalytics
local useLayoutSlots = LayoutSlots.useLayoutSlots

return React.memo(function(a1)
    -- Line: 37
    -- upvalues: React (val), useAbuseReportAnalytics (val), useLayoutSlots (val)
    -- upvalues: getIsInExpSceneSelectionAvailable (val), TelemetryEventType (val), inExpSceneSelectionAdapter (val)
    -- upvalues: SubmitSource (val), TextWithTranslation (val)
    -- types: a1: table
    local v1, u5 = React.useState(a1.loadingText)
    local sendEvent = useAbuseReportAnalytics().sendEvent
    local v2 = useLayoutSlots()
    local Layout = v2.Layout
    local Title = v2.Title
    local u16 = React.useRef(a1)
    u16.current = a1
    local u20 = React.useRef(sendEvent)
    u20.current = sendEvent

    React.useEffect(
        function()
            -- Line: 52
            -- upvalues: getIsInExpSceneSelectionAvailable (upval), u20 (val), TelemetryEventType (upval), u16 (val)
            -- upvalues: u5 (val), inExpSceneSelectionAdapter (upval), SubmitSource (upval)
            if not getIsInExpSceneSelectionAvailable() then
                u20.current({
                    sub_event_type = TelemetryEventType.SceneCaptureResult,
                    scene_capture_detail = {exit_reason = "unavailable", success = false},
                })

                local current_2 = u16.current

                if current_2.onFailure then
                    current_2.onFailure()
                    return
                end

                u5(current_2.errorText)

                return
            end

            local u17 = nil
            u17 = inExpSceneSelectionAdapter.subscribeOnceToExitReason(function(a1)
                -- Line: 75
                -- upvalues: u17 (ref), u20 (upval), TelemetryEventType (upval), u16 (upval), SubmitSource (upval)
                u17 = nil
                u20.current({
                    sub_event_type = TelemetryEventType.SceneCaptureResult,
                    scene_capture_detail = {exit_reason = a1.reason, success = a1.reason == "submit"},
                })

                local current_2 = u16.current

                if a1.reason ~= "submit" then
                    if current_2.goBack then
                        current_2.goBack()
                    end

                    return
                end

                if current_2.onExternalSubmit then
                    current_2.onExternalSubmit(SubmitSource.SceneSelection)
                end

                if not current_2.onNext then
                    return
                end

                current_2.onNext()
            end)

            if not pcall(inExpSceneSelectionAdapter.start) then
                u20.current({
                    sub_event_type = TelemetryEventType.SceneCaptureResult,
                    scene_capture_detail = {exit_reason = "start_failed", success = false},
                })

                if u17 then
                    u17:Disconnect()

                    u17 = nil
                end

                local current_4 = u16.current

                if not current_4.onFailure then
                    u5(current_4.errorText)
                else
                    current_4.onFailure()
                end
            end

            return function() -- Line: 120; upvalues: u17 (ref)
                if u17 then
                    u17:Disconnect()

                    u17 = nil
                end
            end
        end,
        {}
    )

    return React.createElement(
        Layout,
        {
            body = React.createElement(
                React.Fragment,
                nil,
                {
                    Title = React.createElement(
                        Title,
                        {layoutOrder = 1, input = a1.title}
                    ),
                    Message = if not v1 then
                        nil
                    else
                        React.createElement(
                            TextWithTranslation,
                            {tag = "size-full-0 auto-y text-body-small", layoutOrder = 2, input = v1}
                        ),
                }
            ),
        }
    )
end)