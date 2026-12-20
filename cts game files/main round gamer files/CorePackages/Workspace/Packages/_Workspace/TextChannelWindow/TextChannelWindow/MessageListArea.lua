-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.MessageListArea
-- Decompile time: 8.02 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.Signals)

local ChatUIPrimitives = require(Parent.ChatUIPrimitives)
local TextChannelWindowAnalytics = require(script.Parent.TextChannelWindowAnalytics)
local useTranslationToggleAvailable = require(script.Parent.useTranslationToggleAvailable)
local useInExperienceLocalization = require(Parent.ChatUIPrimitives).Hooks.useInExperienceLocalization
local FFlagTCWTranslationSupport = ChatUIPrimitives.Flags.FFlagTCWTranslationSupport
local FFlagExpChatTCWMessageList = require(script.Parent.Flags.FFlagExpChatTCWMessageList)
local FFlagExpChatMessageListFinishIntervals = ChatUIPrimitives.Flags.FFlagExpChatMessageListFinishIntervals
local FFlagExpChatMessageListInlineMetrics = ChatUIPrimitives.Flags.FFlagExpChatMessageListInlineMetrics
local MessageLayoutContainer = ChatUIPrimitives.MessageLayoutContainer
local MessageListContainer = if not FFlagExpChatTCWMessageList then
    nil
else
    if not FFlagExpChatMessageListFinishIntervals then
        nil
    else
        require(script.Parent.MessageListContainer)

return React.memo(function(a1)
    -- Line: 49
    -- upvalues: Foundation (val), useInExperienceLocalization (val), FFlagTCWTranslationSupport (val)
    -- upvalues: useTranslationToggleAvailable (val), React (val), TextChannelWindowAnalytics (val)
    -- upvalues: MessageListContainer (val), FFlagExpChatMessageListInlineMetrics (val), MessageLayoutContainer (val)
    -- types: a1: table
    local u4 = Foundation.Hooks.useTokens()
    local v1 = useInExperienceLocalization()
    local v2 = nil

    if FFlagTCWTranslationSupport then
        v2 = useTranslationToggleAvailable()
    end

    local useMemo = React.useMemo
    local v3 = {a1.windowName}
    local v4 = useMemo(
        function() -- Line: 60; upvalues: TextChannelWindowAnalytics (upval), a1 (val)
            return TextChannelWindowAnalytics.createOnScrollCallback(a1.windowName)
        end,
        v3
    )
    local useMemo_2 = React.useMemo
    local v5 = {u4.Size.Size_100, u4.Size.Size_200, u4.Size.Size_1400}
    local v6 = useMemo_2(
        function() -- Line: 64; upvalues: u4 (val)
            return {
                top = UDim.new(0, u4.Size.Size_100),
                bottom = UDim.new(0, u4.Size.Size_100),
                left = UDim.new(0, u4.Size.Size_200),
                right = UDim.new(0, u4.Size.Size_1400),
            }
        end,
        v5
    )

    if a1.channelState == "no-channel" then
        return React.createElement(
            Foundation.Empty,
            {
                icon = {name = "icons/status/oof_xlarge"},
                text = v1("CoreScripts.TextChat.Error.NoChannelSelected"),
            }
        )
    end

    if a1.channelState == "not-member" then
        return React.createElement(
            Foundation.Empty,
            {
                icon = {name = "icons/status/oof_xlarge"},
                text = v1("CoreScripts.TextChat.Error.NoChannelAccess"),
            }
        )
    end

    if a1.channelState ~= "member" then
        return React.createElement(
            Foundation.Empty,
            {
                icon = {name = "icons/status/oof_xlarge"},
                text = v1("CoreScripts.TextChat.InputBar.Hint.ChatUnavailable"),
            }
        )
    end

    if MessageListContainer then
        return React.createElement(
            MessageListContainer,
            {
                messagesSignal = a1.messagesSignal,
                onScroll = v4,
                contentPadding = v6,
                showAvatars = if not FFlagExpChatMessageListInlineMetrics then nil else a1.showAvatars,
            }
        )
    end

    return React.createElement(
        MessageLayoutContainer,
        {
            layoutStyle = "textLine",
            messagesSignal = a1.messagesSignal,
            fontFace = a1.fontFace,
            Size = UDim2.fromScale(1, 1),
            contentPadding = v6,
            onScroll = v4,
            selectableRows = a1.selectableRows,
            selectionCursor = a1.selectionCursor,
            isTranslationSettingEnabled = v2,
            onLatestUsernameChanged = a1.onLatestUsernameChanged,
        }
    )
end)