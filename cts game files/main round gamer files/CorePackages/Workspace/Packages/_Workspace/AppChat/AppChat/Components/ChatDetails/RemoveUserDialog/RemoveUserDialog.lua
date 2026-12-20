-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.RemoveUserDialog.RemoveUserDialog
-- Decompile time: 1.70 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local SocialLibraries = require(AppChat.SocialLibraries)
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Warning = SocialLibraries.Components.AlertViews.Warning
local u21 = {
    titleText = "Placeholder title",
    bodyText = "Placeholder body",
    cancelText = "TempCancel",
    confirmText = "TempConfirm",
    failureTitleText = "FailureTitle",
    failureBodyText = "FailureBody",
    failureButtonText = "FailureButton",
    soakAreaTransparency = 0.8,
    displayFailed = false,
}
u21.soakAreaColor3 = Color3.fromRGB(25, 25, 25)
u21.width = UDim.new(0.8, 0)

function RemoveUserDialog(a1)
    -- Line: 55
    -- upvalues: Cryo (val), u21 (val), React (val), Warning (val)
    -- types: a1: table
    return React.createElement(Warning, (Cryo.Dictionary.join(u21, a1)))
end

return RemoveUserDialog