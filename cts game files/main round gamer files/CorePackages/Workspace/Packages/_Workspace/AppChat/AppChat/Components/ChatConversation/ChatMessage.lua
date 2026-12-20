-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ChatMessage
-- Decompile time: 51.08 ms

local AppChat = script:FindFirstAncestor("AppChat")

if not require(AppChat.Flags.FFlagAppChatRefactorChatMessage) then
    return require(script.Parent.ChatMessageDeprecated)
end

local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)

require(Parent.MomentsTypes)

local React = require(Parent.React)
local GetTextSize = require(Parent.Style).GetTextSize
local PlainText = require(script.Parent.PlainText)
local AssetCard = require(script.Parent.AssetCard)
local HiddenMessage = require(script.Parent.HiddenMessage)
local EnumMessageTypes = require(AppChat.Components.ChatConversation.EnumMessageTypes)
local ChatMessageContainer = require(script.Parent.ChatMessageContainer)
local Logger = require(script.Parent.Logger)
local pruneConsecutiveNewLines = require(AppChat.SocialLibraries).Utils.pruneConsecutiveNewLines
local getModeratedMaskText = require(AppChat.Utils.getModeratedMaskText)
local FFlagAppChatEnableAutotranslation = require(AppChat.Flags.FFlagAppChatEnableAutotranslation)
local FFlagAppChatSkipUnsupportedReplyQuote = require(AppChat.Flags.FFlagAppChatSkipUnsupportedReplyQuote)
local MessageModel = require(AppChat.Models.MessageModel)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Image = Foundation.Image
local ChatMessageContainerConstants = require(script.Parent.ChatMessageContainerConstants)
local BUBBLE_PADDING = ChatMessageContainerConstants.BUBBLE_PADDING
local TEXT_BUBBLE_X_PADDING = ChatMessageContainerConstants.TEXT_BUBBLE_X_PADDING
local TEXT_BUBBLE_X_WIDE_ADDITIONAL_PADDING = ChatMessageContainerConstants.TEXT_BUBBLE_X_WIDE_ADDITIONAL_PADDING
local u92 = {[EnumMessageTypes.PlainText] = {name = "PlainText", paddingOffset = 0, component = PlainText}}
u92[EnumMessageTypes.Link] = {name = "AssetCard", paddingOffset = 0, component = AssetCard}
local u97 = {name = "Hidden", paddingOffset = 0, component = HiddenMessage}

local function getMessageComponent(a1) -- Line: 56; upvalues: MessageModel (val), u97 (val), u92 (val)
    if a1 and a1.visibility == MessageModel.VisibilityTypes.Hidden then
        return u97
    end

    return u92[a1.messageType]
end

local useTokens = (require(Parent.Foundation)).Hooks.useTokens
local u104 = {}
u104.additionalProps = {
    onDetailsOpened = function() -- Line: 131
    end,
    openGameDetailsPage = function() -- Line: 132
    end,
}
u104.conversationId = nil
u104.BackgroundColor3 = nil
u104.content = ""
u104.debugElement = nil
u104.displayName = nil
u104.failed = false
u104.filteredForReceivers = false
u104.isIncoming = false
u104.isNewSender = false
u104.isSending = false
u104.isUnfiltered = false
u104.isLastMessageInMessageGroup = false
u104.isLastIncomingChatMessage = false
u104.visibility = nil
u104.messageType = nil
u104.moderated = false
u104.parentWidth = 0
u104.senderUserId = nil
u104.sent = nil
u104.showDateTime = false
u104.thumbnail = nil
u104.Transparency = nil
u104.wideMode = false
u104.viewProfileOnAvatarPressed = true

function u104.closeKeyboard() -- Line: 158
end

u104.inputBoxRef = nil
u104.repliesTo = nil
u104.translatedText = nil
u104.autotranslationOriginalTextFontSize = 16
u104.messageDefaultNoticeText = "PLACEHOLDER Not everyone in this chat can see your message."
u104.messageModeratedNoticeText = "PLACEHOLDER Your message was moderated and not sent."
u104.messageHiddenNoticeText = "PLACEHOLDER This message is not available"
u104.unknownUserText = "PLACEHOLDER unknown user"

