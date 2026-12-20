-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.Nodes.ConfirmationNode
-- Decompile time: 19.26 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local SharedFlags = require(Parent.SharedFlags)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local Toggle = Foundation.Toggle
local View = Foundation.View
local AbuseReportAnalyticsContext = require(GenericAbuseReporting.BeduiV2.Analytics.AbuseReportAnalyticsContext)

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local analyticsService = require(GenericAbuseReporting.BeduiV2.Analytics.analyticsService)
local Eyebrow = require(GenericAbuseReporting.BeduiV2.Components.Eyebrow)
local Footer = require(GenericAbuseReporting.BeduiV2.Components.Footer)
local LayoutSlots = require(GenericAbuseReporting.BeduiV2.Components.LayoutSlots)
local TextWithTranslation = require(GenericAbuseReporting.BeduiV2.Utils.Translate.TextWithTranslation)

require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)

local useArTranslation = require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation).useArTranslation
local useOpenLink = require(GenericAbuseReporting.BeduiV2.Hooks.useOpenLink)
local userBlock = require(GenericAbuseReporting.BeduiV2.Api.userBlock)
local blockUser = userBlock.blockUser
local formatErrorDetailForAnalytics = analyticsService.formatErrorDetailForAnalytics
local isBlockedUser = userBlock.isBlockedUser
local TelemetryEventType = analyticsService.TelemetryEventType
local unblockUser = userBlock.unblockUser
local useAbuseReportAnalytics = AbuseReportAnalyticsContext.useAbuseReportAnalytics
local useLayoutSlots = LayoutSlots.useLayoutSlots
local FFlagAbuseReportImproveErrorEvents = require(GenericAbuseReporting.Flags.FFlagAbuseReportImproveErrorEvents)
local FFlagAbuseReportOptimisticBlockToggle = require(GenericAbuseReporting.Flags.FFlagAbuseReportOptimisticBlockToggle)
local FFlagSupportSubmissionOnAllReportNodes = SharedFlags.FFlagSupportSubmissionOnAllReportNodes

