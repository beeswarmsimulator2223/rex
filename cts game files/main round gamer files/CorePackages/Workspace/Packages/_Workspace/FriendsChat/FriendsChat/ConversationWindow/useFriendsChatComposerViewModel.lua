-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.useFriendsChatComposerViewModel
-- Decompile time: 4.12 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local React = require(Parent.React)

require(Parent.Foundation)

local ExpChatShared = require(Parent.ExpChatShared)
local Autocomplete = require(Parent.ChatUIPrimitives.Autocomplete)

require(Parent.ChatUIPrimitives.MessageComposer)

local MessageDraftModel = require(Parent.ChatUIPrimitives.MessageDraftModel)
local FFlagFriendsChatVoiceTyping = require(FriendsChat.Flags.FFlagFriendsChatVoiceTyping)
local FFlagExpChatComposerTextWrap = require(Parent.SharedFlags).FFlagExpChatComposerTextWrap
local u40 = ExpChatShared.Logger:new(script.Name)

return function(a1)
    -- Line: 44
    -- upvalues: React (val), MessageDraftModel (val), Autocomplete (val), FFlagFriendsChatVoiceTyping (val), u40 (val)
    -- upvalues: FFlagExpChatComposerTextWrap (val)
    -- types: a1: table
    local canLocalUserChat = a1.canLocalUserChat
    local timeoutOverlay = a1.timeoutOverlay
    local onSend = a1.onSend
    local onFocusGained = a1.onFocusGained
    local onFocusLost = a1.onFocusLost
    local onDictationActiveChanged = a1.onDictationActiveChanged
    local v1 = {canLocalUserChat, timeoutOverlay}
    local v2 = React.useMemo(
        function() -- Line: 52; upvalues: canLocalUserChat (val), timeoutOverlay (val)
            return {
                canSend = canLocalUserChat,
                reason = if not canLocalUserChat then "timedOut" else nil,
                upsell = timeoutOverlay,
            }
        end,
        v1
    )
    local v3 = {onSend}
    local v4 = React.useMemo(
        function() -- Line: 60; upvalues: MessageDraftModel (upval), onSend (val)
            return {
                sendMessageDraft = function(a1) -- Line: 62; upvalues: MessageDraftModel (upval), onSend (upval)
                    local v1 = MessageDraftModel.toPlainText(a1)

                    if v1 ~= nil then
                        onSend(v1)
                    end
                end,
            }
        end,
        v3
    )
    v1 = React.useMemo(
        function() -- Line: 72; upvalues: Autocomplete (upval)
            return {sources = {(Autocomplete.BuiltIn.Emoji({id = "friendsChatEmoji"}))}}
        end,
        {}
    )
    local v5 = {onFocusGained, onFocusLost}
    v3 = React.useCallback(
        function(a1) -- Line: 78; upvalues: onFocusGained (val), onFocusLost (val); types: a1: boolean
            if a1 then
                onFocusGained()
                return
            end

            onFocusLost()
        end,
        v5
    )
    local v6 = nil

    if FFlagFriendsChatVoiceTyping then
        local v7 = {onDictationActiveChanged}
        v6 = React.useMemo(
            function() -- Line: 90; upvalues: u40 (upval), onDictationActiveChanged (val)
                return {
                    surfaceName = "FriendsChat",
                    logger = u40,
                    onActiveChanged = onDictationActiveChanged,
                }
            end,
            v7
        )
    end

    return {
        chatAvailability = v2,
        messageDelivery = v4,
        autocomplete = v1,
        dictation = v6,
        onFocusChanged = v3,
        placeholderText = a1.placeholderText,
        maximumCharacterLimit = a1.maximumCharacterLimit,
        textWrapped = if not FFlagExpChatComposerTextWrap then nil else true,
        textBoxRef = a1.textBoxRef,
        navigationTargetRef = a1.navigationTargetRef,
        transparency = a1.transparency,
    }
end