-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.UXFlow.DynamicReportV2.AbuseReportContent
-- Decompile time: 4.25 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)
local FFlagEnableInlineSurveyOnUserReport = require(Parent.SharedFlags).FFlagEnableInlineSurveyOnUserReport
local AbuseReportAnalyticsProvider = require(GenericAbuseReporting.BeduiV2.Analytics.AbuseReportAnalyticsContext).AbuseReportAnalyticsProvider
local AbuseReportDialog = require(GenericAbuseReporting.BeduiV2.Components.AbuseReportDialog)

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)
require(GenericAbuseReporting.Enums.AbuseVector)

local ArTranslationProvider = require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation).ArTranslationProvider
local LayoutSlots = require(GenericAbuseReporting.BeduiV2.Components.LayoutSlots)
local LoaderContext = require(GenericAbuseReporting.BeduiV2.Loaders.LoaderContext)
local useAbuseSheetFlow = require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.useAbuseSheetFlow)
local LayoutSlotsProvider = LayoutSlots.LayoutSlotsProvider
local LoaderProvider = LoaderContext.LoaderProvider
local sheetSlots = LayoutSlots.sheetSlots

return (React.forwardRef(function(a1, a2)
    -- Line: 50
    -- upvalues: useAbuseSheetFlow (val), FFlagEnableInlineSurveyOnUserReport (val), React (val)
    -- upvalues: AbuseReportDialog (val), ArTranslationProvider (val), AbuseReportAnalyticsProvider (val)
    -- upvalues: LoaderProvider (val), LayoutSlotsProvider (val), sheetSlots (val)
    -- types: a1: table
    local u18 = useAbuseSheetFlow(
        a1.rawConfig,
        {
            abuseVector = a1.abuseVector,
            analyticsTargetId = a1.analyticsTargetId,
            onClose = a1.onClose,
            open = a1.open,
            onCustomSubmit = a1.onCustomSubmit,
            clientActionHandlers = a1.clientActionHandlers,
            onFinish = if not FFlagEnableInlineSurveyOnUserReport then nil else a1.onFinish,
        }
    )
    local v1 = {u18}

    React.useImperativeHandle(
        a2,
        function() -- Line: 61; upvalues: u18 (val)
            return {
                requestClose = function() -- Line: 63; upvalues: u18 (upval)
                    if u18 then
                        u18.onClose()
                    end
                end,
            }
        end,
        v1
    )

    local useEffect = React.useEffect
    local v2 = {u18, a1.onResolveError}

    useEffect(
        function() -- Line: 71; upvalues: u18 (val), a1 (val)
            if not u18 then
                a1.onResolveError()
            end
        end,
        v2
    )

    if not u18 then
        return nil
    end

    return React.createElement(
        ArTranslationProvider,
        {translations = u18.config.translations},
        React.createElement(
            AbuseReportAnalyticsProvider,
            {analytics = u18.analytics},
            React.createElement(
                LoaderProvider,
                {loaders = {}, open = a1.open},
                React.createElement(
                    LayoutSlotsProvider,
                    {slots = sheetSlots},
                    (React.createElement(
                        AbuseReportDialog,
                        {
                            abuseVector = a1.abuseVector,
                            onClose = a1.onClose,
                            abuseReportFlow = u18,
                            takeoverFocus = a1.takeoverFocus,
                        }
                    ))
                )
            )
        )
    )
end))