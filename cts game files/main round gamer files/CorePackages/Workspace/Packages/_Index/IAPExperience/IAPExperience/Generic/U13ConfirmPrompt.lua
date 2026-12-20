-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.U13ConfirmPrompt
-- Decompile time: 1.71 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local UIBlox = require(Parent_2.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local MultiTextLocalizer = require(Parent.Locale.MultiTextLocalizer)
local U13ConfirmType = require(Parent_3.U13ConfirmType)
local v1 = Roact.Component:extend(script.Name)
v1.defaultProps = {anchorPoint = Vector2.new(0.5, 0.5), position = UDim2.new(0.5, 0, 0.5, 0)}

function v1.getMessage(a1, a2, a3) -- Line: 36; upvalues: U13ConfirmType (val); types: a1: table, a2: table
    if a3 == U13ConfirmType.U13PaymentModal then
        return a2.u13PaymentModal
    end

    if a3 == U13ConfirmType.U13MonthlyThreshold1Modal then
        return a2.u13MonthlyThreshold1Modal
    end

    if a3 == U13ConfirmType.U13MonthlyThreshold2Modal then
        return a2.u13MonthlyThreshold2Modal
    end

    if a3 == U13ConfirmType.ParentalConsentWarningPaymentModal13To17 then
        return a2.parentalConsentWarningPaymentModal13To17
    end
end

function v1.render(a1) -- Line: 48; upvalues: Roact (val), MultiTextLocalizer (val)
    return Roact.createElement(
        MultiTextLocalizer,
        {
            keys = {
                title = {key = "IAPExperience.U13Confirm.Title.Warning"},
                u13PaymentModal = {key = "IAPExperience.U13Confirm.Text.U13PaymentModal"},
                u13MonthlyThreshold1Modal = {key = "IAPExperience.U13Confirm.Text.U13MonthlyThreshold1Modal"},
                u13MonthlyThreshold2Modal = {key = "IAPExperience.U13Confirm.Text.U13MonthlyThreshold2Modal"},
                parentalConsentWarningPaymentModal13To17 = {key = "IAPExperience.U13Confirm.Text.ParentalConsentWarningPaymentModal13To17"},
                confirm = {key = "IAPExperience.U13Confirm.Action.Confirm"},
                cancel = {key = "IAPExperience.U13Confirm.Action.Cancel"},
            },
            render = function(a1_2) -- Line: 73; upvalues: a1 (val); types: a1_2: table
                return a1:renderAlert(a1_2)
            end,
        }
    )
end

function v1:renderAlert(a2)
    -- Line: 79
    -- upvalues: Roact (val), InteractiveAlert (val), ButtonType (val)
    -- types: self: table, a2: table
    local props = self.props
    return Roact.createElement(
        InteractiveAlert,
        {
            anchorPoint = props.anchorPoint,
            position = props.position,
            screenSize = props.screenSize,
            title = a2.title,
            bodyText = self:getMessage(a2, props.modalType),
            buttonStackInfo = {
                buttons = {
                    {
                        props = {
                            onActivated = props.cancelActivated,
                            text = a2.cancel,
                            inputIcon = props.cancelControllerIcon,
                        },
                    },
                    {
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            onActivated = props.doneActivated,
                            text = a2.confirm,
                            inputIcon = props.doneControllerIcon,
                        },
                    },
                },
            },
        }
    )
end

return v1