-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Components.ChatLineReportEyebrow
-- Decompile time: 1.84 ms

local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
local Parent = ChatLineReporting.Parent
local Constants = require(ChatLineReporting.Common.Constants)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local InputLabel = Foundation.InputLabel
local InputLabelSize = Foundation.Enums.InputLabelSize
local FFlagEnableGlobalChatAbuseReporting = (require(Parent.SharedFlags)).FFlagEnableGlobalChatAbuseReporting

local function getEyebrowText(a1, a2) -- Line: 20; upvalues: Constants (val); types: a1: string, a2: table
    if string.match(a1, Constants.ChannelTypes.Whisper) then
        return a2.localizedText.ChatEyebrowSentPrivately
    end

    return a2.localizedText.ChatEyebrowSentInAnotherChat
end

return function(a1)
    -- Line: 28
    -- upvalues: FFlagEnableGlobalChatAbuseReporting (val), Constants (val), React (val), View (val), InputLabel (val)
    -- upvalues: InputLabelSize (val)
    -- types: a1: table
    if FFlagEnableGlobalChatAbuseReporting and not a1.message.textChannel then
        return nil
    end

    if a1.message.textChannel.Name == Constants.ChannelTypes.General then
        return nil
    end

    local createElement = React.createElement
    local v1 = {}
    local createElement_2 = React.createElement
    local v2 = {RichText = true}
    local ChatEyebrowSentPrivately = if not string.match(a1.message.textChannel.Name, Constants.ChannelTypes.Whisper) then
        a1.localizedText.ChatEyebrowSentInAnotherChat
    else
        a1.localizedText.ChatEyebrowSentPrivately
    v2.Text = ChatEyebrowSentPrivately
    v2.size = InputLabelSize.Small
    v1.eyebrowLabel = createElement_2(InputLabel, v2)

    return (createElement(
        View,
        {
            tag = "auto-xy bg-shift-200 padding-left-xsmall padding-right-xsmall radius-small",
            LayoutOrder = 1,
        },
        v1
    ))
end