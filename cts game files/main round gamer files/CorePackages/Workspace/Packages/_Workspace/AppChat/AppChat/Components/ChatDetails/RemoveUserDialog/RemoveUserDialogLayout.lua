-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.RemoveUserDialog.RemoveUserDialogLayout
-- Decompile time: 2.09 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local SocialLibraries = require(AppChat.SocialLibraries)
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local memo = React.memo
local ResponseIndicator = SocialLibraries.Components.ResponseIndicator
local RemoveUserDialog = require(script.Parent.RemoveUserDialog)
local u32 = {}

function RemoveUserDialogLayout(a1)
    -- Line: 42
    -- upvalues: Cryo (val), u32 (val), useStyle (val), React (val), RemoveUserDialog (val), ResponseIndicator (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.join(u32, a1)
    local v2 = useStyle()
    local createElement = React.createElement
    local v3 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
    local v4 = {}
    local isModalVisible = v1.isModalVisible and React.createElement(RemoveUserDialog, v1)
    v4.RemoveUserDialog = isModalVisible
    local isLoading = v1.isLoading
        and React.createElement(
            ResponseIndicator,
            {
                soakAreaColor3 = v2.Theme.Overlay.Color,
                soakAreaTransparency = v2.Theme.Overlay.Transparency,
            }
        )
    v4.ResponseIndicator = isLoading

    return createElement("Frame", v3, v4)
end

return memo(RemoveUserDialogLayout)