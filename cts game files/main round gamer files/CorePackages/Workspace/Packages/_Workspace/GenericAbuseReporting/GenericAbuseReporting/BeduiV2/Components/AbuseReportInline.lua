-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.AbuseReportInline
-- Decompile time: 10.70 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local Motion = require(Parent.Motion)
local React = require(Parent.React)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useInExpFocusNavigationRefs = require(GenericAbuseReporting.BeduiV2.Hooks.FocusNavigation.useInExpFocusNavigationRefs)
local useScrollNavigationBindings = require(GenericAbuseReporting.BeduiV2.Hooks.FocusNavigation.useScrollNavigationBindings)
local AnimatePresence = Motion.AnimatePresence
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local AbuseReportTooltip = require(GenericAbuseReporting.BeduiV2.Components.AbuseReportTooltip)

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local Feedback = require(GenericAbuseReporting.BeduiV2.Components.Feedback)
local LayoutSlots = require(GenericAbuseReporting.BeduiV2.Components.LayoutSlots)
local SlideTransition = require(GenericAbuseReporting.BeduiV2.Components.SlideTransition)
local useArTranslation = (require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation)).useArTranslation
local INLINE_LANDSCAPE_WIDTH = LayoutSlots.INLINE_LANDSCAPE_WIDTH

