-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.CoreUI.PushUpsellPrompt.PushUpsellPromptView
-- Decompile time: 2.29 ms

local Parent = script:FindFirstAncestor("VirtualEvents").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert

return function(a1) -- Line: 19; upvalues: React (val), InteractiveAlert (val), ButtonType (val); types: a1: table
    return React.createElement(
        InteractiveAlert,
        {
            title = a1.title,
            bodyText = a1.bodyText,
            position = UDim2.fromScale(0.5, 0.5),
            screenSize = a1.screenSize,
            buttonStackInfo = {
                buttons = {
                    {
                        isDefaultChild = true,
                        props = {onActivated = a1.onCancel, text = a1.cancelText},
                    },
                    {
                        isDefaultChild = false,
                        buttonType = ButtonType.PrimarySystem,
                        props = {onActivated = a1.onConfirm, text = a1.confirmText},
                    },
                },
            },
        }
    )
end