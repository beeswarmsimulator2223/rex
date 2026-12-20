-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.UXFlow.DualDropdownReport.AREntrypoint
-- Decompile time: 5.81 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)
local AnalyticsProvider = require(GenericAbuseReporting.Analytics.AnalyticsProvider)
local LayerCollectorProvider = require(Parent.UIBlox).Core.Layout.LayerCollector.LayerCollectorProvider
local LocalizationKeysProvider = require(GenericAbuseReporting.LocalizationKeys.LocalizationKeysProvider)
local FoundationProvider = (require(Parent.Foundation)).FoundationProvider
local DualDropdownReport = require(script.Parent.DualDropdownReport)
local ReportCompleteDialog = require(GenericAbuseReporting.Dialogs.ReportCompleteDialog)
local ReportFailedDialog = require(GenericAbuseReporting.Dialogs.ReportFailedDialog)

require(GenericAbuseReporting.Analytics.submitAnalytics)

local useActiveDialog = require(script.Parent.useActiveDialog)

return function(a1)
    -- Line: 52
    -- upvalues: useActiveDialog (val), React (val), LayerCollectorProvider (val), FoundationProvider (val)
    -- upvalues: AnalyticsProvider (val), LocalizationKeysProvider (val), DualDropdownReport (val)
    -- upvalues: ReportCompleteDialog (val), ReportFailedDialog (val)
    -- types: a1: table
    local v1, u3 = useActiveDialog()
    local useCallback = React.useCallback
    local v2 = {a1.onSubmitProps}
    local v3 = useCallback(
        function(a1_2, a2, a3)
            -- Line: 55
            -- upvalues: a1 (val), u3 (val)
            -- types: a1_2: string, a2: string, a3: string
            local v1 = if not a1.onSubmitProps.hasNextSteps then
                a1.onSubmitProps.onSubmit(a1_2, a2, a3)
            else
                a1.onSubmitProps.onProceedToNextStep(a1_2, a2, a3)

            if v1 then
                u3("Complete")
                return v1
            end

            u3("Error")

            return v1
        end,
        v2
    )
    local v4 = React.useCallback(
        function() -- Line: 67; upvalues: u3 (val)
            u3("Form")
        end,
        {}
    )
    local useCallback_3 = React.useCallback
    local v5 = {a1.onComplete}
    v2 = useCallback_3(
        function() -- Line: 71; upvalues: a1 (val)
            if a1.onComplete then
                a1.onComplete()
            end
        end,
        v5
    )
    local createElement = React.createElement
    local v6 = {}
    local createElement_2 = React.createElement
    local v7 = {}
    local createElement_3 = React.createElement
    local v8 = {
        onBeforeSubmitAnalytics = a1.onBeforeSubmitAnalytics,
        onSubmitAnalytics = a1.onSubmitAnalytics,
    }
    local v9 = {}
    local createElement_4 = React.createElement
    local v10 = {localizationKeys = a1.localizationKeys}
    local v11 = {}
    local v12 = false

    if v1 == "Form" then
        v12 = React.createElement(
            DualDropdownReport,
            {
                analyticsContext = a1.analyticsContext,
                reportProblems = a1.reportProblems,
                reportSurfaces = a1.reportSurfaces,
                onSubmitProps = if not a1.onSubmitProps.hasNextSteps then
                    {hasNextSteps = a1.onSubmitProps.hasNextSteps, onSubmit = v3}
                else
                    {
                        hasNextSteps = a1.onSubmitProps.hasNextSteps,
                        onProceedToNextStep = v3,
                    },
                onCloseProps = a1.onCloseProps,
            }
        )
    end

    v11.submitDialog = v12
    v12 = false

    if v1 == "Complete" then
        v12 = React.createElement(
            ReportCompleteDialog,
            {onDismiss = v2}
        )
    end

    v11.completeDialog = v12
    v12 = false

    if v1 == "Error" then
        v12 = React.createElement(
            ReportFailedDialog,
            {onDismiss = v4}
        )
    end

    v11.errorDialog = v12
    v9.localizationKeys = createElement_4(LocalizationKeysProvider, v10, v11)
    v7.analytics = createElement_3(AnalyticsProvider, v8, v9)
    v6.FoundationProvider = createElement_2(
        FoundationProvider,
        {colorMode = "Dark"},
        v7
    )

    return createElement(
        LayerCollectorProvider,
        {},
        v6
    )
end