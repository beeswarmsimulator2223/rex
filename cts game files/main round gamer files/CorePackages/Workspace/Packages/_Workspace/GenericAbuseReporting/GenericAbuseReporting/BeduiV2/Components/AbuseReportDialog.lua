-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.AbuseReportDialog
-- Decompile time: 9.34 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ButtonVariant = Foundation.Enums.ButtonVariant
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local IconButton = Foundation.IconButton
local InputSize = Foundation.Enums.InputSize
local Sheet = Foundation.Sheet
local View = Foundation.View
local AbuseReportTooltip = require(GenericAbuseReporting.BeduiV2.Components.AbuseReportTooltip)

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)
require(GenericAbuseReporting.Enums.AbuseVector)

local useFocusNavigationRefs = require(GenericAbuseReporting.BeduiV2.Hooks.FocusNavigation.useFocusNavigationRefs)

return React.memo(function(a1)
    -- Line: 34
    -- upvalues: React (val), useFocusNavigationRefs (val), FocusNavigableSurfaceIdentifierEnum (val), Sheet (val)
    -- upvalues: View (val), IconButton (val), InputSize (val), Foundation (val), ButtonVariant (val)
    -- upvalues: AbuseReportTooltip (val)
    -- types: a1: table
    local abuseReportFlow = a1.abuseReportFlow
    local config = abuseReportFlow.config
    local currentPageElement = abuseReportFlow.currentPageElement
    local canGoBack = abuseReportFlow.canGoBack
    local u16, u17 = React.useState(config.display.titleDisclosure and config.display.titleDisclosure.openByDefault or false)
    local v1 = useFocusNavigationRefs(
        FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
        function() -- Line: 43; upvalues: u17 (val)
            u17(false)
        end
    )
    local useEffect = React.useEffect
    local v2 = {a1.takeoverFocus, u16}

    useEffect(
        function() -- Line: 47; upvalues: u16 (val), a1 (val)
            if u16 then
                a1.takeoverFocus(true)
                return
            end

            a1.takeoverFocus(false)
        end,
        v2
    )

    local v3 = React.useCallback(
        function() -- Line: 55; upvalues: u17 (val)
            u17(function(a1) -- Line: 56
                return not a1
            end)
        end,
        {}
    )

    return React.createElement(
        React.Fragment,
        nil,
        {
            Header = React.createElement(
                Sheet.Header,
                nil,
                React.createElement(
                    View,
                    {tag = "row flex-between align-y-center gap-small size-full-0 auto-y"},
                    {
                        React.createElement(
                            View,
                            {tag = "row align-y-center gap-small auto-xy"},
                            {
                                BackIcon = if not canGoBack then
                                    nil
                                else
                                    React.createElement(
                                        IconButton,
                                        {
                                            LayoutOrder = 1,
                                            size = InputSize.Medium,
                                            icon = Foundation.Enums.IconName.ChevronLargeLeft,
                                            variant = ButtonVariant.Utility,
                                            onActivated = abuseReportFlow.goBack,
                                        }
                                    ),
                            }
                        ),
                        AbuseReportTooltip = if not config.display.titleDisclosure then
                            nil
                        else
                            React.createElement(
                                AbuseReportTooltip,
                                {
                                    layoutOrder = 3,
                                    tooltipTitle = config.display.titleDisclosure.tooltipTitle,
                                    tooltipText = config.display.titleDisclosure.tooltipText,
                                    buttonLabel = config.display.titleDisclosure.buttonLabel,
                                    isOpen = u16,
                                    onClose = v3,
                                    ref = v1,
                                },
                                React.createElement(
                                    IconButton,
                                    {
                                        LayoutOrder = 3,
                                        size = InputSize.Medium,
                                        icon = Foundation.Enums.IconName.CircleI,
                                        variant = ButtonVariant.Utility,
                                        onActivated = v3,
                                    }
                                )
                            ),
                    }
                )
            ),
            Content = currentPageElement,
        }
    )
end)