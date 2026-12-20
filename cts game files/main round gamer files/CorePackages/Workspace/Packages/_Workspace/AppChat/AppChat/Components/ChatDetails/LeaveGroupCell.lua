-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.LeaveGroupCell
-- Decompile time: 2.65 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local memo = React.memo
local IconWithTextCell = require(AppChat.Components.Cells.IconWithTextCell)
local RoactFitComponents = require(Parent.LuaSocialLibrariesDeps).RoactFitComponents
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local DomLocators = require(AppChat.Utils.DomLocators)
local u30 = {
    leaveGroupText = "leaveGroupText",
    cellHeight = 64,
    iconCellWidth = 60,
    marginTop = 12,
    LayoutOrder = 0,
}

function LeaveGroupCell(a1)
    -- Line: 37
    -- upvalues: Cryo (val), u30 (val), React (val), RoactFitComponents (val), IconWithTextCell (val)
    -- upvalues: FFlagDebugAppChatEnableDomLocators (val), DomLocators (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.join(u30, a1)
    return React.createElement(
        RoactFitComponents.FitFrameVertical,
        {
            BackgroundTransparency = 1,
            LayoutOrder = v1.LayoutOrder,
            width = UDim.new(1, 0),
            margin = {left = 0, right = 0, bottom = 0, top = v1.marginTop},
        },
        {
            LeaveGroupRow = React.createElement(
                IconWithTextCell,
                {
                    showDivider = false,
                    LayoutOrder = v1.LayoutOrder,
                    onActivated = v1.onActivated,
                    primaryIcon = v1.iconImage,
                    Size = UDim2.new(1, 0, 0, v1.cellHeight),
                    style = v1.style,
                    Text = v1.leaveGroupText,
                    iconCellWidth = v1.iconCellWidth,
                    testId = if not FFlagDebugAppChatEnableDomLocators then
                        nil
                    else
                        DomLocators.chatDetailsListActionButton(v1.leaveGroupText),
                }
            ),
        }
    )
end

return memo(LeaveGroupCell)