return function(a1)
    -- Line: 170
    -- upvalues: Cryo (val), u104 (val), getModeratedMaskText (val), TEXT_BUBBLE_X_PADDING (val), BUBBLE_PADDING (val)
    -- upvalues: TEXT_BUBBLE_X_WIDE_ADDITIONAL_PADDING (val), useTokens (val), FFlagAppChatEnableAutotranslation (val)
    -- upvalues: React (val), GetTextSize (val), MessageModel (val), u97 (val), u92 (val)
    -- upvalues: pruneConsecutiveNewLines (val), FFlagAppChatSkipUnsupportedReplyQuote (val), Logger (val), View (val)
    -- upvalues: ChatMessageContainer (val), Image (val)
    -- types: a1: table
    local u57
    local u6 = Cryo.Dictionary.union(u104, a1)

    local function getModeratedText(a1) -- Line: 175; upvalues: getModeratedMaskText (upval), u6 (val)
        return getModeratedMaskText(u6.messageId or a1)
    end

    local function messageMaxWidth(a1, a2)
        -- Line: 179
        -- upvalues: TEXT_BUBBLE_X_PADDING (upval), BUBBLE_PADDING (upval)
        -- upvalues: TEXT_BUBBLE_X_WIDE_ADDITIONAL_PADDING (upval)
        -- types: a1: boolean, a2: number
        local v1 = (TEXT_BUBBLE_X_PADDING + BUBBLE_PADDING) * 2

        if a1 then
            v1 = v1 + TEXT_BUBBLE_X_WIDE_ADDITIONAL_PADDING
        end

        return a2 - v1
    end

    local u10 = useTokens()
    local u22 = if not FFlagAppChatEnableAutotranslation then
        React.useCallback(function(a1, a2, a3, a4, a5)
            -- Line: 215
            -- upvalues: GetTextSize (upval), BUBBLE_PADDING (upval)
            -- types: a1: number, a2: string, a3: number, a5: string?
            return GetTextSize(a2, a3, a4, Vector2.new(a1, 10000)).X
                + BUBBLE_PADDING * 2
        end)
    else
        React.useCallback(function(a1, a2, a3, a4, a5)
            -- Line: 194
            -- upvalues: GetTextSize (upval), u10 (val), BUBBLE_PADDING (upval)
            -- types: a1: number, a2: string, a3: number, a5: string?
            if a5 then
                return (math.max((GetTextSize(a2, u10.Typography.BodySmall.FontSize, a4, Vector2.new(a1, 10000))).X, (GetTextSize(a5, a3, a4, Vector2.new(a1, 10000))).X))
                    + BUBBLE_PADDING * 2
            end

            return GetTextSize(a2, a3, a4, Vector2.new(a1, 10000)).X
                + BUBBLE_PADDING * 2
        end)
    local u32 = if not u6 then
        u92[u6.messageType]
    else
        if u6.visibility ~= MessageModel.VisibilityTypes.Hidden then
            u92[u6.messageType]
        else
            u97
    local useMemo = React.useMemo
    local v1 = {messageMaxWidth, u6.wideMode, u6.parentWidth}
    local u44 = useMemo(
        function()
            -- Line: 229
            -- upvalues: u6 (val), TEXT_BUBBLE_X_PADDING (upval), BUBBLE_PADDING (upval)
            -- upvalues: TEXT_BUBBLE_X_WIDE_ADDITIONAL_PADDING (upval)
            local wideMode = u6.wideMode
            local parentWidth = u6.parentWidth
            local v1 = (TEXT_BUBBLE_X_PADDING + BUBBLE_PADDING) * 2

            if wideMode then
                v1 = v1 + TEXT_BUBBLE_X_WIDE_ADDITIONAL_PADDING
            end

            return parentWidth - v1
        end,
        v1
    )
    local v2 = pruneConsecutiveNewLines(u6.content)

    if not u6.moderated then
        u57 = v2
    else
        u57 = getModeratedMaskText(u6.messageId or v2)

        if not u57 then
            u57 = v2
        end
    end

    local repliesTo = u6.repliesTo

    if repliesTo then
        repliesTo = u6.repliesTo.messageType

        if repliesTo then
            repliesTo = u6.repliesTo.content
        end
    end

    if FFlagAppChatSkipUnsupportedReplyQuote and repliesTo then
        local repliesTo_2 = u6.repliesTo

        if not (if not repliesTo_2 then
            u92[repliesTo_2.messageType]
        else
            if repliesTo_2.visibility ~= MessageModel.VisibilityTypes.Hidden then
                u92[repliesTo_2.messageType]
            else
                u97) then
            repliesTo = false
        end
    end

    local BodyLarge = u10.Typography.BodyLarge
    local FontSize = BodyLarge.FontSize
    local FontSize_2 = u10.Typography.BodySmall.FontSize

    if not u32 then
        Logger:warning("ChatMessage doesn't support messageType: {}", u6.messageType)
        return (React.createElement(
            View,
            {}
        ))
    end

    local createElement_2 = React.createElement
    local union = Cryo.Dictionary.union
    local v3 = {
        messageMaxWidth = u44,
        messageTypePaddingOffset = u32.paddingOffset,
        messageId = u6.messageId,
    }
    local isSending = u6.isSending or u6.moderated or u6.failed
    v3.isPending = isSending
    v3.visibility = u6.visibility

    function v3.renderMessage(a1, a2)
        -- Line: 269
        -- upvalues: React (upval), Image (upval), Cryo (upval), u6 (val), repliesTo (ref), MessageModel (upval)
        -- upvalues: u97 (upval), u92 (upval), BodyLarge (val), BUBBLE_PADDING (upval), u44 (val), FontSize_2 (val)
        -- upvalues: View (upval), u32 (val), FFlagAppChatEnableAutotranslation (upval), u22 (ref), u57 (val)
        -- upvalues: FontSize (val)
        local v1
        local createElement = React.createElement
        local v2 = Image
        local v3 = Cryo.Dictionary.union(
            {
                tag = {
                    ["auto-xy gui-object-defaults col align-y-center"] = true,
                    ["align-x-left"] = u6.isIncoming,
                    ["align-x-right"] = not u6.isIncoming,
                },
                layout = {
                    FillDirection = Enum.FillDirection.Vertical,
                    Padding = UDim.new(0, 10),
                },
            },
            if not a1 then {} else a1
        )
        local v4 = {}

        if not repliesTo then
            v1 = nil
        else
            local createElement_2 = React.createElement
            local repliesTo_2 = u6.repliesTo
            v1 = createElement_2(
                (if not repliesTo_2 then u92[repliesTo_2.messageType] else if repliesTo_2.visibility ~= MessageModel.VisibilityTypes.Hidden then u92[repliesTo_2.messageType] else u97).component,
                {
                    hasTail = false,
                    isPending = false,
                    isRepliedTo = true,
                    LayoutOrder = 1,
                    additionalProps = u6.additionalProps,
                    font = BodyLarge.Font,
                    innerPadding = BUBBLE_PADDING,
                    isIncoming = u6.isIncoming,
                    isUnfiltered = u6.isUnfiltered,
                    isLastMessageInMessageGroup = u6.isLastMessageInMessageGroup,
                    maxWidth = u44,
                    messageDefaultNoticeText = u6.messageDefaultNoticeText,
                    messageModeratedNoticeText = u6.messageModeratedNoticeText,
                    parentWidth = u6.parentWidth,
                    text = u6.repliesTo.content,
                    textSize = FontSize_2,
                    wideMode = u6.wideMode,
                }
            )
        end

        v4.repliesTo = v1
        local createElement_3 = React.createElement
        local v5 = {
            tag = "row auto-xy align-y-center gap-xxsmall",
            LayoutOrder = 2,
            ref = if not a2 then nil else a2.ref,
        }
        local v6 = {Icons = if not a2 then nil else a2.Icons}
        local name = u32.name
        local createElement_4 = React.createElement
        local component_2 = u32.component
        local v7 = {
            additionalProps = u6.additionalProps,
            font = BodyLarge.Font,
            hasTail = u6.isNewSender == true,
            innerPadding = BUBBLE_PADDING,
            isIncoming = u6.isIncoming,
        }
        local isSending = u6.isSending or u6.moderated or u6.failed
        v7.isPending = isSending
        v7.isUnfiltered = u6.isUnfiltered
        v7.isLastMessageInMessageGroup = u6.isLastMessageInMessageGroup
        v7.isLastIncomingChatMessage = u6.isLastIncomingChatMessage
        v7.isPressed = if not a2 then nil else a2.isPressed
        v7.bubbleRef = if not a2 then nil else a2.bubbleRef
        local v8 = if not FFlagAppChatEnableAutotranslation then
            u22(u44, u57, FontSize, BodyLarge.Font)
        else
            u22(u44, u57, FontSize, BodyLarge.Font, u6.translatedText)
        v7.maxWidth = v8
        v7.messageDefaultNoticeText = u6.messageDefaultNoticeText
        v7.messageModeratedNoticeText = u6.messageModeratedNoticeText
        v7.parentWidth = u6.parentWidth
        v7.text = u57
        v7.textSize = FontSize
        v7.wideMode = u6.wideMode
        v7.LayoutOrder = if not u6.isIncoming then 2 else 1
        v7.translatedText = if not FFlagAppChatEnableAutotranslation then nil else u6.translatedText
        v6[name] = (createElement_4(component_2, v7))
        v4.mainMessage = createElement_3(View, v5, v6)

        return createElement(v2, v3, v4)
    end

    return (createElement_2(ChatMessageContainer, (union(u6, v3))))
end