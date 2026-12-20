-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ChatMessageDeprecated
-- Decompile time: 19.21 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local memoize = require(Parent.AppCommonLib).memoize
local GetTextSize = require(Parent.Style).GetTextSize
local PlainText = require(script.Parent.PlainText)
local withStyle = require(Parent.UIBlox).Style.withStyle
local AssetCard = require(script.Parent.AssetCard)
local HiddenMessage = require(script.Parent.HiddenMessage)
local EnumMessageTypes = require(AppChat.Components.ChatConversation.EnumMessageTypes)
local ChatMessageContainer = require(script.Parent.ChatMessageContainer)
local Logger = require(script.Parent.Logger)
local pruneConsecutiveNewLines = require(AppChat.SocialLibraries).Utils.pruneConsecutiveNewLines
local getModeratedMaskText = require(AppChat.Utils.getModeratedMaskText)
local FFlagAppChatEnableAutotranslation = require(AppChat.Flags.FFlagAppChatEnableAutotranslation)
local FFlagAppChatConsoleFocusFixes = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local FFlagAppChatSkipUnsupportedReplyQuote = require(AppChat.Flags.FFlagAppChatSkipUnsupportedReplyQuote)
local MessageModel = require(AppChat.Models.MessageModel)
local ChatMessageContainerConstants = require(script.Parent.ChatMessageContainerConstants)
local BUBBLE_PADDING = ChatMessageContainerConstants.BUBBLE_PADDING
local TEXT_BUBBLE_X_PADDING = ChatMessageContainerConstants.TEXT_BUBBLE_X_PADDING
local TEXT_BUBBLE_X_WIDE_ADDITIONAL_PADDING = ChatMessageContainerConstants.TEXT_BUBBLE_X_WIDE_ADDITIONAL_PADDING
local u91 = {[EnumMessageTypes.PlainText] = {name = "PlainText", paddingOffset = 0, component = PlainText}}
u91[EnumMessageTypes.Link] = {name = "AssetCard", paddingOffset = 0, component = AssetCard}
local u96 = {name = "Hidden", paddingOffset = 0, component = HiddenMessage}

local function getMessageComponent(a1) -- Line: 51; upvalues: MessageModel (val), u96 (val), u91 (val)
    if a1 and a1.visibility == MessageModel.VisibilityTypes.Hidden then
        return u96
    end

    return u91[a1.messageType]
end

local useTokens = require(Parent.Foundation).Hooks.useTokens
local u107 = Roact.PureComponent:extend("ChatMessage")
u107.defaultProps = {
    additionalProps = {
        onDetailsOpened = function() -- Line: 69
        end,
        openGameDetailsPage = function() -- Line: 70
        end,
    },
    conversationId = nil,
    BackgroundColor3 = nil,
    content = "",
    debugElement = nil,
    displayName = nil,
    failed = false,
    filteredForReceivers = false,
    isIncoming = false,
    isNewSender = false,
    isSending = false,
    isUnfiltered = false,
    isLastMessageInMessageGroup = false,
    isLastIncomingChatMessage = false,
    messageType = nil,
    moderated = false,
    parentWidth = 0,
    senderUserId = nil,
    sent = nil,
    showDateTime = false,
    thumbnail = nil,
    Transparency = nil,
    wideMode = false,
    viewProfileOnAvatarPressed = true,
    closeKeyboard = function() -- Line: 95
    end,
    inputBoxRef = nil,
    repliesTo = nil,
    translatedText = nil,
    autotranslationOriginalTextFontSize = 16,
    messageDefaultNoticeText = "PLACEHOLDER Not everyone in this chat can see your message.",
    messageModeratedNoticeText = "PLACEHOLDER Your message was moderated and not sent.",
    messageHiddenNoticeText = "PLACEHOLDER This message is not available",
    unknownUserText = "PLACEHOLDER unknown user",
}

