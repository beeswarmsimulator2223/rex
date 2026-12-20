-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.LeaveGroupDialog.LeaveGroupDialog
-- Decompile time: 1.07 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local SocialLibraries = require(AppChat.SocialLibraries)

require(AppChat.types)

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

function LeaveGroupDialog(a1)
    -- Line: 54
    -- upvalues: Cryo (val), u21 (val), React (val), Warning (val)
    -- types: a1: table
    return React.createElement(Warning, (Cryo.Dictionary.join(u21, a1)))
end

return LeaveGroupDialog