-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.Nodes.CommentNode
-- Decompile time: 10.26 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local TextArea = Foundation.TextArea
local AbuseReportAnalyticsContext = require(GenericAbuseReporting.BeduiV2.Analytics.AbuseReportAnalyticsContext)

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local analyticsService = require(GenericAbuseReporting.BeduiV2.Analytics.analyticsService)
local Eyebrow = require(GenericAbuseReporting.BeduiV2.Components.Eyebrow)
local Footer = require(GenericAbuseReporting.BeduiV2.Components.Footer)
local getCodePointLength = require(GenericAbuseReporting.BeduiV2.Utils.getCodePointLength)
local LayoutSlots = require(GenericAbuseReporting.BeduiV2.Components.LayoutSlots)
local translate = require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)
local useArTranslation = (require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation)).useArTranslation
local TelemetryEventType = analyticsService.TelemetryEventType
local useAbuseReportAnalytics = AbuseReportAnalyticsContext.useAbuseReportAnalytics
local useLayoutSlots = LayoutSlots.useLayoutSlots

return React.memo(function(a1)
    -- Line: 50
    -- upvalues: React (val), translate (val), useArTranslation (val), useAbuseReportAnalytics (val)
    -- upvalues: useLayoutSlots (val), getCodePointLength (val), TelemetryEventType (val), Eyebrow (val), TextArea (val)
    -- upvalues: Footer (val), Button (val), ButtonVariant (val), FillBehavior (val)
    -- types: a1: table
    local u5, u6 = React.useBinding(a1.initialValue or "")
    local v1, u11 = React.useState(false)
    local mergeTranslationParams = translate.mergeTranslationParams
    local translateIntoString = useArTranslation().translateIntoString
    local sendEvent = useAbuseReportAnalytics().sendEvent
    local u23 = React.useRef(false)
    local v2 = useLayoutSlots()
    local Title = v2.Title
    local Layout = v2.Layout
    local useCallback = React.useCallback
    local v3 = {a1.maxLength}
    local v4 = useCallback(
        function(a1_2)
            -- Line: 62
            -- upvalues: u6 (val), a1 (val), getCodePointLength (upval), u11 (val), u23 (val)
            -- types: a1_2: string
            u6(a1_2)

            if a1.maxLength then
                local v1
                u11(a1.maxLength < (getCodePointLength(a1_2)))

                if v1 then
                    u23.current = true
                end
            end
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v5 = {u5, a1.onNext, sendEvent, a1.initialValue, a1.maxLength}
    local v6 = useCallback_2(
        function()
            -- Line: 74
            -- upvalues: sendEvent (val), TelemetryEventType (upval), getCodePointLength (upval), u5 (val), a1 (val)
            -- upvalues: u23 (val)
            local v1 = {sub_event_type = TelemetryEventType.CommentInput}
            local v2 = {comment_length = getCodePointLength(u5:getValue())}
            local v3 = false

            if a1.initialValue ~= nil then
                v3 = a1.initialValue ~= ""
            end

            v2.has_initial_value = v3
            v3 = false

            if a1.initialValue ~= nil then
                v3 = (u5:getValue()) ~= a1.initialValue
            end

            v2.did_modify_initial = v3
            v2.hit_character_limit = u23.current
            v2.max_length = a1.maxLength or 0
            v1.comment_input_detail = v2

            sendEvent(v1)

            if a1.onNext then
                a1.onNext(u5:getValue())
            end
        end,
        v5
    )
    local useCallback_3 = React.useCallback
    local v7 = {a1.helperText, a1.maxLength}
    local u50 = useCallback_3(
        function(a1_2)
            -- Line: 105
            -- upvalues: a1 (val), mergeTranslationParams (val), translateIntoString (val), getCodePointLength (upval)
            -- types: a1_2: string
            if a1.helperText and a1.maxLength and mergeTranslationParams then
                return translateIntoString(
                    mergeTranslationParams(
                        a1.helperText,
                        {
                            currentLength = tostring((getCodePointLength(a1_2))),
                            maxLength = tostring(a1.maxLength),
                        }
                    )
                )
            end

            if a1.helperText then
                return translateIntoString(a1.helperText)
            end

            return nil
        end,
        v7
    )

    return React.createElement(
        Layout,
        {
            body = React.createElement(
                React.Fragment,
                nil,
                {
                    Eyebrow = React.createElement(
                        Eyebrow,
                        {layoutOrder = 0, eyebrow = a1.eyebrow}
                    ),
                    Title = React.createElement(
                        Title,
                        {layoutOrder = 1, input = a1.title, subtitle = a1.subtitle}
                    ),
                    TextArea = React.createElement(
                        TextArea,
                        {
                            numLines = 6,
                            LayoutOrder = 2,
                            text = u5,
                            hint = if not a1.helperText then
                                nil
                            else
                                u5:map(function(a1) -- Line: 131; upvalues: u50 (val)
                                    return u50(a1)
                                end),
                            onChanged = v4,
                            label = if not a1.textAreaLabel then
                                ""
                            else
                                translateIntoString(a1.textAreaLabel),
                            placeholder = translateIntoString(a1.placeholder or ""),
                            hasError = v1,
                            width = UDim.new(1, 0),
                        }
                    ),
                    Footer = if not a1.footerItems then
                        nil
                    else
                        React.createElement(
                            Footer,
                            {
                                additionalTag = "padding-top-medium",
                                layoutOrder = 3,
                                footerItems = a1.footerItems,
                            }
                        ),
                }
            ),
            actions = if not a1.onNext then
                nil
            else
                React.createElement(
                    Button,
                    {
                        text = translateIntoString(a1.nextButtonText or ""),
                        variant = ButtonVariant.Emphasis,
                        fillBehavior = FillBehavior.Fill,
                        isLoading = a1.isSubmitting,
                        isDisabled = a1.isSubmitting or v1,
                        onActivated = v6,
                    }
                ),
        }
    )
end)