local function useBlockToggle(a1)
    -- Line: 73
    -- upvalues: React (val), FFlagAbuseReportOptimisticBlockToggle (val), useAbuseReportAnalytics (val)
    -- upvalues: useRoactService (val), RoactNetworking (val), isBlockedUser (val), TelemetryEventType (val)
    -- upvalues: FFlagAbuseReportImproveErrorEvents (val), formatErrorDetailForAnalytics (val), Dash (val)
    -- upvalues: unblockUser (val), blockUser (val)
    local v1, u8 = React.useState(if not a1 then "Hidden" else "Loading")
    local u12, u13 = React.useState(false)
    local u22 = nil
    local u23 = nil

    if FFlagAbuseReportOptimisticBlockToggle then
        local v2, v3 = React.useState(false)
        u22 = v2
        u23 = v3
    end

    local sendEvent = useAbuseReportAnalytics().sendEvent
    local u29 = useRoactService(RoactNetworking)
    local useEffect = React.useEffect
    local v4 = {a1 and a1.userId, sendEvent, u29}

    useEffect(
        function()
            -- Line: 85
            -- upvalues: a1 (val), isBlockedUser (upval), u29 (val), u8 (val), sendEvent (val)
            -- upvalues: TelemetryEventType (upval), FFlagAbuseReportImproveErrorEvents (upval)
            -- upvalues: formatErrorDetailForAnalytics (upval), Dash (upval)
            if a1 and a1.userId then
                ((isBlockedUser(u29, a1.userId)):andThen(function(a1) -- Line: 88; upvalues: u8 (upval)
                    u8(if not a1.responseBody then "Visible" else "Hidden")
                end)):catch(function(a1)
                    -- Line: 92
                    -- upvalues: u8 (upval), sendEvent (upval), TelemetryEventType (upval)
                    -- upvalues: FFlagAbuseReportImproveErrorEvents (upval), formatErrorDetailForAnalytics (upval)
                    -- upvalues: Dash (upval)
                    u8("Hidden")

                    sendEvent({
                        sub_event_type = TelemetryEventType.Error,
                        error_detail = if not FFlagAbuseReportImproveErrorEvents then
                            {
                                error_message = "isBlockedUser: " .. Dash.pretty(
                                    a1,
                                    {depth = 10}
                                ),
                            }
                        else
                            formatErrorDetailForAnalytics(
                                "isBlockedUser failed",
                                a1,
                                {includeResponseBody = true}
                            ),
                    })
                end)

                sendEvent({sub_event_type = TelemetryEventType.IsUserBlockAvailable})

                return
            end

            u8("Hidden")
        end,
        v4
    )

    local useCallback = React.useCallback
    v4 = {}
    local userId_2 = a1 and a1.userId
    v4[1] = sendEvent
    v4[2] = u29
    v4[3] = userId_2
    v4[4] = u12
    v4[5] = u22

    return {
        blockToggleState = v1,
        handleBlockToggleChange = useCallback(
            function()
                -- Line: 114
                -- upvalues: a1 (val), FFlagAbuseReportOptimisticBlockToggle (upval), u22 (ref), u23 (ref), u13 (val)
                -- upvalues: u12 (val), unblockUser (upval), u29 (val), u8 (val), sendEvent (val)
                -- upvalues: TelemetryEventType (upval), FFlagAbuseReportImproveErrorEvents (upval)
                -- upvalues: formatErrorDetailForAnalytics (upval), Dash (upval), blockUser (upval)
                if a1 ~= nil and a1.userId ~= nil then
                    local v1

                    if FFlagAbuseReportOptimisticBlockToggle then
                        if u22 then
                            return
                        end

                        if u23 then
                            u23(true)
                        end

                        u13(not u12)
                    end

                    if not u12 then
                        v1 = ((blockUser(u29, a1.userId)):andThen(function()
                            -- Line: 157
                            -- upvalues: FFlagAbuseReportOptimisticBlockToggle (upval), sendEvent (upval)
                            -- upvalues: TelemetryEventType (upval), u13 (upval)
                            if not FFlagAbuseReportOptimisticBlockToggle then
                                sendEvent({sub_event_type = TelemetryEventType.DidBlockUser})
                            end

                            u13(true)
                        end)):catch(function(a1)
                            -- Line: 163
                            -- upvalues: FFlagAbuseReportOptimisticBlockToggle (upval), u13 (upval), u8 (upval)
                            -- upvalues: sendEvent (upval), TelemetryEventType (upval)
                            -- upvalues: FFlagAbuseReportImproveErrorEvents (upval)
                            -- upvalues: formatErrorDetailForAnalytics (upval), Dash (upval)
                            if FFlagAbuseReportOptimisticBlockToggle then
                                u13(false)
                            end

                            u8("Error")

                            sendEvent({
                                sub_event_type = TelemetryEventType.Error,
                                error_detail = if not FFlagAbuseReportImproveErrorEvents then
                                    {
                                        error_message = "blockUser: " .. Dash.pretty(
                                            a1,
                                            {depth = 10}
                                        ),
                                    }
                                else
                                    formatErrorDetailForAnalytics(
                                        "blockUser failed",
                                        a1,
                                        {includeResponseBody = true}
                                    ),
                            })
                        end)

                        if FFlagAbuseReportOptimisticBlockToggle then
                            sendEvent({sub_event_type = TelemetryEventType.DidBlockUser})
                        end
                    else
                        v1 = ((unblockUser(u29, a1.userId)):andThen(function() -- Line: 133; upvalues: u13 (upval)
                            u13(false)
                        end)):catch(function(a1)
                            -- Line: 136
                            -- upvalues: FFlagAbuseReportOptimisticBlockToggle (upval), u13 (upval), u8 (upval)
                            -- upvalues: sendEvent (upval), TelemetryEventType (upval)
                            -- upvalues: FFlagAbuseReportImproveErrorEvents (upval)
                            -- upvalues: formatErrorDetailForAnalytics (upval), Dash (upval)
                            if FFlagAbuseReportOptimisticBlockToggle then
                                u13(true)
                            end

                            u8("Error")

                            sendEvent({
                                sub_event_type = TelemetryEventType.Error,
                                error_detail = if not FFlagAbuseReportImproveErrorEvents then
                                    {
                                        error_message = "unblockUser: " .. Dash.pretty(
                                            a1,
                                            {depth = 10}
                                        ),
                                    }
                                else
                                    formatErrorDetailForAnalytics(
                                        "unblockUser failed",
                                        a1,
                                        {includeResponseBody = true}
                                    ),
                            })
                        end)
                        sendEvent({sub_event_type = TelemetryEventType.DidUnblockUser})
                    end

                    if FFlagAbuseReportOptimisticBlockToggle then
                        v1:finally(function() -- Line: 186; upvalues: u23 (upval)
                            if u23 then
                                u23(false)
                            end
                        end)
                    end
                end
            end,
            v4
        ),
        isBlocked = u12,
        isBlockRequestInFlight = u22,
    }
