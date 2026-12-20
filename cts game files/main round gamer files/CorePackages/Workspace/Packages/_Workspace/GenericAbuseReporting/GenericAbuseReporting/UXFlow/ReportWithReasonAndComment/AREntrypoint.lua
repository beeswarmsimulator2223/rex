-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.UXFlow.ReportWithReasonAndComment.AREntrypoint
-- Decompile time: 5.46 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)
local AnalyticsProvider = require(GenericAbuseReporting.Analytics.AnalyticsProvider)
local LayerCollectorProvider = require(Parent.UIBlox).Core.Layout.LayerCollector.LayerCollectorProvider
local LocalizationKeysProvider = require(GenericAbuseReporting.LocalizationKeys.LocalizationKeysProvider)
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local ReportWithReasonAndComment = require(script.Parent.ReportWithReasonAndComment)
local ReportCompleteDialog = require(GenericAbuseReporting.Dialogs.ReportCompleteDialog)
local ReportFailedDialog = require(GenericAbuseReporting.Dialogs.ReportFailedDialog)

require(GenericAbuseReporting.Analytics.submitAnalytics)

local useActiveDialog = require(script.Parent.useActiveDialog)

return function(a1)
    -- Line: 62
    -- upvalues: useActiveDialog (val), React (val), LayerCollectorProvider (val), FoundationProvider (val)
    -- upvalues: Foundation (val), AnalyticsProvider (val), LocalizationKeysProvider (val)
    -- upvalues: ReportWithReasonAndComment (val), ReportCompleteDialog (val), ReportFailedDialog (val)
    -- types: a1: table
    local v1, u3 = useActiveDialog()
    local useCallback = React.useCallback
    local v2 = {a1.onSubmitProps}
    local v3 = useCallback(
        function(a1_2, a2) -- Line: 65; upvalues: a1 (val), u3 (val); types: a1_2: string, a2: string
            local v1 = if not a1.onSubmitProps.hasNextSteps then
                a1.onSubmitProps.onSubmit(a1_2, a2)
            else
                a1.onSubmitProps.onProceedToNextStep(a1_2, a2)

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
        function() -- Line: 77; upvalues: u3 (val)
            u3("Form")
        end,
        {}
    )
    local useCallback_3 = React.useCallback
    local v5 = {a1.onComplete}
    v2 = useCallback_3(
        function() -- Line: 81; upvalues: a1 (val)
            if a1.onComplete then
                a1.onComplete()
            end
        end,
        v5
    )
    local createElement = React.createElement
    local v6 = {}
    local createElement_2 = React.createElement
    local v7 = {colorMode = Foundation.Enums.ColorMode.Dark}
    local v8 = {}
    local createElement_3 = React.createElement
    local v9 = {
        onBeforeSubmitAnalytics = a1.onBeforeSubmitAnalytics,
        onSubmitAnalytics = a1.onSubmitAnalytics,
    }
    local v10 = {}
    local createElement_4 = React.createElement
    local v11 = {localizationKeys = a1.localizationKeys}
    local v12 = {}
    local v13 = false

    if v1 == "Form" then
        v13 = React.createElement(
            ReportWithReasonAndComment,
            {
                analyticsContext = a1.analyticsContext,
                topCustomComponent = a1.topCustomComponent,
                footerContent = a1.footerContent,
                reportCategories = a1.reportCategories,
                onCloseProps = a1.onCloseProps,
                onSubmitProps = if not a1.onSubmitProps.hasNextSteps then
                    {hasNextSteps = a1.onSubmitProps.hasNextSteps, onSubmit = v3}
                else
                    {
                        hasNextSteps = a1.onSubmitProps.hasNextSteps,
                        onProceedToNextStep = v3,
                    },
                reportCategoryDefaultKey = a1.reportCategoryDefaultKey,
                isDisabled = a1.isDisabled,
                isReportCategoryReadonly = a1.isReportCategoryReadonly,
                scaleDialog = a1.scaleDialog,
                isCentered = a1.isCentered,
            }
        )
    end

    v12.submitDialog = v13
    v13 = false

    if v1 == "Complete" then
        v13 = React.createElement(
            ReportCompleteDialog,
            {onDismiss = v2, isCentered = a1.isCentered}
        )
    end

    v12.completeDialog = v13
    v13 = false

    if v1 == "Error" then
        v13 = React.createElement(
            ReportFailedDialog,
            {onDismiss = v4, isCentered = a1.isCentered}
        )
    end

    v12.errorDialog = v13
    v10.localizationKeys = createElement_4(LocalizationKeysProvider, v11, v12)
    v8.analytics = createElement_3(AnalyticsProvider, v9, v10)
    v6.FoundationProvider = createElement_2(FoundationProvider, v7, v8)

    return createElement(
        LayerCollectorProvider,
        {},
        v6
    )
end