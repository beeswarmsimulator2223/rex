-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Components.FeedbackApp
-- Decompile time: 4.14 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UIBlox = require(CorePackages.Packages.UIBlox)
local ColorMode = (require(CorePackages.Packages.Foundation)).Enums.ColorMode
local t = require(CorePackages.Packages.t)
local Parent = script.Parent.Parent
local withStyle = UIBlox.Core.Style.withStyle
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local Dark = ColorMode.Dark
local SetFeedbackFlowState = require(Parent.Actions.SetFeedbackFlowState)
local SetScreenSize = require(Parent.Actions.SetScreenSize)
local withLocalization = require(CorePackages.Workspace.Packages.Localization).withLocalization
local Assets = require(Parent.Resources.Assets)
local FeedbackReportDialog = require(Parent.Components.FeedbackReportDialog)
local RefinedFeedbackBar = require(Parent.Components.RefinedFeedbackBar)
local FeedbackSubmissionToast = require(Parent.Components.FeedbackSubmissionToast)
local HelpModal = require(Parent.Components.HelpModal)
local OnboardingModal = require(Parent.Components.OnboardingModal)
local FFlagInExperienceUseAppStyleProvider = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagInExperienceUseAppStyleProvider
local v1 = Roact.PureComponent:extend("FeedbackApp")
v1.validateProps = t.strictInterface({setScreenGuiSize = t.callback})

function v1.render(a1)
    -- Line: 48
    -- upvalues: Roact (val), FFlagInExperienceUseAppStyleProvider (val), AppStyleProvider (val), UIBlox (val)
    -- upvalues: Dark (val), FeedbackSubmissionToast (val), HelpModal (val), OnboardingModal (val)
    -- upvalues: FeedbackReportDialog (val), withLocalization (val), withStyle (val), RefinedFeedbackBar (val)
    -- upvalues: Assets (val)
    local createElement = Roact.createElement
    local Provider = if not FFlagInExperienceUseAppStyleProvider then
        UIBlox.Core.Style.Provider
    else
        AppStyleProvider
    local v1 = {}
    local createElement_2 = Roact.createElement
    local v2 = {
        AutoLocalize = false,
        IgnoreGuiInset = true,
        OnTopOfCoreBlur = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    v2[Roact.Change.AbsoluteSize] = a1.props.setScreenGuiSize
    v1.Gui = createElement_2(
        "ScreenGui",
        v2,
        {
            ScreenFrame = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, ZIndex = 10, Size = UDim2.new(1, 0, 1, 0)},
                {
                    FeedbackSubmissionToast = Roact.createElement(FeedbackSubmissionToast),
                    HelpModal = Roact.createElement(HelpModal),
                    OnboardingModal = Roact.createElement(OnboardingModal),
                    FeedbackReportDialog = Roact.createElement(FeedbackReportDialog),
                }
            ),
            RefinedFeedbackBar = withLocalization({feedbackBarText = "CoreScripts.Feedback.FeedbackBar.MainLabel"})(function(a1)
                -- Line: 80
                -- upvalues: withStyle (upval), Roact (upval), RefinedFeedbackBar (upval), Assets (upval)
                return withStyle(function(a1_2)
                    -- Line: 81
                    -- upvalues: Roact (upval), RefinedFeedbackBar (upval), a1 (val), Assets (upval)
                    local Font = a1_2.Font
                    return Roact.createElement(
                        RefinedFeedbackBar,
                        {
                            leftHint = {
                                maxWidth = 200,
                                text = a1.feedbackBarText,
                                hintTextSize = Font.BaseSize * Font.Body.RelativeSize,
                                icon = Assets.Images.FeedbackBarHintIcon,
                            },
                        },
                        {}
                    )
                end)
            end),
        }
    )

    return createElement(
        Provider,
        if not FFlagInExperienceUseAppStyleProvider then {} else {style = {themeName = Dark}},
        v1
    )
end

return RoactRodux.connect(
    function() -- Line: 98
    end,
    function(a1) -- Line: 98; upvalues: SetScreenSize (val), SetFeedbackFlowState (val)
        return {
            setScreenGuiSize = function(a1_2) -- Line: 100; upvalues: a1 (val), SetScreenSize (upval)
                a1(SetScreenSize(a1_2.AbsoluteSize))
            end,
            setFeedbackFlowState = function(a1_2) -- Line: 103; upvalues: a1 (val), SetFeedbackFlowState (upval)
                a1(function(a1) -- Line: 104; upvalues: SetFeedbackFlowState (upval), a1_2 (val)
                    a1:dispatch((SetFeedbackFlowState(a1_2)))
                end)
            end,
        }
    end
)(v1)