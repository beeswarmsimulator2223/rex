-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.useTextChannelWindowComposerViewModel
-- Decompile time: 8.71 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local Autocomplete = require(Parent.ChatUIPrimitives.Autocomplete)

require(Parent.ChatUIPrimitives.MessageComposer)

local Logger = require(script.Parent.Logger)
local sendMessageDraft = require(script.Parent.TextChannelWindowExpressionTray.sendMessageDraft)
local FFlagExpChatTextChannelWindowDictationHandsFree = require(script.Parent.Flags.FFlagExpChatTextChannelWindowDictationHandsFree)

return function(a1)
    -- Line: 32
    -- upvalues: React (val), sendMessageDraft (val), Autocomplete (val)
    -- upvalues: FFlagExpChatTextChannelWindowDictationHandsFree (val), Responsive (val), Logger (val)
    -- types: a1: table
    local canChat = a1.canChat
    local canChatFreely = a1.canChatFreely
    local targetChannel = a1.targetChannel
    local disabledOverlay = a1.disabledOverlay
    local onSend = a1.onSend
    local windowName = a1.windowName
    local v1 = {canChat, disabledOverlay}
    local v2 = React.useMemo(
        function() -- Line: 40; upvalues: canChat (val), disabledOverlay (val)
            return {canSend = canChat, upsell = if not canChat then disabledOverlay else nil}
        end,
        v1
    )
    local v3 = {onSend, targetChannel, canChatFreely}
    local v4 = React.useMemo(
        function()
            -- Line: 47
            -- upvalues: sendMessageDraft (upval), targetChannel (val), canChatFreely (val), onSend (val)
            return {
                sendMessageDraft = function(a1)
                    -- Line: 49
                    -- upvalues: sendMessageDraft (upval), targetChannel (upval), canChatFreely (upval), onSend (upval)
                    sendMessageDraft(a1, targetChannel, canChatFreely, onSend)
                end,
            }
        end,
        v3
    )
    v1 = React.useMemo(
        function() -- Line: 55; upvalues: Autocomplete (upval)
            return {sources = {(Autocomplete.BuiltIn.Emoji({id = "textChannelWindowEmoji"}))}}
        end,
        {}
    )
    v3 = false

    if FFlagExpChatTextChannelWindowDictationHandsFree then
        v3 = Responsive.usePreferredInput() == Responsive.Input.Directional
    end

    local u39 = FFlagExpChatTextChannelWindowDictationHandsFree

    if u39 then
        u39 = not v3
    end

    local v5 = {windowName, u39}

    return {
        maximumCharacterLimit = 200,
        chatAvailability = v2,
        messageDelivery = v4,
        autocomplete = v1,
        expressionTray = a1.expressionTray,
        dictation = React.useMemo(
            function() -- Line: 68; upvalues: windowName (val), Logger (upval), u39 (val)
                return {surfaceName = windowName, logger = Logger, handsFreeEnabled = u39}
            end,
            v5
        ),
        placeholderText = a1.placeholderText,
        textBoxRef = a1.textBoxRef,
        fontFace = a1.fontFace,
    }
end