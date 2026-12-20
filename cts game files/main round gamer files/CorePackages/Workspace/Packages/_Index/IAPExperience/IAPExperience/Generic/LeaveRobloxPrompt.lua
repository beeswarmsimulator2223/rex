-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.LeaveRobloxPrompt
-- Decompile time: 2.07 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Roact = require(Parent.Roact)
local UIBlox = require(Parent.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local MultiTextLocalizer = require(Parent_2.Locale.MultiTextLocalizer)
local v1 = Roact.Component:extend(script.Name)
v1.defaultProps = {anchorPoint = Vector2.new(0.5, 0.5), position = UDim2.new(0.5, 0, 0.5, 0)}

function v1.render(a1) -- Line: 27; upvalues: Roact (val), MultiTextLocalizer (val)
    return Roact.createElement(
        MultiTextLocalizer,
        {
            keys = {
                TitleText = {key = "IAPExperience.LeaveRoblox.Title.LeavingRoblox"},
                BodyText = {key = "IAPExperience.LeaveRoblox.Text.ExternalWebsiteWarning"},
                ButtonCancel = {key = "IAPExperience.LeaveRoblox.Action.Cancel"},
                ButtonContinue = {key = "IAPExperience.LeaveRoblox.Action.Continue"},
            },
            render = function(a1_2) -- Line: 43; upvalues: a1 (val); types: a1_2: table
                return a1:renderAlert(a1_2)
            end,
        }
    )
end

function v1:renderAlert(a2)
    -- Line: 49
    -- upvalues: Roact (val), InteractiveAlert (val), ButtonType (val)
    -- types: self: table, a2: table
    return (Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Active = true,
            Selectable = false,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        },
        {
            AlertWindow = Roact.createElement(
                InteractiveAlert,
                {
                    title = a2.TitleText,
                    bodyText = a2.BodyText,
                    buttonStackInfo = {
                        buttons = {
                            {
                                buttonType = ButtonType.Secondary,
                                props = {
                                    onActivated = self.props.cancelActivated,
                                    text = a2.ButtonCancel,
                                },
                            },
                            {
                                buttonType = ButtonType.PrimarySystem,
                                props = {
                                    onActivated = self.props.continueActivated,
                                    text = a2.ButtonContinue,
                                },
                            },
                        },
                    },
                    screenSize = self.props.screenSize,
                }
            ),
        }
    ))
end

return v1