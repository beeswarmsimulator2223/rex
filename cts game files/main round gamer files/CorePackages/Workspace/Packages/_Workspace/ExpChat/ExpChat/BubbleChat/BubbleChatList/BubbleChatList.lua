-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.BubbleChatList.BubbleChatList
-- Decompile time: 12.76 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Roact = require(Parent.Roact)
local List = require(Parent.llama).List
local ExpChatShared = require(Parent.ExpChatShared)
local ChatBubble = require(ExpChat.BubbleChat.ChatBubble)
local BorderlessBubbleChat = require(ExpChat.BubbleChat.BorderlessBubbleChat)
local isBorderlessBubbleChatMessage = require(ExpChat.BubbleChat.Helpers.isBorderlessBubbleChatMessage)
local getBubbleChatDisplayText = require(ExpChat.BubbleChat.Helpers.getBubbleChatDisplayText)
local getBubbleChatStartTimeMillis = require(ExpChat.BubbleChat.Helpers.getBubbleChatStartTimeMillis)
local applyBubbleChatMessagePropertiesText = require(ExpChat.BubbleChat.Helpers.applyBubbleChatMessagePropertiesText)
local GlobalFlags = require(ExpChat.GlobalFlags)
local v1 = Roact.PureComponent:extend("BubbleChatList")
local getFFlagChatTranslationUIEnabledBubbleChat = require(ExpChat.Flags.getFFlagChatTranslationUIEnabledBubbleChat)
local getFFlagExpChatUseUpdatedMessageRendered = require(ExpChat.Flags.getFFlagExpChatUseUpdatedMessageRendered)
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled
local isBorderlessBubbleChatEnabled = require(ExpChat.isBorderlessBubbleChatEnabled)

