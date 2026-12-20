-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.TwoStepReqPrompt
-- Decompile time: 1.95 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local UIBlox = require(Parent_2.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Images = UIBlox.App.ImageSet.Images
local MultiTextLocalizer = require(Parent.Locale.MultiTextLocalizer)
local v1 = Roact.Component:extend(script.Name)
v1.defaultProps = {anchorPoint = Vector2.new(0.5, 0.5), position = UDim2.new(0.5, 0, 0.5, 0)}

function v1.render(a1) -- Line: 35; upvalues: Roact (val), MultiTextLocalizer (val)
    return Roact.createElement(
        MultiTextLocalizer,
        {
            keys = {
                title = {key = "Authentication.TwoStepVerification.Title.VerificationRequired"},
                message = {key = "Authentication.TwoStepVerification.Label.TwoStepRequired"},
                cancel = {key = "Authentication.TwoStepVerification.Action.Cancel"},
                backToGame = {key = "IAPExperience.PurchaseSuccess.Action.BackToGame"},
                gotoSecurity = {key = "Authentication.TwoStepVerification.Action.GoToSecurity"},
            },
            render = function(a1_2) -- Line: 54; upvalues: a1 (val); types: a1_2: table
                return a1:renderAlert(a1_2)
            end,
        }
    )
end

function v1:renderAlert(a2)
    -- Line: 60
    -- upvalues: ButtonType (val), Roact (val), InteractiveAlert (val), Images (val)
    -- types: self: table, a2: table
    local v1
    local props = self.props

    if not props.openSecuritySettings then
        v1 = {
            buttons = {
                {
                    buttonType = ButtonType.PrimarySystem,
                    props = {
                        onActivated = props.closePrompt,
                        text = a2.backToGame,
                        inputIcon = props.doneControllerIcon,
                    },
                },
            },
        }
    else
        v1 = {
            buttons = {
                {
                    props = {
                        onActivated = props.closePrompt,
                        text = a2.cancel,
                        inputIcon = props.cancelControllerIcon,
                    },
                },
                {
                    buttonType = ButtonType.PrimarySystem,
                    props = {
                        onActivated = props.openSecuritySettings,
                        text = a2.gotoSecurity,
                        inputIcon = props.doneControllerIcon,
                    },
                },
            },
        }
    end

    return Roact.createElement(
        InteractiveAlert,
        {
            anchorPoint = props.anchorPoint,
            position = props.position,
            screenSize = props.screenSize,
            title = a2.title,
            titleIcon = Images["icons/status/error_large"],
            bodyText = a2.message,
            buttonStackInfo = v1,
        }
    )
end

return v1