end

return React.memo(function(a1)
    -- Line: 208
    -- upvalues: useArTranslation (val), useOpenLink (val), useAbuseReportAnalytics (val), useBlockToggle (val)
    -- upvalues: useLayoutSlots (val), React (val), TelemetryEventType (val), Eyebrow (val), TextWithTranslation (val)
    -- upvalues: View (val), Toggle (val), Button (val), ButtonVariant (val), Footer (val), FillBehavior (val)
    -- upvalues: FFlagSupportSubmissionOnAllReportNodes (val)
    -- types: a1: table
    local translateIntoString = useArTranslation().translateIntoString
    local u5 = useOpenLink()
    local sendEvent = useAbuseReportAnalytics().sendEvent
    local v1 = useBlockToggle(a1.blockToggle)
    local blockToggleState = v1.blockToggleState
    local handleBlockToggleChange = v1.handleBlockToggleChange
    local isBlocked = v1.isBlocked
    local isBlockRequestInFlight = v1.isBlockRequestInFlight
    local v2 = useLayoutSlots()
    local Title = v2.Title
    local Layout = v2.Layout
    local useEffect = React.useEffect
    local v3 = {a1.helpline and a1.helpline.href, sendEvent}

    useEffect(
        function() -- Line: 225; upvalues: a1 (val), sendEvent (val), TelemetryEventType (upval)
            if a1.helpline and a1.helpline.href then
                sendEvent({sub_event_type = TelemetryEventType.HelplineShown})
            end
        end,
        v3
    )

    local useCallback = React.useCallback
    v3 = {a1.onNext}
    local v4 = useCallback(
        function() -- Line: 231; upvalues: a1 (val)
            if a1.onNext then
                a1.onNext()
            end
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v5 = {}
    local helpline_2 = a1.helpline and a1.helpline.href
    local helpline_3 = a1.helpline and a1.helpline.heading
    v5[1] = helpline_2
    v5[2] = u5
    v5[3] = translateIntoString
    v5[4] = helpline_3
    v5[5] = sendEvent
    local v6 = useCallback_2(
        function()
            -- Line: 238
            -- upvalues: a1 (val), u5 (val), translateIntoString (val), sendEvent (val), TelemetryEventType (upval)
            if a1.helpline and a1.helpline.href then
                u5(translateIntoString(a1.helpline.heading or ""), a1.helpline.href)
                sendEvent({sub_event_type = TelemetryEventType.HelplineOpened})
            end
        end,
        v5
    )
    v3 = {
        Eyebrow = React.createElement(
            Eyebrow,
            {layoutOrder = 0, eyebrow = a1.eyebrow}
        ),
    }
    v3.Title = React.createElement(
        Title,
        {layoutOrder = 1, input = a1.title, subtitle = a1.subtitle}
    )
    v3.Message = React.createElement(
        TextWithTranslation,
        {tag = "size-full-0 auto-y text-body-small", layoutOrder = 2, input = a1.message}
    )

    if not a1.blockToggle or blockToggleState ~= "Visible" then
        v5 = nil
    else
        v5 = React.createElement(
            View,
            {
                tag = "col gap-xsmall size-full-0 auto-y padding-large radius-medium bg-action-standard",
                LayoutOrder = 3,
                testId = "ConfirmationNode.BlockToggleContainer",
                onActivated = handleBlockToggleChange,
            },
            {
                TextContainer = React.createElement(
                    View,
                    {tag = "row flex-x-between gap-small size-full-0 auto-y", LayoutOrder = 1},
                    {
                        Label = React.createElement(
                            TextWithTranslation,
                            {
                                tag = "auto-xy text-title-large content-emphasis",
                                layoutOrder = 1,
                                input = a1.blockToggle.label or "",
                            }
                        ),
                        Toggle = React.createElement(
                            Toggle,
                            {
                                label = "",
                                Selectable = false,
                                LayoutOrder = 2,
                                testId = "ConfirmationNode.BlockToggle",
                                isChecked = isBlocked,
                                isDisabled = isBlockRequestInFlight,
                                onActivated = handleBlockToggleChange,
                            }
                        ),
                    }
                ),
                Description = if not a1.blockToggle.description then
                    nil
                else
                    React.createElement(
                        TextWithTranslation,
                        {
                            tag = "auto-xy text-body-small text-wrap",
                            layoutOrder = 2,
                            input = a1.blockToggle.description or "",
                        }
                    ),
            }
        )
    end

    v3.ToggleContainer = v5
    v3.Error = if blockToggleState ~= "Error" or not a1.blockToggle then
        nil
    else
        React.createElement(
            TextWithTranslation,
            {
                tag = "align-x-left size-full-0 auto-y padding-bottom-medium text-body-small content-system-alert",
                layoutOrder = 3,
                input = a1.blockToggle.errorLabel or "",
            }
        )

    if not a1.helpline or not a1.helpline.heading or blockToggleState == "Loading" then
        v5 = nil
    else
        local createElement_10 = React.createElement
        local v7 = {
            InformationHeader = React.createElement(
                TextWithTranslation,
                {
                    tag = "auto-xy text-title-small content-emphasis",
                    layoutOrder = 1,
                    input = a1.helpline.heading,
                }
            ),
        }
        v7.ViewInformationButton = if not a1.helpline or not a1.helpline.href then
            nil
        else
            React.createElement(
                Button,
                {
                    icon = "icons/navigation/externallink",
                    LayoutOrder = 2,
                    text = translateIntoString(a1.helpline.buttonText),
                    variant = ButtonVariant.Standard,
                    width = UDim.new(1, 0),
                    onActivated = v6,
                }
            )
        v5 = createElement_10(
            View,
            {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = 4},
            v7
        )
    end

    v3.InformationContainer = v5
    v3.Footer = if not a1.footerItems then
        nil
    else
        React.createElement(
            Footer,
            {additionalTag = "padding-top-medium", layoutOrder = 5, footerItems = a1.footerItems}
        )

    return React.createElement(
        Layout,
        {
            body = React.createElement(React.Fragment, nil, v3),
            actions = if not a1.onNext then
                nil
            else
                React.createElement(
                    Button,
                    {
                        text = translateIntoString(a1.nextButtonText),
                        variant = ButtonVariant.Emphasis,
                        fillBehavior = FillBehavior.Fill,
                        isLoading = if not FFlagSupportSubmissionOnAllReportNodes then false else a1.isSubmitting,
                        isDisabled = if not FFlagSupportSubmissionOnAllReportNodes then false else a1.isSubmitting,
                        onActivated = v4,
                    }
                ),
        }
    )
end)