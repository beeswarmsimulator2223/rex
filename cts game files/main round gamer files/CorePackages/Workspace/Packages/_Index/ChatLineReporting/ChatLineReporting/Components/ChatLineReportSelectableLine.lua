-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Components.ChatLineReportSelectableLine
-- Decompile time: 2.51 ms

local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
local Parent = ChatLineReporting.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled
local getPresetIconRichText = ExpChatShared.getPresetIconRichText
local isPresetMessage = ExpChatShared.isPresetMessage
local getMessageText = require(ChatLineReporting.Common.getMessageText)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local View = Foundation.View
local Constants = require(ChatLineReporting.Common.Constants)
local ChatLineReportEyebrow = require(ChatLineReporting.Components.ChatLineReportEyebrow)

return function(a1)
    -- Line: 33
    -- upvalues: React (val), getMessageText (val), View (val), Constants (val), ChatLineReportEyebrow (val), Text (val)
    -- upvalues: FFlagExpChatPresetChatEnabled (val), isPresetMessage (val), getPresetIconRichText (val)
    -- types: a1: table
    local v1, v2 = React.useState(nil)
    local v3 = getMessageText(a1.message.useTranslation, a1.message.translation, a1.message.text)
    local prefixText = a1.message.prefixText
    local v4 = v1 or prefixText or ""
    local userId = a1.message.userId

    if userId and userId.data then
        local names = userId.data.userProfiles[1].names
        v2((string.gsub(v4, names.displayName, names.combinedName)))
    end

    local createElement = React.createElement
    local v5 = {
        LayoutOrder = 2,
        tag = "col",
        Size = UDim2.new(0, a1.scrollViewSizeX - Constants.SelectableLineScrollbarOffset, 1, 0),
    }
    local v6 = {
        eyebrow = React.createElement(
            ChatLineReportEyebrow,
            {message = a1.message, localizedText = a1.localizedText}
        ),
    }
    local createElement_3 = React.createElement
    local v7 = {RichText = true, tag = "auto-xy text-wrap text-align-x-left", LayoutOrder = 2}
    local v8 = if not FFlagExpChatPresetChatEnabled or not isPresetMessage(a1.message) then
        ("%* %*"):format(v4, v3)
    else
        ("%* %* %*"):format(v4, v3, (getPresetIconRichText(18)))
    v7.Text = v8
    v6.chatText = createElement_3(Text, v7)

    return createElement(View, v5, v6)
end