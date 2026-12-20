-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatUserMessage
-- Decompile time: 10.70 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default

require(BuildExperience.Chat.chatTypes)

local FFlagBuildChatCompactMessageAttachments = require(BuildExperience.Flags.FFlagBuildChatCompactMessageAttachments)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local escapeRichText = require(BuildExperience.utils.escapeRichText)
local ChatImagePreviewList = require(script.Parent.ChatImagePreviewList)
local ChatMessageAttachmentList = require(script.Parent.ChatMessageAttachmentList)
local ChatResourceAttachmentList = require(script.Parent.ChatResourceAttachmentList)
local useTriggerFeedback = (require(Parent.InteractionFeedback)).useTriggerFeedback
local Menu = Foundation.Menu
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useTokens = Foundation.Hooks.useTokens
local u71 = {affordance = StateLayerAffordance.None}

local function useEscapedRichText(a1) -- Line: 47; upvalues: React (val), escapeRichText (val); types: a1: string
    return React.useMemo(
        function() -- Line: 48; upvalues: escapeRichText (upval), a1 (val)
            return escapeRichText(a1)
        end,
        {a1}
    )
end

local function UserMessageBubble(a1)
    -- Line: 53
    -- upvalues: useTokens (val), React (val), escapeRichText (val), Text (val), u71 (val)
    -- types: a1: table
    local v1 = useTokens()
    local messageText = a1.messageText

    return React.createElement(
        Text,
        {
            RichText = true,
            tag = "auto-xy padding-medium text-body-medium text-wrap text-align-x-left bg-shift-200 content-emphasis",
            LayoutOrder = a1.LayoutOrder,
            cornerRadius = UDim.new(0, v1.Size.Size_500),
            onSecondaryActivated = a1.onSecondaryActivated,
            stateLayer = if a1.onSecondaryActivated == nil then nil else u71,
            Text = React.useMemo(
                function() -- Line: 48; upvalues: escapeRichText (upval), messageText (val)
                    return escapeRichText(messageText)
                end,
                {messageText}
            ),
            testId = a1.testId,
        }
    )
end

local function CopyableUserMessageBubble(a1)
    -- Line: 74
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), useTriggerFeedback (val), IconName (val)
    -- upvalues: Menu (val), PopoverAlign (val), default (val), PopoverSide (val), InputSize (val)
    -- upvalues: UserMessageBubble (val)
    -- types: a1: table
    local v1 = useLocalization({copyText = LocalizationStrings.CHAT_COPY_TEXT})
    local v2, u10 = React.useState(false)
    local u12 = useTriggerFeedback()

    return React.createElement(
        Menu,
        {
            LayoutOrder = a1.LayoutOrder,
            align = PopoverAlign.End,
            isOpen = v2,
            items = {{id = "copy-text", icon = IconName.TwoStackedSquares, text = v1.copyText}},
            onActivated = function(a1_2) -- Line: 93; upvalues: default (upval), a1 (val), u10 (val)
                if a1_2 == "copy-text" then
                    default:setClipboardText({context = "Build-UserMessage", text = a1.messageText})
                end

                u10(false)
            end,
            onPressedOutside = function() -- Line: 102; upvalues: u10 (val)
                u10(false)
            end,
            side = PopoverSide.Bottom,
            size = InputSize.Medium,
        },
        {
            Bubble = React.createElement(
                UserMessageBubble,
                {
                    LayoutOrder = 1,
                    testId = "ChatUserMessage.Bubble",
                    messageText = a1.messageText,
                    onSecondaryActivated = function() -- Line: 111; upvalues: u12 (val), u10 (val)
                        u12("Default", "SecondaryActivated")
                        u10(true)
                    end,
                }
            ),
        }
    )
end

return React.memo(function(a1)
    -- Line: 120
    -- upvalues: React (val), View (val), FFlagBuildChatCompactMessageAttachments (val), ChatMessageAttachmentList (val)
    -- upvalues: ChatResourceAttachmentList (val), ChatImagePreviewList (val), CopyableUserMessageBubble (val)
    -- types: a1: table
    local v1
    local text = a1.message.text
    local resourceAttachments = a1.message.resourceAttachments or {}
    local v2 = false

    if a1.message.images ~= nil then
        v2 = #a1.message.images > 0
    end

    local v3 = #resourceAttachments > 0
    local createElement = React.createElement
    local v4 = {tag = "row gap-small size-full-0 auto-y", LayoutOrder = a1.LayoutOrder}
    local v5 = {
        Spacer = React.createElement(
            View,
            {LayoutOrder = 1, tag = "fill"}
        ),
    }
    local createElement_2 = React.createElement
    local v6 = {LayoutOrder = 2, Size = UDim2.new(0.78, 0, 0, 0)}
    v6.tag = if not FFlagBuildChatCompactMessageAttachments then
        "col align-x-right gap-xsmall auto-y"
    else
        "col align-x-right gap-small auto-y"
    local v7 = {}

    if not FFlagBuildChatCompactMessageAttachments then
        v1 = nil
    else
        local createElement_3, images, v8

        if v2 then
            createElement_3 = React.createElement
            v8 = {LayoutOrder = 1, testId = "ChatUserMessage.Attachments"}
            images = a1.message.images or {}
            v8.images = images
            v8.resourceAttachments = resourceAttachments
            v1 = createElement_3(ChatMessageAttachmentList, v8)
        elseif not v3 then
            v1 = nil
        else
            createElement_3 = React.createElement
            v8 = {LayoutOrder = 1, testId = "ChatUserMessage.Attachments"}
            images = a1.message.images or {}
            v8.images = images
            v8.resourceAttachments = resourceAttachments
            v1 = createElement_3(ChatMessageAttachmentList, v8)
        end
    end

    v7.Attachments = v1
    v7.ResourceAttachments = if FFlagBuildChatCompactMessageAttachments or not v3 then
        nil
    else
        React.createElement(
            ChatResourceAttachmentList,
            {
                alignRight = true,
                LayoutOrder = 1,
                testId = "ChatUserMessage.ResourceAttachments",
                attachments = resourceAttachments,
            }
        )
    v7.Images = if FFlagBuildChatCompactMessageAttachments or not v2 then
        nil
    else
        React.createElement(
            ChatImagePreviewList,
            {
                alignRight = true,
                testId = "ChatUserMessage.Images",
                LayoutOrder = if not v3 then 1 else 2,
                images = a1.message.images,
            }
        )
    v7.Bubble = if text ~= "" then
        React.createElement(
            CopyableUserMessageBubble,
            {
                LayoutOrder = if not FFlagBuildChatCompactMessageAttachments then
                    if not v3 then 2 else if not v2 then 2 else 3
                else
                    2,
                messageText = text,
            }
        )
    else
        nil
    v5.Message = createElement_2(View, v6, v7)

    return createElement(View, v4, v5)
end)