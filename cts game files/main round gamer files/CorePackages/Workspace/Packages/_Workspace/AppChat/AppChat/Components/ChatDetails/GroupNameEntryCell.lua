-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.GroupNameEntryCell
-- Decompile time: 7.34 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local memo = React.memo
local IconWithTextCell = require(AppChat.Components.Cells.IconWithTextCell)
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local DomLocators = require(AppChat.Utils.DomLocators)
local u26 = {
    groupNameText = "groupName",
    LayoutOrder = 1,
    iconCellWidth = 60,
    isDisabled = false,
    cellHeight = 36,
    paddingBottom = 12,
}

function GroupNameEntryCell(a1)
    -- Line: 40
    -- upvalues: Cryo (val), u26 (val), React (val), IconWithTextCell (val), FFlagDebugAppChatEnableDomLocators (val)
    -- upvalues: DomLocators (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.join(u26, a1)
    local Size_300 = if not v1.isDisabled then 0 else v1.style.Tokens.Size.Size_300

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = v1.LayoutOrder,
            Size = UDim2.fromScale(1, 0),
        },
        {
            padding = React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, Size_300),
                    PaddingBottom = UDim.new(0, v1.paddingBottom),
                }
            ),
        },
        {
            IconWithText = React.createElement(
                IconWithTextCell,
                {
                    showDivider = false,
                    LayoutOrder = 1,
                    primaryIcon = if not v1.isDisabled then v1.iconImage else nil,
                    Text = v1.groupNameText,
                    iconCellWidth = v1.iconCellWidth,
                    isDisabled = v1.isDisabled,
                    onActivated = v1.onActivated,
                    Size = UDim2.new(1, -Size_300, 0, v1.cellHeight),
                    style = v1.style,
                    testId = if not FFlagDebugAppChatEnableDomLocators then
                        nil
                    else
                        DomLocators.chatDetailsListActionButton(v1.groupNameText),
                }
            ),
        }
    )
end

return memo(GroupNameEntryCell)