function u107.init(a1)
    -- Line: 107
    -- upvalues: getModeratedMaskText (val), TEXT_BUBBLE_X_PADDING (val), BUBBLE_PADDING (val)
    -- upvalues: TEXT_BUBBLE_X_WIDE_ADDITIONAL_PADDING (val), FFlagAppChatEnableAutotranslation (val), memoize (val)
    -- upvalues: GetTextSize (val)
    function a1.getModeratedText(a1_2) -- Line: 108; upvalues: getModeratedMaskText (upval), a1 (val)
        return getModeratedMaskText(a1.props.messageId or a1_2)
    end

    function a1.messageMaxWidth(a1, a2)
        -- Line: 112
        -- upvalues: TEXT_BUBBLE_X_PADDING (upval), BUBBLE_PADDING (upval)
        -- upvalues: TEXT_BUBBLE_X_WIDE_ADDITIONAL_PADDING (upval)
        -- types: a1: boolean, a2: number
        local v1 = (TEXT_BUBBLE_X_PADDING + BUBBLE_PADDING) * 2

        if a1 then
            v1 = v1 + TEXT_BUBBLE_X_WIDE_ADDITIONAL_PADDING
        end

        return a2 - v1
    end

    if FFlagAppChatEnableAutotranslation then
        a1.getBubbleMaxWidth = memoize(function(a1_2, a2, a3, a4, a5)
            -- Line: 123
            -- upvalues: GetTextSize (upval), a1 (val), BUBBLE_PADDING (upval)
            if a5 then
                return (math.max((GetTextSize(a2, a1.props.autotranslationOriginalTextFontSize, a4, Vector2.new(a1_2, 10000))).X, (GetTextSize(a5, a3, a4, Vector2.new(a1_2, 10000))).X))
                    + BUBBLE_PADDING * 2
            end

            return GetTextSize(a2, a3, a4, Vector2.new(a1_2, 10000)).X
                + BUBBLE_PADDING * 2
        end)
        return
    end

    a1.getBubbleMaxWidth = memoize(function(a1, a2, a3, a4)
        -- Line: 139
        -- upvalues: GetTextSize (upval), BUBBLE_PADDING (upval)
        return GetTextSize(a2, a3, a4, Vector2.new(a1, 10000)).X + BUBBLE_PADDING * 2
    end)
end