function v1.getDerivedStateFromProps(a1, a2)
    -- Line: 25
    -- upvalues: isBorderlessBubbleChatEnabled (val), List (val), isBorderlessBubbleChatMessage (val)
    -- upvalues: getFFlagChatTranslationUIEnabledBubbleChat (val), FFlagExpChatPresetChatEnabled (val)
    -- upvalues: getFFlagExpChatUseUpdatedMessageRendered (val), getBubbleChatDisplayText (val)
    -- upvalues: getBubbleChatStartTimeMillis (val)
    local v1, v2, v3
    local v4 = {}
    local v5 = if not isBorderlessBubbleChatEnabled() then nil else a1.messages[#a1.messages]

    if not a2.bubbles then
        v1 = a1
    else
        local isBorderless, v6

        for i, v in ipairs(a2.bubbles) do
            if not List.findWhere(
                a1.messages,
                function(a1, a2) -- Line: 33; upvalues: v (val)
                    local v1

                    if a1.messageId == v.messageId then
                        v1 = true
                    else
                        v1 = false
                    end

                    return v1
                end
            ) then
                isBorderless = isBorderlessBubbleChatEnabled()

                if isBorderless then
                    isBorderless = false

                    if v5 ~= nil then
                        isBorderless = v.isBorderless or isBorderlessBubbleChatMessage(v5)
                    end
                end

                if not isBorderless then
                    v6 = {fadingOut = true, messageId = v.messageId}
                    v6.isBorderless = if not isBorderlessBubbleChatEnabled() then nil else v.isBorderless
                    v6.borderlessText = if not isBorderlessBubbleChatEnabled() then
                        nil
                    else
                        if not v.isBorderless then nil else v.borderlessText
                    v6.borderlessReceivedAtMillis = if not isBorderlessBubbleChatEnabled() then
                        nil
                    else
                        if not v.isBorderless then nil else v.borderlessReceivedAtMillis

                    table.insert(v4, v6)
                end
            end
        end
    end

    for i2, i3 in ipairs(v1.messages) do
        v3 = tonumber((tostring(i3.timestamp):sub(-9)))
        v2 = if not isBorderlessBubbleChatEnabled() then nil else isBorderlessBubbleChatMessage(i3)

        table.insert(
            v4,
            {
                fadingOut = false,
                messageId = i3.messageId,
                text = i3.text,
                translation = if not getFFlagChatTranslationUIEnabledBubbleChat() then nil else i3.translation,
                useTranslation = if not getFFlagChatTranslationUIEnabledBubbleChat() then nil else i3.useTranslation,
                timestamp = v3 or i3.timestamp,
                bubbleChatMessageProperties = i3.bubbleChatMessageProperties,
                presetId = if not FFlagExpChatPresetChatEnabled then nil else i3.presetId,
                textChatMessageInstance = if not getFFlagExpChatUseUpdatedMessageRendered() then nil else i3.textChatMessageInstance,
                isBorderless = v2,
                borderlessText = if not v2 then nil else getBubbleChatDisplayText(i3),
                borderlessReceivedAtMillis = if not v2 then nil else getBubbleChatStartTimeMillis(i3),
            }
        )
    end

    return {bubbles = v4}
end

function v1.init(a1, a2) -- Line: 88; upvalues: List (val)
    a1.state = {}

    if not a2.messages then
        if a2.onLastBubbleFadeOut then
            a2.onLastBubbleFadeOut()
        end
    elseif #a2.messages == 0 and a2.onLastBubbleFadeOut then
        a2.onLastBubbleFadeOut()
    end

    function a1.onBubbleFadeOut(a1_2) -- Line: 97; upvalues: List (upval), a1 (val)
        local v1 = List.filter(
            a1.state.bubbles,
            function(a1) -- Line: 98; upvalues: a1_2 (val)
                return a1.messageId ~= a1_2
            end
        )

        if #v1 == 0 and a1.props.onLastBubbleFadeOut then
            a1.props.onLastBubbleFadeOut()
            return
        end

        a1:setState({bubbles = v1})
    end
end

function v1.render(a1)
    -- Line: 113
    -- upvalues: Roact (val), GlobalFlags (val), isBorderlessBubbleChatEnabled (val)
    -- upvalues: applyBubbleChatMessagePropertiesText (val), BorderlessBubbleChat (val), ChatBubble (val)
    -- upvalues: getFFlagChatTranslationUIEnabledBubbleChat (val), FFlagExpChatPresetChatEnabled (val)
    -- upvalues: getFFlagExpChatUseUpdatedMessageRendered (val)
    local bubbleChatMessageProperties, insertSize, renderFirstInsert, text, translation, v1, v2, v3
    local v4 = {}
    local chatSettings = a1.props.chatSettings
    v4.Layout = Roact.createElement(
        "UIListLayout",
        {
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Bottom,
            Padding = UDim.new(0, chatSettings.BubblesSpacing),
        }
    )
    local TailVisible = a1.props.chatSettings.TailVisible
        and (if not GlobalFlags.AvatarChatEnabled then
            Roact.createElement(
                "UIPadding",
                {PaddingBottom = UDim.new(0, 8)}
            )
        else
            a1.props.showCaret
                and Roact.createElement(
                    "UIPadding",
                    {PaddingBottom = UDim.new(0, 8)}
                ))
    v4.CaretPadding = TailVisible

    for i, v in ipairs(a1.state.bubbles) do
        renderFirstInsert = i == #a1.state.bubbles and a1.props.renderFirstInsert
            or nil
        insertSize = a1.props.insertSize
        text = v.text
        translation = v.translation

        if isBorderlessBubbleChatEnabled() then
            v1, v2 = applyBubbleChatMessagePropertiesText(text, translation, v.bubbleChatMessageProperties)
            text = v1
            translation = v2
        elseif v.bubbleChatMessageProperties then
            bubbleChatMessageProperties = v.bubbleChatMessageProperties

            if bubbleChatMessageProperties:IsA("TextChatMessageProperties") then
                if bubbleChatMessageProperties.Text ~= "" then
                    text = bubbleChatMessageProperties.Text
                end

                if bubbleChatMessageProperties.Translation ~= "" then
                    translation = bubbleChatMessageProperties.Translation
                end
            end
        end

        if not isBorderlessBubbleChatEnabled() or not v.isBorderless then
            v1 = "Bubble" .. v.messageId
            v4[v1] = (Roact.createElement(
                ChatBubble,
                {
                    messageId = v.messageId,
                    text = text or "",
                    translation = if not getFFlagChatTranslationUIEnabledBubbleChat() then nil else translation,
                    useTranslation = if not getFFlagChatTranslationUIEnabledBubbleChat() then nil else v.useTranslation,
                    timestamp = v.timestamp or 0,
                    isMostRecent = v3,
                    theme = a1.props.theme,
                    fadingOut = v.fadingOut,
                    onFadeOut = a1.onBubbleFadeOut,
                    chatSettings = chatSettings,
                    renderInsert = renderFirstInsert,
                    insertSize = insertSize,
                    showCaret = a1.props.showCaret,
                    clientSettings = a1.props.clientSettings,
                    bubbleChatMessageProperties = v.bubbleChatMessageProperties,
                    presetId = if not FFlagExpChatPresetChatEnabled then nil else v.presetId,
                    isTextChatServiceOn = a1.props.isTextChatServiceOn,
                    textChatMessageInstance = if not getFFlagExpChatUseUpdatedMessageRendered() then
                        nil
                    else
                        v.textChatMessageInstance,
                }
            ))
        else
            v1 = "Bubble" .. v.messageId
            v4[v1] = (Roact.createElement(
                BorderlessBubbleChat,
                {
                    messageId = v.messageId,
                    text = v.borderlessText or "",
                    timestamp = v.timestamp or 0,
                    receivedAtMillis = v.borderlessReceivedAtMillis,
                    isDistant = a1.props.isDistant,
                    distanceTransparency = a1.props.borderlessDistanceTransparency,
                    fadingOut = v.fadingOut,
                    onFadeOut = a1.onBubbleFadeOut,
                    chatSettings = chatSettings,
                    textChatMessageInstance = v.textChatMessageInstance,
                }
            ))
        end
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Visible = a1.props.isVisible,
            Size = UDim2.fromScale(1, 1),
        },
        v4
    )
end

return v1