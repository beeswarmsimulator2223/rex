-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.Components.ReportAdDialog
-- Decompile time: 6.81 ms

local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local DefaultTwoStepReportFlow = require(Parent.GenericAbuseReporting.DefaultTwoStepReportFlow)
local UIBlox = require(Parent.UIBlox)
local Button = Foundation.Button
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local ColorMode = Foundation.Enums.ColorMode
local InputSize = Foundation.Enums.InputSize
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local useLocalization = Localization.Hooks.useLocalization
local FFlagLuaAppInterstitialAdPlayerR5 = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR5)
local FFlagLuaAppStudioPrerollAdSimulation = require(InterstitialAdPlayer.Flags.FFlagLuaAppStudioPrerollAdSimulation)
local u43 = {{localizationKey = "CoreScripts.Ads.Label.InappropriateAd", value = "ABUSE_CATEGORY_INAPPROPRIATE_AD"}}

return function(a1)
    -- Line: 39
    -- upvalues: useLocalization (val), React (val), View (val), Button (val), ButtonVariant (val), InputSize (val)
    -- upvalues: AppStyleProvider (val), ColorMode (val), DefaultTwoStepReportFlow (val)
    -- upvalues: FFlagLuaAppStudioPrerollAdSimulation (val), u43 (val), FFlagLuaAppInterstitialAdPlayerR5 (val)
    -- types: a1: table
    local u3 = useLocalization({IllegalContent = "CoreScripts.Ads.Label.IllegalContentReportingLink"})
    local illegalContentReportingUrl = a1.illegalContentReportingUrl

    return React.createElement(
        AppStyleProvider,
        {style = {themeName = ColorMode.Dark}},
        {
            Flow = React.createElement(
                DefaultTwoStepReportFlow,
                {
                    analyticsContext = "Ad",
                    isReportCategoryReadonly = true,
                    onCloseProps = {hasPreviousSteps = false, onAbandon = a1.onClose},
                    onSubmitProps = {hasNextSteps = false, onSubmit = a1.reportAbuse},
                    onComplete = a1.onClose,
                    onSubmitAnalytics = if not FFlagLuaAppStudioPrerollAdSimulation then nil else a1.reportAnalytics,
                    reportCategories = u43,
                    reportCategoryDefaultKey = u43[1].value,
                    localizationKeys = {
                        formTitle = "CoreScripts.Ads.Label.ReportAd",
                        completeTitle = "Feature.ReportAbuse.Title.SelectInSceneThankYou",
                        completeDescription = "Feature.ReportAbuse.Label.SelectInSceneComplete",
                    },
                    footerContent = if not illegalContentReportingUrl then
                        nil
                    else
                        (React.useCallback(
                            function()
                                -- Line: 42
                                -- upvalues: illegalContentReportingUrl (val), React (upval), View (upval)
                                -- upvalues: Button (upval), u3 (val), ButtonVariant (upval), InputSize (upval)
                                -- upvalues: a1 (val)
                                if illegalContentReportingUrl == nil then
                                    return nil
                                end

                                local u2 = illegalContentReportingUrl

                                return React.createElement(
                                    View,
                                    {tag = "col size-full-0 auto-y margin-x-medium padding-top-medium"},
                                    {
                                        IllegalContent = React.createElement(
                                            Button,
                                            {
                                                text = u3.IllegalContent,
                                                variant = ButtonVariant.Link,
                                                size = InputSize.Small,
                                                onActivated = function() -- Line: 54; upvalues: a1 (upval), u2 (val)
                                                    a1.onOpenExternally(u2)
                                                end,
                                            }
                                        ),
                                    }
                                )
                            end,
                            {
                                u3.IllegalContent,
                                illegalContentReportingUrl,
                                a1.onOpenExternally,
                            }
                        )),
                    isCentered = if not FFlagLuaAppInterstitialAdPlayerR5 then nil else true,
                }
            ),
        }
    )
end