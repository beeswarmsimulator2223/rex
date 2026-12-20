-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.UXFlow.DynamicReportV2InExp.AbuseReportContentInExp
-- Decompile time: 5.80 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local AbuseReportAnalyticsProvider = require(GenericAbuseReporting.BeduiV2.Analytics.AbuseReportAnalyticsContext).AbuseReportAnalyticsProvider
local AbuseReportInline = require(GenericAbuseReporting.BeduiV2.Components.AbuseReportInline)

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)
require(GenericAbuseReporting.Enums.AbuseVector)

local ArTranslationProvider = require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation).ArTranslationProvider
local LayoutSlots = require(GenericAbuseReporting.BeduiV2.Components.LayoutSlots)
local LoaderContext = require(GenericAbuseReporting.BeduiV2.Loaders.LoaderContext)
local useAbuseSheetFlow = require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.useAbuseSheetFlow)
local voiceSpeakingSignals = require(GenericAbuseReporting.BeduiV2.Utils.Signals.voiceSpeakingSignals)
local inlineSlots = LayoutSlots.inlineSlots
local LayoutSlotsProvider = LayoutSlots.LayoutSlotsProvider
local OverlaidControlsProvider = LayoutSlots.OverlaidControlsProvider
local LoaderProvider = LoaderContext.LoaderProvider
local FFlagAbuseReportInExpPlayerListV3 = SharedFlags.FFlagAbuseReportInExpPlayerListV3
local FFlagAbuseReportVoiceMute = SharedFlags.FFlagAbuseReportVoiceMute

return function(a1)
    -- Line: 53
    -- upvalues: useAbuseSheetFlow (val), React (val), ArTranslationProvider (val), AbuseReportAnalyticsProvider (val)
    -- upvalues: LayoutSlotsProvider (val), inlineSlots (val), OverlaidControlsProvider (val), LoaderProvider (val)
    -- upvalues: AbuseReportInline (val), FFlagAbuseReportInExpPlayerListV3 (val), FFlagAbuseReportVoiceMute (val)
    -- upvalues: voiceSpeakingSignals (val)
    -- types: a1: table
    local u12 = useAbuseSheetFlow(
        a1.rawConfig,
        {
            open = true,
            abuseVector = a1.abuseVector,
            analyticsTargetId = a1.targetId,
            onClose = a1.onClose,
            onCustomSubmit = a1.onCustomSubmit,
            clientActionHandlers = a1.clientActionHandlers,
            onFinish = a1.onFinish,
            attemptTrigger = a1.attemptTrigger,
            inlineAlertController = a1.inlineAlertController,
        }
    )
    local useEffect = React.useEffect
    local v1 = {u12, a1.onResolveError}

    useEffect(
        function() -- Line: 66; upvalues: u12 (val), a1 (val)
            if not u12 then
                a1.onResolveError()
            end
        end,
        v1
    )

    if not u12 then
        return nil
    end

    local v2 = React.createElement(
        ArTranslationProvider,
        {translations = u12.config.translations},
        React.createElement(
            AbuseReportAnalyticsProvider,
            {analytics = u12.analytics},
            React.createElement(
                LayoutSlotsProvider,
                {slots = inlineSlots},
                React.createElement(
                    OverlaidControlsProvider,
                    {value = a1.shouldUseOverlaidControls},
                    React.createElement(
                        LoaderProvider,
                        {open = true, loaders = a1.loaders},
                        React.createElement(
                            AbuseReportInline,
                            {
                                abuseReportFlow = u12,
                                shouldUseOverlaidControls = a1.shouldUseOverlaidControls,
                            }
                        )
                    )
                )
            )
        )
    )

    if not FFlagAbuseReportInExpPlayerListV3 and not FFlagAbuseReportVoiceMute then
        return v2
    end

    return React.createElement(
        voiceSpeakingSignals.VoiceChatServiceManagerContext.Provider,
        {value = a1.voiceChatServiceManager},
        v2
    )
end