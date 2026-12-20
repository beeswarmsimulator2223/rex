-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.UXFlow.ReportWithReasonAndComment.ReportWithReasonAndComment
-- Decompile time: 4.42 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)
local Frame = require(GenericAbuseReporting.Common.Frame)
local SimpleSubmitDialog = require(GenericAbuseReporting.Dialogs.SimpleSubmitDialog)
local DefaultLocalizationKeys = require(GenericAbuseReporting.LocalizationKeys.DefaultLocalizationKeys)
local OnFormLoaded = require(GenericAbuseReporting.Analytics.Actions.OnFormLoaded)
local useAnalyticsSubmitDispatch = require(GenericAbuseReporting.Analytics.useAnalyticsSubmitDispatch)
local useAnalyticsDispatch = require(GenericAbuseReporting.Analytics.useAnalyticsDispatch)

return function(a1)
    -- Line: 35
    -- upvalues: useAnalyticsSubmitDispatch (val), useAnalyticsDispatch (val), DefaultLocalizationKeys (val)
    -- upvalues: React (val), OnFormLoaded (val), Frame (val), SimpleSubmitDialog (val)
    -- types: a1: table
    local u2 = useAnalyticsSubmitDispatch()
    local u4 = useAnalyticsDispatch()
    local onCloseProps = a1.onCloseProps and a1.onCloseProps.hasPreviousSteps

    if a1.localizationKeys then
        local localizationKeys = a1.localizationKeys
        local formTitle = a1.localizationKeys.formTitle or DefaultLocalizationKeys.formTitle
        localizationKeys.formTitle = formTitle
        local localizationKeys_2 = a1.localizationKeys
        local formSubmit = a1.localizationKeys.formSubmit or DefaultLocalizationKeys.formSubmit
        localizationKeys_2.formSubmit = formSubmit
    end

    local useEffect = React.useEffect
    local v1 = {u4, a1.analyticsContext}

    useEffect(
        function() -- Line: 45; upvalues: u4 (val), OnFormLoaded (upval), a1 (val)
            u4(
                OnFormLoaded({
                    context = a1.analyticsContext,
                    place_id = game.PlaceId,
                    accumulated_time_ms = workspace:GetServerTimeNow() * 1000,
                })
            )
        end,
        v1
    )

    return React.createElement(
        Frame,
        {Size = UDim2.fromScale(1, 1)},
        {
            submitDialog = React.createElement(
                SimpleSubmitDialog,
                {
                    topCustomComponent = a1.topCustomComponent,
                    footerContent = a1.footerContent,
                    localizationKeys = a1.localizationKeys,
                    reportCategories = a1.reportCategories,
                    reportCategoryDefaultKey = a1.reportCategoryDefaultKey,
                    onSubmit = React.useCallback(
                        function(a1_2, a2)
                            -- Line: 54
                            -- upvalues: a1 (val), u2 (val)
                            -- types: a1_2: string, a2: string
                            local v1 = if not a1.onSubmitProps.hasNextSteps then
                                a1.onSubmitProps.onSubmit(a1_2, a2)
                            else
                                a1.onSubmitProps.onProceedToNextStep(a1_2, a2)

                            if v1 and not a1.onSubmitProps.hasNextSteps then
                                u2("Submit")
                            end
                        end,
                        {u2, a1.onSubmitProps}
                    ),
                    onAbandon = React.useCallback(
                        function() -- Line: 64; upvalues: a1 (val), u2 (val)
                            if not a1.onCloseProps then
                                u2("Abandon")
                                return
                            end

                            if a1.onCloseProps.hasPreviousSteps then
                                a1.onCloseProps.onBackToPreviousStep()
                                return
                            end

                            a1.onCloseProps.onAbandon()
                            u2("Abandon")
                        end,
                        {u2, a1.onCloseProps}
                    ),
                    isDisabled = a1.isDisabled,
                    isReportCategoryReadonly = a1.isReportCategoryReadonly,
                    useBackButton = onCloseProps,
                    scaleDialog = a1.scaleDialog,
                    isCentered = a1.isCentered,
                }
            ),
        }
    )
end