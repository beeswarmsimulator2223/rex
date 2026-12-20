-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ReportPage.ReportSentDialog
-- Decompile time: 3.34 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local ContextActionService = game:GetService("ContextActionService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent.Parent
local Assets = require(Parent.Resources.Assets)
local CloseReportSentDialog = require(Parent.Actions.CloseReportSentDialog)
local Constants = require(Parent.Resources.Constants)
local withLocalization = require(Parent.Localization.withLocalization)
local InfoDialog = require(Parent.Components.InfoDialog)
local FocusHandler = require(script.Parent.Parent.Connection.FocusHandler)
local v1 = t.strictInterface({
    isReportSentOpen = t.boolean,
    onDismiss = t.callback,
    inputType = t.optional(t.string),
})
local v2 = Roact.PureComponent:extend("ReportSentDialog")
v2.validateProps = v1

function v2.init(a1) -- Line: 34; upvalues: Roact (val)
    a1.buttonRef = Roact.createRef()
end

function v2:renderFocusHandler()
    -- Line: 38
    -- upvalues: Roact (val), FocusHandler (val), Constants (val), GuiService (val), ContextActionService (val)
    local createElement = Roact.createElement
    local v1 = {}
    local isReportSentOpen = false

    if self.props.inputType == Constants.InputType.Gamepad then
        isReportSentOpen = self.props.isReportSentOpen
    end

    v1.isFocused = isReportSentOpen

    function v1.didFocus() -- Line: 41; upvalues: GuiService (upval), self (val), ContextActionService (upval)
        GuiService:RemoveSelectionGroup("ReportSentDialogGroup")
        GuiService:AddSelectionParent("ReportSentDialogGroup", (self.buttonRef:getValue()))

        GuiService.SelectedCoreObject = self.buttonRef:getValue()
        local v1 = ContextActionService
        local ButtonB = Enum.KeyCode.ButtonB
        local ButtonY = Enum.KeyCode.ButtonY
        local ButtonX = Enum.KeyCode.ButtonX

        v1:BindCoreAction(
            "ReporSentDialogSinkAction",
            function(a1, a2) -- Line: 47
                return Enum.ContextActionResult.Sink
            end,
            false,
            ButtonB,
            ButtonY,
            ButtonX
        )
    end

    function v1.didBlur() -- Line: 51; upvalues: ContextActionService (upval), GuiService (upval)
        ContextActionService:UnbindCoreAction("ReporSentDialogSinkAction")
        GuiService:RemoveSelectionGroup("ReportSentDialogGroup")
    end

    return createElement(FocusHandler, v1)
end

function v2.render(a1) -- Line: 58; upvalues: withLocalization (val), Roact (val), InfoDialog (val), Assets (val)
    return withLocalization({
        titleText = "CoreScripts.InGameMenu.Report.ThanksForReport",
        bodyText = "CoreScripts.InGameMenu.Report.WillReviewBody",
        dismissText = "CoreScripts.InGameMenu.Ok",
    })(function(a1_2) -- Line: 63; upvalues: Roact (upval), InfoDialog (upval), Assets (upval), a1 (val)
        return Roact.createFragment({
            Dialog = Roact.createElement(
                InfoDialog,
                {
                    titleText = a1_2.titleText,
                    bodyText = a1_2.bodyText,
                    dismissText = a1_2.dismissText,
                    iconImage = Assets.Images.SuccessTick,
                    buttonRef = a1.buttonRef,
                    onDismiss = a1.props.onDismiss,
                    visible = a1.props.isReportSentOpen,
                }
            ),
            FocusHandler = a1:renderFocusHandler(),
        })
    end)
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 79
        return {
            isReportSentOpen = a1.report.reportSentOpen,
            inputType = a1.displayOptions.inputType,
        }
    end,
    function(a1) -- Line: 84; upvalues: CloseReportSentDialog (val)
        return {
            onDismiss = function() -- Line: 86; upvalues: a1 (val), CloseReportSentDialog (upval)
                a1(CloseReportSentDialog())
            end,
        }
    end
)(v2)