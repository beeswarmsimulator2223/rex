-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.AddFriendsEntry
-- Decompile time: 2.73 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local memo = React.memo
local IconWithTextCell = require(AppChat.Components.Cells.IconWithTextCell)
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local DomLocators = require(AppChat.Utils.DomLocators)
local u26 = {
    Text = "(translated 'add friends' text here)",
    iconSize = 36,
    iconCellWidth = 60,
    cellHeight = 64,
    LayoutOrder = 0,
}

function AddFriendsEntry(a1)
    -- Line: 36
    -- upvalues: Cryo (val), u26 (val), React (val), IconWithTextCell (val), FFlagDebugAppChatEnableDomLocators (val)
    -- upvalues: DomLocators (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.join(u26, a1)
    return React.createElement(
        IconWithTextCell,
        {
            showDivider = false,
            Size = UDim2.new(1, 0, 0, v1.cellHeight),
            primaryIcon = v1.iconImage,
            primaryIconSize = v1.iconSize,
            iconCellWidth = v1.iconCellWidth,
            Text = v1.Text,
            onActivated = v1.onActivated,
            LayoutOrder = v1.LayoutOrder,
            style = v1.style,
            testId = if not FFlagDebugAppChatEnableDomLocators then
                nil
            else
                DomLocators.chatDetailsListActionButton(v1.Text),
        }
    )
end

return memo(AddFriendsEntry)