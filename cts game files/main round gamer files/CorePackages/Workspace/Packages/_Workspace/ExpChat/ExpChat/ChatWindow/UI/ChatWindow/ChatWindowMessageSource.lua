-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.UI.ChatWindow.ChatWindowMessageSource
-- Decompile time: 5.32 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local Dictionary = require(Parent.llama).Dictionary
local ExpChatShared = require(Parent.ExpChatShared)
local useStableSignal = require(Parent.ChatUIPrimitives).Hooks.useStableSignal
local GetMessagesStore = require(ExpChat.Stores.GetMessagesStore)
local ChatWindow = require(script.Parent.ChatWindow)
local createMessageChildren = require(script.Parent.createMessageChildren)
local useV2MessagePool = require(ExpChat.ChatWindow.UI.BottomLockedScrollViewV3.useV2MessagePool)
local FFlagExpChatEnableV2ChatWindow = require(ExpChat.Flags.FFlagExpChatEnableV2ChatWindow)
local FFlagExpChatRewriteInline = require(ExpChat.Flags.FFlagExpChatRewriteInline)
local getFFlagChatWindowUseCallbackOptimizations = require(ExpChat.Flags.getFFlagChatWindowUseCallbackOptimizations)
local GetFFlagTextChatEnableUniverseChatTabs = ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
local isGlobalChatMessage = require(ExpChat.isGlobalChatMessage)

return function(a1)
    -- Line: 65
    -- upvalues: useStableSignal (val), React (val), isGlobalChatMessage (val)
    -- upvalues: getFFlagChatWindowUseCallbackOptimizations (val), GetMessagesStore (val)
    -- upvalues: FFlagExpChatEnableV2ChatWindow (val), useV2MessagePool (val), FFlagExpChatRewriteInline (val)
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), createMessageChildren (val), ChatWindow (val)
    -- upvalues: Dictionary (val)
    -- types: a1: table
    local v1
    local v2, v3 = useStableSignal({})
    local v4 = React.useRef(nil)
    local useCallback = React.useCallback
    local v5 = if not getFFlagChatWindowUseCallbackOptimizations() then
        nil
    else
        {a1.resetTargetChannel, a1.activateWhisperMode}
    local u21 = useCallback(
        function(a1_2) -- Line: 70; upvalues: isGlobalChatMessage (upval), a1 (val)
            if isGlobalChatMessage(a1_2) then
                return
            end

            a1.resetTargetChannel()

            local v1 = tonumber(a1_2.userId)

            if v1 then
                a1.activateWhisperMode(v1)
            end
        end,
        v5
    )
    local v6 = GetMessagesStore(false)
    v5 = React.useBinding(0)
    local u31 = a1.textTransparency or v5
    local children = nil

    if FFlagExpChatEnableV2ChatWindow then
        v1 = {enabled = true, visible = a1.visible, messagesStore = v6, textTransparency = u31}
        local chatWindowSettings = a1.chatWindowSettings or {}
        v1.chatWindowSettings = chatWindowSettings
        v1.isSpatialUIEnabled = a1.isSpatialUIEnabled or false
        v1.onTextMessageLabelButtonActivated = u21
        v1.targetTextChannel = a1.targetTextChannel
        v1.isChannelBarVisible = a1.isChannelBarVisible
        v1.showTranslationButton = a1.showTranslationButton or false
        v1.chatWindowTransparencyBindable = if not FFlagExpChatRewriteInline then
            nil
        else
            a1.transparencyValue
        v1.selectedChannelName = if not GetFFlagTextChatEnableUniverseChatTabs() then
            nil
        else
            a1.selectedChannelName
        children = useV2MessagePool(v1).children
    end

    local useMemo = React.useMemo
    local v7 = {
        a1.messages,
        a1.verifiedUserIds,
        u31,
        a1.transparencyValue,
        a1.chatWindowSettings,
        a1.showTranslationButton,
        a1.isSpatialUIEnabled,
        u21,
    }
    local v8 = useMemo(
        function()
            -- Line: 111
            -- upvalues: FFlagExpChatEnableV2ChatWindow (upval), createMessageChildren (upval), a1 (val), u31 (val)
            -- upvalues: u21 (val)
            if FFlagExpChatEnableV2ChatWindow then
                return nil
            end

            local v1 = createMessageChildren
            local v2 = {}
            local messages = a1.messages or {}
            v2.messages = messages
            local verifiedUserIds = a1.verifiedUserIds or {}
            v2.verifiedUserIds = verifiedUserIds
            v2.textTransparency = u31
            v2.transparencyValue = a1.transparencyValue
            v2.chatWindowSettings = a1.chatWindowSettings
            v2.showTranslationButton = a1.showTranslationButton or false
            v2.isSpatialUIEnabled = a1.isSpatialUIEnabled
            v2.onTextMessageLabelButtonActivated = u21

            return v1(v2)
        end,
        v7
    )
    v1 = if not FFlagExpChatEnableV2ChatWindow then v8 else children

    if v4.current ~= v1 then
        v3(
            v1 or {}
        )

        v4.current = v1
    end

    return React.createElement(
        ChatWindow,
        Dictionary.join(
            a1,
            {messageComponentsSignal = v2}
        )
    )
end