-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.ChannelChip
-- Decompile time: 2.69 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local ExpChatShared = require(Parent.ExpChatShared)
local useCursor = UIBlox.App.SelectionCursor.useCursor
local Config = require(ExpChat.Config)
local GetFFlagTextChatEnableUniverseChatTabs = ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
local FFlagExpChatChannelChipMaxWidth = require(ExpChat.Flags.FFlagExpChatChannelChipMaxWidth)

return function(a1)
    -- Line: 16
    -- upvalues: useCursor (val), GetFFlagTextChatEnableUniverseChatTabs (val), React (val), Config (val)
    -- upvalues: FFlagExpChatChannelChipMaxWidth (val)
    local v1 = useCursor()
    local v2 = (a1.targetTextChannelDisplayName or "") ~= ""
    local v3 = GetFFlagTextChatEnableUniverseChatTabs() and not a1.developerChannelTabsEnabled
    local v4 = v2 and (not a1.isChannelBarVisible or v3)
    local createElement = React.createElement
    local v5 = {
        AutomaticSize = Enum.AutomaticSize.XY,
        BackgroundTransparency = 1,
        Font = Config.ChatInputBarFont,
        SelectionImageObject = v1,
        Size = UDim2.fromScale(0, 1),
        Text = a1.targetTextChannelDisplayName or "",
        TextColor3 = Config.ChatInputBarTextColor3,
        TextSize = Config.ChatInputBarTextSize,
        TextTransparency = a1.transparency or 1,
        TextTruncate = if not FFlagExpChatChannelChipMaxWidth then nil else Enum.TextTruncate.SplitWord,
        TextWrapped = not FFlagExpChatChannelChipMaxWidth,
        Visible = v4,
    }
    v5[React.Change.AbsoluteSize] = a1.onAbsoluteSizeChanged
    v5[React.Event.Activated] = a1.onChannelChipActivated
    local v6 = createElement(
        "TextButton",
        v5,
        if not FFlagExpChatChannelChipMaxWidth then
            nil
        else
            {
                FlexItem = React.createElement(
                    "UIFlexItem",
                    {FlexMode = Enum.UIFlexMode.Shrink}
                ),
            }
    )

    if not FFlagExpChatChannelChipMaxWidth then
        return v6
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.fromScale(0.4, 0),
        },
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            Chip = v6,
        }
    )
end