function u107.render(a1)
    -- Line: 146
    -- upvalues: MessageModel (val), u96 (val), u91 (val), Logger (val), pruneConsecutiveNewLines (val)
    -- upvalues: FFlagAppChatSkipUnsupportedReplyQuote (val), withStyle (val), Roact (val), ChatMessageContainer (val)
    -- upvalues: Cryo (val), React (val), FFlagAppChatConsoleFocusFixes (val), BUBBLE_PADDING (val)
    -- upvalues: FFlagAppChatEnableAutotranslation (val)
    local u40
    local props = a1.props
    local u10 = if not props then
        u91[props.messageType]
    else
        if props.visibility ~= MessageModel.VisibilityTypes.Hidden then
            u91[props.messageType]
        else
            u96
    local u18 = a1.messageMaxWidth(a1.props.wideMode, a1.props.parentWidth)

    if not u10 then
        Logger:warning("ChatMessage doesn't support messageType: {}", a1.props.messageType)
        return nil
    end

    local v1 = pruneConsecutiveNewLines(a1.props.content)

    if not a1.props.moderated then
        u40 = v1
    else
        u40 = a1.getModeratedText(v1)

        if not u40 then
            u40 = v1
        end
    end

    local repliesTo = a1.props.repliesTo

    if repliesTo then
        repliesTo = a1.props.repliesTo.messageType

        if repliesTo then
            repliesTo = a1.props.repliesTo.content
        end
    end

    if FFlagAppChatSkipUnsupportedReplyQuote and repliesTo then
        local repliesTo_2 = a1.props.repliesTo

        if not (if not repliesTo_2 then
            u91[repliesTo_2.messageType]
        else
            if repliesTo_2.visibility ~= MessageModel.VisibilityTypes.Hidden then
                u91[repliesTo_2.messageType]
            else
                u96) then
            repliesTo = false
        end
    end

    return (withStyle(function(a1_2)
        -- Line: 172
        -- upvalues: Roact (upval), ChatMessageContainer (upval), Cryo (upval), a1 (val), u18 (val), u10 (val)
        -- upvalues: React (upval), FFlagAppChatConsoleFocusFixes (upval), repliesTo (ref), MessageModel (upval)
        -- upvalues: u96 (upval), u91 (upval), BUBBLE_PADDING (upval), FFlagAppChatEnableAutotranslation (upval)
        -- upvalues: u40 (val)
        local u6 = a1_2.Font.BaseSize * a1_2.Font.Body.RelativeSize
        local u12 = a1_2.Font.BaseSize * a1_2.Font.BodySmall.RelativeSize
        local createElement = Roact.createElement
        local v1 = ChatMessageContainer
        local join = Cryo.Dictionary.join
        local props = a1.props
        local v2 = {
            messageMaxWidth = u18,
            messageTypePaddingOffset = u10.paddingOffset,
            messageId = a1.props.messageId,
        }
        local isSending = a1.props.isSending
            or a1.props.moderated or a1.props.failed
        v2.isPending = isSending
        v2.visibility = a1.props.visibility

        function v2.renderMessage(a1_3, a2)
            -- Line: 192
            -- upvalues: React (upval), Cryo (upval), FFlagAppChatConsoleFocusFixes (upval), a1 (upval)
            -- upvalues: repliesTo (upval), Roact (upval), MessageModel (upval), u96 (upval), u91 (upval), a1_2 (val)
            -- upvalues: BUBBLE_PADDING (upval), u18 (upval), u12 (val), u10 (upval)
            -- upvalues: FFlagAppChatEnableAutotranslation (upval), u40 (upval), u6 (val)
            local v1
            local createElement = React.createElement
            local v2 = Cryo.Dictionary.join(
                {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Selectable = if not FFlagAppChatConsoleFocusFixes then nil else false,
                },
                if not a1_3 then {} else a1_3
            )
            local v3 = {}
            local createElement_2 = React.createElement
            local v4 = {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = if not a1.props.isIncoming then
                    Enum.HorizontalAlignment.Right
                else
                    Enum.HorizontalAlignment.Left,
                Padding = UDim.new(0, 10),
            }
            v3.UIListLayout = createElement_2("UIListLayout", v4)

            if not repliesTo then
                v1 = nil
            else
                local createElement_3 = Roact.createElement
                local repliesTo_2 = a1.props.repliesTo
                local component = (if not repliesTo_2 then u91[repliesTo_2.messageType] else if repliesTo_2.visibility ~= MessageModel.VisibilityTypes.Hidden then u91[repliesTo_2.messageType] else u96).component
                v4 = {
                    additionalProps = a1.props.additionalProps,
                    font = a1_2.Tokens.Typography.BodyLarge.Font,
                    hasTail = false,
                    innerPadding = BUBBLE_PADDING,
                    isIncoming = a1.props.isIncoming,
                    isPending = false,
                    isUnfiltered = a1.props.isUnfiltered,
                    isRepliedTo = true,
                    isLastMessageInMessageGroup = a1.props.isLastMessageInMessageGroup,
                    maxWidth = u18,
                    messageDefaultNoticeText = a1.props.messageDefaultNoticeText,
                    messageModeratedNoticeText = a1.props.messageModeratedNoticeText,
                    parentWidth = a1.props.parentWidth,
                    text = a1.props.repliesTo.content,
                    textSize = u12,
                    wideMode = a1.props.wideMode,
                }
                v4[Roact.Change.AbsoluteSize] = a1.messageSizeChanged
                v4.LayoutOrder = 1
                v1 = createElement_3(component, v4)
            end

            v3.repliesTo = v1
            local createElement_4 = React.createElement
            v4 = {AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 1}
            v4[React.Change.AbsoluteSize] = a1.messageSizeChanged
            v4.LayoutOrder = 2
            v4.ref = if not a2 then nil else a2.ref
            local v5 = {
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, a1_2.Tokens.Size.Size_100),
                    }
                ),
                Icons = if not a2 then nil else a2.Icons,
            }
            local name = u10.name
            local createElement_6 = Roact.createElement
            local component_2 = u10.component
            local v6 = {
                additionalProps = a1.props.additionalProps,
                font = a1_2.Tokens.Typography.BodyLarge.Font,
                hasTail = a1.props.isNewSender,
                innerPadding = BUBBLE_PADDING,
                isIncoming = a1.props.isIncoming,
            }
            local isSending = a1.props.isSending
                or a1.props.moderated or a1.props.failed
            v6.isPending = isSending
            v6.isUnfiltered = a1.props.isUnfiltered
            v6.isLastMessageInMessageGroup = a1.props.isLastMessageInMessageGroup
            v6.isLastIncomingChatMessage = a1.props.isLastIncomingChatMessage
            v6.isPressed = if not a2 then nil else a2.isPressed
            v6.bubbleRef = if not a2 then nil else a2.bubbleRef
            local v7 = if not FFlagAppChatEnableAutotranslation then
                a1.getBubbleMaxWidth(u18, u40, u6, a1_2.Tokens.Typography.BodyLarge.Font)
            else
                a1.getBubbleMaxWidth(u18, u40, u6, a1_2.Tokens.Typography.BodyLarge.Font, a1.props.translatedText)
            v6.maxWidth = v7
            v6.messageDefaultNoticeText = a1.props.messageDefaultNoticeText
            v6.messageModeratedNoticeText = a1.props.messageModeratedNoticeText
            v6.parentWidth = a1.props.parentWidth
            v6.text = u40
            v6.textSize = u6
            v6.wideMode = a1.props.wideMode
            v6[Roact.Change.AbsoluteSize] = a1.messageSizeChanged
            v6.LayoutOrder = if not a1.props.isIncoming then 2 else 1
            v6.translatedText = if not FFlagAppChatEnableAutotranslation then
                nil
            else
                a1.props.translatedText
            v5[name] = (createElement_6(component_2, v6))
            v3.mainMessage = createElement_4("Frame", v4, v5)

            return createElement("ImageButton", v2, v3)
        end

        return createElement(v1, join(props, v2))
    end))
end

if FFlagAppChatEnableAutotranslation then
    return function(a1) -- Line: 297; upvalues: useTokens (val), React (val), u107 (val), Cryo (val)
        return React.createElement(
            u107,
            Cryo.Dictionary.union(
                a1,
                {
                    autotranslationOriginalTextFontSize = (useTokens()).Typography.BodySmall.FontSize,
                }
            )
        )
    end
end

return u107