return React.memo(function(a1)
    -- Line: 42
    -- upvalues: useTokens (val), useArTranslation (val), React (val), AnimatePresence (val), Feedback (val)
    -- upvalues: INLINE_LANDSCAPE_WIDTH (val), SlideTransition (val), View (val), useScrollNavigationBindings (val)
    -- upvalues: useInExpFocusNavigationRefs (val), FocusNavigableSurfaceIdentifierEnum (val), Icon (val)
    -- upvalues: IconName (val), InputSize (val), AbuseReportTooltip (val)
    -- types: a1: table
    local v1 = useTokens()
    local translateIntoString = useArTranslation().translateIntoString
    local abuseReportFlow = a1.abuseReportFlow
    local config = abuseReportFlow.config
    local currentPageElement = abuseReportFlow.currentPageElement
    local pendingInlineAlert = abuseReportFlow.pendingInlineAlert
    local v2 = React.createElement(
        AnimatePresence,
        nil,
        if not pendingInlineAlert then
            nil
        else
            {
                Alert = React.createElement(
                    Feedback,
                    {
                        layoutOrder = 1,
                        severity = pendingInlineAlert.type,
                        title = translateIntoString(pendingInlineAlert.title),
                        subtitle = if not pendingInlineAlert.subtitle then
                            nil
                        else
                            translateIntoString(pendingInlineAlert.subtitle),
                        onClose = abuseReportFlow.dismissInlineAlert,
                        bottomMargin = if not a1.shouldUseOverlaidControls then v1.Padding.Medium else nil,
                        maxWidth = if not a1.shouldUseOverlaidControls then
                            nil
                        else
                            INLINE_LANDSCAPE_WIDTH * v1.Config.UI.Scale,
                    }
                ),
            }
    )
    local v3 = React.createElement(
        SlideTransition,
        {
            nodeContent = React.createElement(
                View,
                {tag = "col align-x-center size-full"},
                {
                    FeedbackAlertElement = v2,
                    PageContent = React.createElement(
                        View,
                        {tag = "col fill size-full-0", LayoutOrder = 2},
                        currentPageElement
                    ),
                }
            ),
            nodeId = abuseReportFlow.currentNodeId,
            nodeType = abuseReportFlow.currentNodeType,
            direction = abuseReportFlow.navigationDirection,
        }
    )
    local u118, u119 = React.useState(config.display.titleDisclosure and config.display.titleDisclosure.openByDefault or false)
    local u124 = React.useCallback(
        function() -- Line: 102; upvalues: u119 (val)
            u119(function(a1) -- Line: 103
                return not a1
            end)
        end,
        {}
    )
    local v4 = useScrollNavigationBindings()
    local u138 = useInExpFocusNavigationRefs(
        FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
        React.useCallback(
            function() -- Line: 110; upvalues: u119 (val)
                u119(false)
            end,
            {}
        ),
        u118,
        u118
    )

    return React.createElement(
        View,
        {
            tag = {
                ["size-full"] = a1.shouldUseOverlaidControls,
                ["col size-full"] = not a1.shouldUseOverlaidControls,
            },
            ref = v4,
        },
        {
            TopControlsContainer = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = {
                        ["size-full"] = a1.shouldUseOverlaidControls,
                        ["row flex-between size-full-0 auto-y"] = not a1.shouldUseOverlaidControls,
                    },
                },
                {
                    BackButtonContainer = React.useMemo(
                        function()
                            -- Line: 126
                            -- upvalues: React (upval), View (upval), a1 (val), abuseReportFlow (val), Icon (upval)
                            -- upvalues: IconName (upval), InputSize (upval)
                            return React.createElement(
                                View,
                                {
                                    LayoutOrder = 1,
                                    tag = {
                                        ["align-x-center auto-xy padding-y-small"] = true,
                                        ["position-top-left anchor-top-left"] = a1.shouldUseOverlaidControls,
                                    },
                                },
                                React.createElement(
                                    View,
                                    {
                                        tag = "auto-xy padding-small radius-circle",
                                        isDisabled = not abuseReportFlow.canGoBack,
                                        selection = {Selectable = abuseReportFlow.canGoBack},
                                        onActivated = abuseReportFlow.goBack,
                                    },
                                    React.createElement(
                                        Icon,
                                        {
                                            name = IconName.ChevronLargeLeft,
                                            size = InputSize.Medium,
                                            style = {
                                                Transparency = if not abuseReportFlow.canGoBack then 1 else 0,
                                            },
                                        }
                                    )
                                )
                            )
                        end,
                        {
                            abuseReportFlow.canGoBack,
                            abuseReportFlow.goBack,
                            a1.shouldUseOverlaidControls,
                        }
                    ),
                    AbuseReportTooltipContainer = React.useMemo(
                        function()
                            -- Line: 158
                            -- upvalues: config (val), React (upval), View (upval), a1 (val), u124 (val)
                            -- upvalues: AbuseReportTooltip (upval), u118 (val), u138 (val), Icon (upval)
                            -- upvalues: IconName (upval), InputSize (upval)
                            if config.display.titleDisclosure then
                                return (React.createElement(
                                    View,
                                    {
                                        LayoutOrder = 3,
                                        ZIndex = 2,
                                        tag = {
                                            ["align-x-center auto-xy padding-y-small"] = true,
                                            ["position-top-right anchor-top-right"] = a1.shouldUseOverlaidControls,
                                        },
                                    },
                                    React.createElement(
                                        View,
                                        {
                                            tag = "auto-xy padding-small radius-circle",
                                            onActivated = u124,
                                        },
                                        React.createElement(
                                            AbuseReportTooltip,
                                            {
                                                tooltipTitle = config.display.titleDisclosure.tooltipTitle,
                                                tooltipText = config.display.titleDisclosure.tooltipText,
                                                buttonLabel = config.display.titleDisclosure.buttonLabel,
                                                isOpen = u118,
                                                onClose = u124,
                                                ref = u138,
                                            },
                                            React.createElement(
                                                Icon,
                                                {name = IconName.CircleI, size = InputSize.Medium}
                                            )
                                        )
                                    )
                                ))
                            end

                            return nil
                        end,
                        {
                            config.display.titleDisclosure,
                            u138,
                            u124,
                            u118,
                            a1.shouldUseOverlaidControls,
                        }
                    ),
                }
            ),
            Content = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = {
                        ["col gap-xlarge size-full"] = a1.shouldUseOverlaidControls,
                        ["col fill size-full-0 margin-bottom-medium"] = not a1.shouldUseOverlaidControls,
                    },
                },
                v3
            ),
        }
    )
end)