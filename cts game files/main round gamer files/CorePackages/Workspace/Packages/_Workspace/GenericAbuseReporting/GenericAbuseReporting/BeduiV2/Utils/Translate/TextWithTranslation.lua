-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Utils.Translate.TextWithTranslation
-- Decompile time: 4.01 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ControlState = Foundation.Enums.ControlState
local Text = Foundation.Text
local AbuseReportAnalyticsContext = require(GenericAbuseReporting.BeduiV2.Analytics.AbuseReportAnalyticsContext)
local analyticsService = require(GenericAbuseReporting.BeduiV2.Analytics.analyticsService)
local useOpenLink = require(GenericAbuseReporting.BeduiV2.Hooks.useOpenLink)

require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)

local useArTranslation = require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation).useArTranslation
local TelemetryEventType = analyticsService.TelemetryEventType
local useOptionalAbuseReportAnalytics = AbuseReportAnalyticsContext.useOptionalAbuseReportAnalytics
local FFlagAbuseReportTranslateColorWrapper = require(GenericAbuseReporting.Flags.FFlagAbuseReportTranslateColorWrapper)
local u54 = game:DefineFastFlag("AddFontStyleToTextWithTranslation", false)

return React.memo(function(a1)
    -- Line: 44
    -- upvalues: useArTranslation (val), useOpenLink (val), React (val), useOptionalAbuseReportAnalytics (val)
    -- upvalues: FFlagAbuseReportTranslateColorWrapper (val), TelemetryEventType (val), ControlState (val), Text (val)
    -- upvalues: u54 (val)
    -- types: a1: table
    local translateIntoString = useArTranslation().translateIntoString
    local translateIntoRichTextString = useArTranslation().translateIntoRichTextString
    local u8 = useOpenLink()
    local v1, u13 = React.useState(false)
    local v2 = useOptionalAbuseReportAnalytics()
    local sendEvent = if not v2 then nil else v2.sendEvent
    local u20 = FFlagAbuseReportTranslateColorWrapper and v1
    local useMemo = React.useMemo
    local v3 = {a1.input, translateIntoRichTextString, u20}
    local v4, u31 = useMemo(
        function() -- Line: 54; upvalues: translateIntoRichTextString (val), a1 (val), u20 (val)
            return translateIntoRichTextString(a1.input, u20)
        end,
        v3
    )
    local useCallback = React.useCallback
    local v5 = {
        u31,
        a1.input,
        u8,
        translateIntoString,
        sendEvent,
        a1.linkId,
        a1.linkSource,
    }
    v3 = useCallback(
        function()
            -- Line: 59
            -- upvalues: u31 (val), sendEvent (val), TelemetryEventType (upval), a1 (val), u8 (val)
            -- upvalues: translateIntoString (val)
            local href = nil

            if u31 ~= nil then
                href = u31.href
            end

            if sendEvent and href then
                sendEvent({
                    sub_event_type = TelemetryEventType.LinkOpened,
                    link_detail = {href = href, link_id = a1.linkId, source = a1.linkSource},
                })
            end

            u8(translateIntoString(a1.input), href)
        end,
        v5
    )
    local v6 = React.useCallback(
        function(a1) -- Line: 87; upvalues: ControlState (upval), u13 (val)
            if a1 == ControlState.Hover then
                u13(true)
                return
            end

            u13(false)
        end,
        {}
    )
    local createElement = React.createElement
    local v7 = {
        RichText = true,
        TextWrapped = true,
        Text = if not v1 then
            v4
        else
            if FFlagAbuseReportTranslateColorWrapper then v4 else ("<u>%*</u>"):format(v4),
        TextXAlignment = Enum.TextXAlignment.Left,
    }
    v7.fontStyle = if not u54 then nil else a1.fontStyle
    v7.tag = a1.tag
    v7.LayoutOrder = a1.layoutOrder
    v7.onActivated = if u31 == nil then nil else v3
    v7.onStateChanged = if u31 == nil then nil else v6

    return createElement(Text, v7)
end)