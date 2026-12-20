-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.EditChatGroupNameDialog.EditChatGroupNameDialog
-- Decompile time: 1.49 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local SocialLibraries = require(AppChat.SocialLibraries)

require(AppChat.types)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local TextInput = SocialLibraries.Components.AlertViews.TextInput
local usePositionOffsetForVirtualKeyboard = require(AppChat.Hooks.usePositionOffsetForVirtualKeyboard)
local u25 = {
    titleText = "Placeholder",
    cancelText = "CancelText",
    confirmText = "ConfirmText",
    soakAreaTransparency = 0.8,
}
u25.soakAreaColor3 = Color3.fromRGB(25, 25, 25)

function EditChatGroupNameDialog(a1)
    -- Line: 46
    -- upvalues: Cryo (val), u25 (val), usePositionOffsetForVirtualKeyboard (val), React (val), TextInput (val)
    -- types: a1: table
    return React.createElement(
        TextInput,
        Cryo.Dictionary.join(
            Cryo.Dictionary.join(u25, a1),
            {
                shouldAdjustForKeyboard = (usePositionOffsetForVirtualKeyboard({isNearBottomOfScreen = false})) == nil,
            }
        )
    )
end

return EditChatGroupNameDialog