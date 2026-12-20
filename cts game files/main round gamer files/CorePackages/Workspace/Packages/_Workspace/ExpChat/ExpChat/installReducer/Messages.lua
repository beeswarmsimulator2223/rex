-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.Messages
-- Decompile time: 64.06 ms

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local shouldRenderTextChannelInDefaultWindow = ExpChatShared.shouldRenderTextChannelInDefaultWindow
local getTextChannelDisplayMode = ExpChatShared.getTextChannelDisplayMode
local Rodux = require(Parent.Rodux)
local llama = require(Parent.llama)
local List = llama.List
local Dictionary = llama.Dictionary
local Set = llama.Set
local None = llama.None
local isWhiteSpaceOnly = require(ExpChat.isWhiteSpaceOnly)
local sanitizeForRichText = require(ExpChat.sanitizeForRichText)
local generateRichSystemMessageTextFormat = require(ExpChat.generateRichSystemMessageTextFormat)
local Config = require(ExpChat.Config)

require(ExpChat.TextChatMessageChatActionType)

local Actions = ExpChat.Actions
local IncomingMessageReceived = require(Actions.IncomingMessageReceived)
local UniverseChatSystemMessageAdded = require(Actions.UniverseChatSystemMessageAdded)
local IncomingBubbleChatMessageReceived = require(Actions.IncomingBubbleChatMessageReceived)
local OutgoingMessageSent = require(Actions.OutgoingMessageSent)
local UserMuted = ExpChatShared.Actions.UserMuted
local UserUnmuted = ExpChatShared.Actions.UserUnmuted
local PlayerRemoved = ExpChatShared.Actions.PlayerRemoved
local ChatPrivacySettingsReceived = require(Actions.ChatPrivacySettingsReceived)
local ChatPrivacySettingsFetchFailed = require(Actions.ChatPrivacySettingsFetchFailed)
local ConfigurationObjectsLoaded = require(Actions.ConfigurationObjectsLoaded)
local BubbleChatSettingsChanged = require(Actions.BubbleChatSettingsChanged)
local ChatWindowMessagesCleared = ExpChatShared.Actions.ChatWindowMessagesCleared
local ChatTranslationGlobalToggled = require(Actions.ChatTranslationGlobalToggled)
local ChatTranslationMessageToggled = require(ExpChat.Actions.ChatTranslationMessageToggled)
local LegacyBubbleCreated = require(ExpChat.Actions.LegacyBubbleCreated)
local LegacyBubbleTextUpdated = require(ExpChat.Actions.LegacyBubbleTextUpdated)
local HiddenMessageReceived = require(ExpChat.Actions.HiddenMessageReceived)
local HiddenMessagesCleared = require(ExpChat.Actions.HiddenMessagesCleared)
local getFFlagExpChatTelemetryEventTrigger = require(ExpChat.Flags.getFFlagExpChatTelemetryEventTrigger)
local FFlagExpChatEnableFOMOUpsell = require(ExpChat.Flags.FFlagExpChatEnableFOMOUpsell)
local FFlagExpChatClearHiddenMessagesPostAgeCheck = require(ExpChat.Flags.FFlagExpChatClearHiddenMessagesPostAgeCheck)
local FIntExpChatRandomCharChangeLowerBound = require(ExpChat.Flags.FIntExpChatRandomCharChangeLowerBound)
local FIntExpChatRandomCharChangeUpperBound = require(ExpChat.Flags.FIntExpChatRandomCharChangeUpperBound)
local FFlagEnableInExpChatRewrite = require(ExpChat.Flags.FFlagEnableInExpChatRewrite)
local FFlagEnableInExpChatSummaryOnLua = require(ExpChat.Flags.FFlagEnableInExpChatSummaryOnLua)
local FFlagExpChatFixLocalUserVerifiedBadge = require(ExpChat.Flags.FFlagExpChatFixLocalUserVerifiedBadge)
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled
local SharedFlags = require(Parent.SharedFlags)
local getFFlagExpChatProtectedChatInternalAPIs = SharedFlags.getFFlagExpChatProtectedChatInternalAPIs
local FFlagExpChatUseChatConfigStore = SharedFlags.FFlagExpChatUseChatConfigStore
local FFlagExpChatDictation = SharedFlags.FFlagExpChatDictation
local FFlagChatTranslationReadsUserGameSettings = SharedFlags.FFlagChatTranslationReadsUserGameSettings
local GetChatConfigurationStore = require(ExpChat.Stores.GetChatConfigurationStore)
local computeNameColor = require(Parent.ChatUIPrimitives).Utils.computeNameColor
local getFFlagExpChatExcludeFOMORenders = require(ExpChat.Flags.getFFlagExpChatExcludeFOMORenders)
local GetFFlagTextChatEnableUniverseChatTabs = ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
local FFlagExpChatDisableUniverseBubbleChat = ExpChatShared.Flags.FFlagExpChatDisableUniverseBubbleChat
local isGlobalBubbleChatEnabled = require(ExpChat.isGlobalBubbleChatEnabled)
local FFlagExpChatGlobalTabDefault = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)
local GetFFlagExpChatSyntheticSystemMessageRichText = ExpChatShared.Flags.GetFFlagExpChatSyntheticSystemMessageRichText
local getTextAndTranslation = require(ExpChat.getTextAndTranslation)
local ChannelTabsConfigurationEnabled = require(Actions.ChannelTabsConfigurationEnabled)
local TextChatService = game:GetService("TextChatService")

function getChatTranslationEnabled()
    -- Line: 71
    -- upvalues: FFlagChatTranslationReadsUserGameSettings (val), TextChatService (val)
    local success, err = pcall(function()
        -- Line: 72
        -- upvalues: FFlagChatTranslationReadsUserGameSettings (upval), TextChatService (upval)
        if FFlagChatTranslationReadsUserGameSettings then
            return UserSettings().GameSettings.ChatTranslationEnabled
        end

        return TextChatService.ChatTranslationEnabled
    end)
    return success and err
end

local function resolveChannelNameForMapOrder(a1, a2, a3)
    -- Line: 136
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), None (val)
    -- types: a1: table, a2: table, a3: string?
    if not GetFFlagTextChatEnableUniverseChatTabs() then
        if a2.textChannel then
            if a2.textChannel.Name == "RBXSystem" then
                return "RBXGeneral"
            end

            return a2.textChannel.Name
        end

        return None
    end

    if a3 then
        return a3
    end

    if not a2.textChannel then
        return None
    end

    if a2.textChannel.Name ~= "RBXSystem" and a1.channelTabsConfigurationEnabled then
        return a2.textChannel.Name
    end

    return "RBXGeneral"
end

local function mapByMessageIdInOrderHelper(a1, a2, a3)
    -- Line: 162
    -- upvalues: isWhiteSpaceOnly (val), resolveChannelNameForMapOrder (val), HttpService (val), Dictionary (val)
    -- upvalues: FFlagEnableInExpChatRewrite (val), FFlagExpChatDictation (val)
    -- upvalues: getFFlagExpChatTelemetryEventTrigger (val), FFlagEnableInExpChatSummaryOnLua (val)
    -- upvalues: FFlagExpChatPresetChatEnabled (val), List (val), FFlagExpChatEnableFOMOUpsell (val)
    -- upvalues: getFFlagExpChatExcludeFOMORenders (val)
    -- types: a1: table, a2: table, a3: string?
    local v1, v2, v3, v4

    if isWhiteSpaceOnly(a2.text)
        and a2.status ~= Enum.TextChatMessageStatus.Floodchecked
        and a2.status ~= Enum.TextChatMessageStatus.MessageTooLong then
        return a1
    end

    local partOrModel = a2.partOrModel
    local userId = a2.userId
    local messageId = a2.messageId
    local v5 = resolveChannelNameForMapOrder(a1, a2, a3)
    local windowMessagesInOrder = a1.windowMessagesInOrder
    local v6 = a1.windowMessagesInOrderByTabId[v5] or {}
    local byMessageId = a1.byMessageId
    local bubbleMessagesInOrderBySenderId = a1.bubbleMessagesInOrderBySenderId
    local mockUserIdToPartOrModel = a1.mockUserIdToPartOrModel
    local partOrModelToMockUserId = a1.partOrModelToMockUserId
    local messagesBySenderId = a1.messagesBySenderId

    if not userId and partOrModel then
        userId = partOrModelToMockUserId[partOrModel]

        if not userId then
            userId = HttpService:GenerateGUID(false)
            mockUserIdToPartOrModel = Dictionary.join(
                mockUserIdToPartOrModel,
                {[userId] = partOrModel}
            )
            partOrModelToMockUserId = Dictionary.join(
                partOrModelToMockUserId,
                {[partOrModel] = userId}
            )
        end
    end

    local wasRewritten = nil
    local originalText = nil

    if FFlagEnableInExpChatRewrite then
        wasRewritten = a2.wasRewritten
        originalText = a2.originalText
    end

    if byMessageId[messageId] then
        local v7
        local v8 = {
            userId = userId,
            prefixText = a2.prefixText,
            text = a2.text,
            translation = a2.translation,
            useTranslation = a2.useTranslation,
            textChannel = a2.textChannel,
            messageId = messageId,
            status = a2.status,
            timestamp = a2.timestamp,
            isVisibleInBubbleChat = a2.isVisibleInBubbleChat,
            isVisibleInChatWindow = a2.isVisibleInChatWindow,
            shouldOverrideBubbleChatSettings = a2.shouldOverrideBubbleChatSettings,
            bubbleChatMessageProperties = a2.bubbleChatMessageProperties,
            chatWindowMessageProperties = a2.chatWindowMessageProperties,
            metadata = if not FFlagExpChatDictation then nil else a2.metadata,
            textChatMessageInstance = if not getFFlagExpChatTelemetryEventTrigger() then nil else a2.textChatMessageInstance,
            wasRewritten = wasRewritten,
            originalText = originalText,
            chatActionType = if not FFlagEnableInExpChatSummaryOnLua then nil else a2.chatActionType,
            isUniverseChat = a2.isUniverseChat,
            presetId = if not FFlagExpChatPresetChatEnabled then nil else a2.presetId,
            presetChatVersion = if not FFlagExpChatPresetChatEnabled then nil else a2.presetChatVersion,
        }
        local v9 = Dictionary.join(
            byMessageId,
            {[messageId] = v8}
        )

        if userId and messagesBySenderId[userId] then
            v7 = List.findWhere(
                messagesBySenderId[userId],
                function(a1, a2) -- Line: 241; upvalues: messageId (val)
                    return a1.messageId == messageId
                end
            )

            if v7 and v7 > 0 then
                local join_4 = Dictionary.join
                v3 = {}
                v3[userId] = (List.set(messagesBySenderId[userId], v7, v8))
                messagesBySenderId = join_4(messagesBySenderId, v3)
            end
        end

        if a2.status == Enum.TextChatMessageStatus.Floodchecked
            or a2.status == Enum.TextChatMessageStatus.MessageTooLong then
            windowMessagesInOrder = List.removeIndex(windowMessagesInOrder, List.count(windowMessagesInOrder))
            v6 = List.removeIndex(v6, List.count(v6))
            v9 = Dictionary.removeKey(v9, a2.messageId)

            if userId then
                v7 = List.findWhere(
                    messagesBySenderId[userId],
                    function(a1, a2) -- Line: 261; upvalues: messageId (val)
                        return a1.messageId == messageId
                    end
                )

                if v7 and v7 > 0 then
                    local join_5 = Dictionary.join
                    v3 = {}
                    v3[userId] = (List.removeIndex(messagesBySenderId[userId], v7))
                    messagesBySenderId = join_5(messagesBySenderId, v3)
                end
            end
        end

        return Dictionary.join(
            a1,
            {
                windowMessagesInOrder = windowMessagesInOrder,
                windowMessagesInOrderByTabId = Dictionary.join(
                    a1.windowMessagesInOrderByTabId,
                    {[v5] = v6}
                ),
                byMessageId = v9,
                messagesBySenderId = messagesBySenderId,
            }
        )
    end

    if #windowMessagesInOrder == a1.messageLimit and a2.isVisibleInChatWindow then
        local u279 = windowMessagesInOrder[1]
        local userId_2 = if not byMessageId[u279] then nil else byMessageId[u279].userId
        windowMessagesInOrder = List.removeIndex(windowMessagesInOrder, 1)

        if userId_2 then
            local join_9, v10

            if messagesBySenderId == nil then
                if bubbleMessagesInOrderBySenderId ~= nil and bubbleMessagesInOrderBySenderId[userId_2] then
                    join_9 = Dictionary.join
                    v3 = {}
                    v3[userId_2] = (List.removeValue(bubbleMessagesInOrderBySenderId[userId_2], u279))
                    v10 = join_9(bubbleMessagesInOrderBySenderId, v3)

                    if Dictionary.count(v10[userId_2]) == 0 then
                        v1 = Dictionary.removeKey(v10, userId_2)

                        if mockUserIdToPartOrModel[userId_2] then
                            v1 = mockUserIdToPartOrModel[userId_2]

                            if partOrModelToMockUserId[v1] then
                                partOrModelToMockUserId = Dictionary.removeKey(partOrModelToMockUserId, v1)
                            end

                            mockUserIdToPartOrModel = Dictionary.removeKey(mockUserIdToPartOrModel, userId_2)
                        end
                    end
                end
            elseif messagesBySenderId[userId_2] then
                v1 = List.findWhere(
                    messagesBySenderId[userId_2],
                    function(a1, a2) -- Line: 289; upvalues: u279 (ref)
                        return a1.messageId == u279
                    end
                )

                if v1 and v1 > 0 then
                    local join_8 = Dictionary.join
                    v4 = {}
                    v4[userId_2] = (List.removeIndex(messagesBySenderId[userId_2], v1))
                    messagesBySenderId = join_8(messagesBySenderId, v4)
                end

                if Dictionary.count(messagesBySenderId[userId_2]) == 0 then
                    messagesBySenderId = Dictionary.removeKey(messagesBySenderId, userId_2)

                    if mockUserIdToPartOrModel[userId_2] then
                        v2 = mockUserIdToPartOrModel[userId_2]

                        if partOrModelToMockUserId[v2] then
                            partOrModelToMockUserId = Dictionary.removeKey(partOrModelToMockUserId, v2)
                        end

                        mockUserIdToPartOrModel = Dictionary.removeKey(mockUserIdToPartOrModel, userId_2)
                    end
                end
            elseif bubbleMessagesInOrderBySenderId ~= nil and bubbleMessagesInOrderBySenderId[userId_2] then
                join_9 = Dictionary.join
                v3 = {}
                v3[userId_2] = (List.removeValue(bubbleMessagesInOrderBySenderId[userId_2], u279))
                v10 = join_9(bubbleMessagesInOrderBySenderId, v3)

                if Dictionary.count(v10[userId_2]) == 0 then
                    v1 = Dictionary.removeKey(v10, userId_2)

                    if mockUserIdToPartOrModel[userId_2] then
                        v1 = mockUserIdToPartOrModel[userId_2]

                        if partOrModelToMockUserId[v1] then
                            partOrModelToMockUserId = Dictionary.removeKey(partOrModelToMockUserId, v1)
                        end

                        mockUserIdToPartOrModel = Dictionary.removeKey(mockUserIdToPartOrModel, userId_2)
                    end
                end
            end
        end

        if #v6 == a1.messageLimit then
            u279 = v6[1]
            v6 = List.removeIndex(v6, 1)
            byMessageId = Dictionary.removeKey(byMessageId, u279)
        end
    end

    if a2.isVisibleInChatWindow then
        windowMessagesInOrder = List.append(windowMessagesInOrder, messageId)
        v6 = List.append(v6, messageId)
    end

    local join_10 = Dictionary.join
    v1 = {}
    v1.windowMessagesInOrder = windowMessagesInOrder
    v1.windowMessagesInOrderByTabId = Dictionary.join(
        a1.windowMessagesInOrderByTabId,
        {[v5] = v6}
    )
    local join_12 = Dictionary.join
    v4 = {}
    local v11 = {
        userId = userId,
        prefixText = a2.prefixText,
        text = a2.text,
        translation = a2.translation,
        useTranslation = a2.useTranslation,
        messageId = messageId,
        status = a2.status,
        timestamp = a2.timestamp,
        isVisibleInBubbleChat = a2.isVisibleInBubbleChat,
        isVisibleInChatWindow = a2.isVisibleInChatWindow,
        partOrModel = partOrModel,
        shouldOverrideBubbleChatSettings = a2.shouldOverrideBubbleChatSettings,
        bubbleChatMessageProperties = a2.bubbleChatMessageProperties,
        chatWindowMessageProperties = a2.chatWindowMessageProperties,
        textChannel = a2.textChannel,
    }
    v11.metadata = if not FFlagExpChatDictation then nil else a2.metadata
    v11.textChatMessageInstance = if not getFFlagExpChatTelemetryEventTrigger() then
        nil
    else
        a2.textChatMessageInstance
    v11.isHiddenMessage = if FFlagExpChatEnableFOMOUpsell then
        a2.isHiddenMessage
    else
        if not getFFlagExpChatExcludeFOMORenders() then nil else a2.isHiddenMessage
    v11.wasRewritten = wasRewritten
    v11.originalText = originalText
    v11.chatActionType = if not FFlagEnableInExpChatSummaryOnLua then nil else a2.chatActionType
    v11.isUniverseChat = a2.isUniverseChat
    v11.presetId = if not FFlagExpChatPresetChatEnabled then nil else a2.presetId
    v11.presetChatVersion = if not FFlagExpChatPresetChatEnabled then nil else a2.presetChatVersion
    v4[messageId] = v11
    v1.byMessageId = join_12(byMessageId, v4)
    v1.mockUserIdToPartOrModel = mockUserIdToPartOrModel
    v1.partOrModelToMockUserId = partOrModelToMockUserId

    if not userId then
        v2 = nil
    else
        local join_13 = Dictionary.join
        v4 = {}
        v4[userId] = (List.append(
            messagesBySenderId[userId] or {},
            {
                userId = userId,
                prefixText = a2.prefixText,
                text = a2.text,
                translation = a2.translation,
                useTranslation = a2.useTranslation,
                messageId = messageId,
                status = a2.status,
                timestamp = a2.timestamp,
                isVisibleInBubbleChat = a2.isVisibleInBubbleChat,
                isVisibleInChatWindow = a2.isVisibleInChatWindow,
                partOrModel = partOrModel,
                shouldOverrideBubbleChatSettings = a2.shouldOverrideBubbleChatSettings,
                bubbleChatMessageProperties = a2.bubbleChatMessageProperties,
                chatWindowMessageProperties = a2.chatWindowMessageProperties,
                textChannel = a2.textChannel,
                textChatMessageInstance = if not getFFlagExpChatTelemetryEventTrigger() then nil else a2.textChatMessageInstance,
                wasRewritten = wasRewritten,
                originalText = originalText,
                chatActionType = if not FFlagEnableInExpChatSummaryOnLua then nil else a2.chatActionType,
                isUniverseChat = a2.isUniverseChat,
                presetId = if not FFlagExpChatPresetChatEnabled then nil else a2.presetId,
                presetChatVersion = if not FFlagExpChatPresetChatEnabled then nil else a2.presetChatVersion,
            }
        ))
        v2 = join_13(messagesBySenderId, v4)
    end

    v1.messagesBySenderId = v2

    return join_10(a1, v1)
end

local function mapByMessageIdInOrder(a1, a2)
    -- Line: 524
    -- upvalues: FFlagEnableInExpChatRewrite (val), getTextAndTranslation (val)
    -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (val), FFlagExpChatFixLocalUserVerifiedBadge (val)
    -- upvalues: OutgoingMessageSent (val), Players (val), FFlagExpChatPresetChatEnabled (val), Set (val)
    -- upvalues: FFlagExpChatUseChatConfigStore (val), GetChatConfigurationStore (val)
    -- upvalues: FFlagEnableInExpChatSummaryOnLua (val), FFlagExpChatDisableUniverseBubbleChat (val)
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), FFlagExpChatGlobalTabDefault (val)
    -- upvalues: isGlobalBubbleChatEnabled (val), shouldRenderTextChannelInDefaultWindow (val)
    -- upvalues: getTextChannelDisplayMode (val), computeNameColor (val), getFFlagExpChatTelemetryEventTrigger (val)
    -- upvalues: mapByMessageIdInOrderHelper (val)
    -- types: a1: table
    local TextInternal, TranslationInternal, v1, v2
    local textChatMessage = a2.textChatMessage

    if not FFlagEnableInExpChatRewrite then
        TextInternal = if not getFFlagExpChatProtectedChatInternalAPIs() then
            textChatMessage.Text
        else
            textChatMessage.TextInternal
        TranslationInternal = if not getFFlagExpChatProtectedChatInternalAPIs() then
            textChatMessage.Translation
        else
            textChatMessage.TranslationInternal
    else
        v1, v2 = getTextAndTranslation(textChatMessage)
        TextInternal = v1
        TranslationInternal = v2
    end

    v2 = if (if textChatMessage.TextSource then
        tostring(textChatMessage.TextSource.UserId)
    else
        if not FFlagExpChatFixLocalUserVerifiedBadge
            or a2.type ~= OutgoingMessageSent.name or not Players.LocalPlayer then
            nil
        else
            tostring(Players.LocalPlayer.UserId))
        ~= nil then
        if a1.canLocalUserChat then
            if textChatMessage.Status == Enum.TextChatMessageStatus.Success then
                true
            else
                not (textChatMessage.Status ~= Enum.TextChatMessageStatus.Sending)
        else
            if not FFlagExpChatPresetChatEnabled then
                false
            else
                if (textChatMessage.PresetId or "") ~= "" then
                    if textChatMessage.Status == Enum.TextChatMessageStatus.Success then
                        true
                    else
                        not (textChatMessage.Status ~= Enum.TextChatMessageStatus.Sending)
                else
                    false
    else
        true
    local v3 = if not v1 then false else Set.has(a1._mutedUserIds, v1)
    v2 = v2 and not v3
    local v4 = false
    local isBubbleChatEnabled = if not FFlagExpChatUseChatConfigStore then
        a1.isBubbleChatEnabled
    else
        GetChatConfigurationStore(false).getIsBubbleChatEnabled(false)

    if isBubbleChatEnabled and v2 then
        if not FFlagEnableInExpChatSummaryOnLua or v1 ~= nil then
            if textChatMessage.Status == Enum.TextChatMessageStatus.Success
                or textChatMessage.Status == Enum.TextChatMessageStatus.Sending then
                v4 = true
            end
        end
    end

    if FFlagExpChatDisableUniverseBubbleChat
        and GetFFlagTextChatEnableUniverseChatTabs()
        and a2.isUniverseChat == true then
        if not FFlagExpChatGlobalTabDefault or not isGlobalBubbleChatEnabled() then
            v4 = false
        end
    end

    if not a2.isUniverseChat
        and a2.channelNameOverride == nil
        and not shouldRenderTextChannelInDefaultWindow(textChatMessage.TextChannel, getTextChannelDisplayMode()) then
        v2 = false
    end

    local PrefixTextInternal = if not getFFlagExpChatProtectedChatInternalAPIs() then
        textChatMessage.PrefixText
    else
        textChatMessage.PrefixTextInternal

    if GetFFlagTextChatEnableUniverseChatTabs() and a2.channelNameOverride and #PrefixTextInternal > 0 then
        PrefixTextInternal = ("<font color=\"#%*\">%*</font>"):format((if not textChatMessage.TextSource then computeNameColor(Players.LocalPlayer.Name) else computeNameColor(textChatMessage.TextSource.Username)):ToHex(), PrefixTextInternal)
    end

    return mapByMessageIdInOrderHelper(
        a1,
        {
            userId = v1,
            prefixText = PrefixTextInternal,
            text = TextInternal,
            translation = TranslationInternal,
            useTranslation = getChatTranslationEnabled(),
            textChannel = textChatMessage.TextChannel,
            messageId = textChatMessage.MessageId,
            status = textChatMessage.Status,
            timestamp = textChatMessage.Timestamp,
            isVisibleInBubbleChat = v4,
            isVisibleInChatWindow = v2,
            bubbleChatMessageProperties = textChatMessage.BubbleChatMessageProperties,
            chatWindowMessageProperties = textChatMessage.ChatWindowMessageProperties,
            textChatMessageInstance = if not getFFlagExpChatTelemetryEventTrigger() then nil else textChatMessage,
            wasRewritten = if not FFlagEnableInExpChatRewrite then nil else textChatMessage.WasRewritten,
            originalText = if not FFlagEnableInExpChatRewrite then nil else textChatMessage.OriginalText,
            chatActionType = if not FFlagEnableInExpChatSummaryOnLua then nil else textChatMessage.ChatActionType,
            isUniverseChat = a2.isUniverseChat,
            presetId = if not FFlagExpChatPresetChatEnabled then nil else textChatMessage.PresetId,
            presetChatVersion = if not FFlagExpChatPresetChatEnabled then nil else textChatMessage.PresetChatVersion,
        },
        if not GetFFlagTextChatEnableUniverseChatTabs() then nil else a2.channelNameOverride
    )
end

local createReducer = Rodux.createReducer
local v1 = {}

v1[ChannelTabsConfigurationEnabled.name] = function(a1, a2)
    -- Line: 749
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), Dictionary (val)
    -- types: a1: table
    if not GetFFlagTextChatEnableUniverseChatTabs() then
        return a1
    end

    return Dictionary.join(
        a1,
        {channelTabsConfigurationEnabled = a2.enabled}
    )
end

v1[IncomingMessageReceived.name] = mapByMessageIdInOrder

v1[IncomingBubbleChatMessageReceived.name] = function(a1, a2)
    -- Line: 501
    -- upvalues: mapByMessageIdInOrderHelper (val)
    -- types: a1: table
    local bubbleChatMessageTable = a2.bubbleChatMessageTable
    return mapByMessageIdInOrderHelper(
        a1,
        {
            prefixText = "",
            shouldOverrideBubbleChatSettings = true,
            isVisibleInBubbleChat = true,
            isVisibleInChatWindow = false,
            userId = bubbleChatMessageTable.bubbleChatMessageUserId,
            text = bubbleChatMessageTable.message,
            translation = bubbleChatMessageTable.translation,
            useTranslation = getChatTranslationEnabled(),
            messageId = bubbleChatMessageTable.bubbleChatMessageId,
            status = Enum.TextChatMessageStatus.Success,
            timestamp = bubbleChatMessageTable.timestamp,
            partOrModel = bubbleChatMessageTable.partOrModel,
            bubbleChatMessageProperties = bubbleChatMessageTable.bubbleChatMessageProperties,
        }
    )
end

v1[OutgoingMessageSent.name] = mapByMessageIdInOrder

v1[UserMuted.name] = function(a1, a2) -- Line: 761; upvalues: Dictionary (val), Set (val); types: a1: table
    return Dictionary.join(
        a1,
        {_mutedUserIds = Set.add(a1._mutedUserIds, a2.userId)}
    )
end

v1[UserUnmuted.name] = function(a1, a2) -- Line: 766; upvalues: Dictionary (val), Set (val); types: a1: table
    return Dictionary.join(
        a1,
        {_mutedUserIds = Set.subtract(a1._mutedUserIds, a2.userId)}
    )
end

v1[PlayerRemoved.name] = function(a1, a2) -- Line: 771; upvalues: Dictionary (val), Set (val); types: a1: table
    local v1 = Dictionary.filter(
        a1.bubbleMessagesInOrderBySenderId,
        function(a1, a2_2) -- Line: 774; upvalues: a2 (val)
            return a2_2 ~= a2.userId
        end
    )
    local v2 = Dictionary.filter(
        a1.messagesBySenderId,
        function(a1, a2_2) -- Line: 778; upvalues: a2 (val)
            return a2_2 ~= a2.userId
        end
    )
    local v3 = not Set.has(a1._mutedUserIds, a2.userId)

    if #v1 == 0 and #v2 == 0 and v3 then
        return a1
    end

    return Dictionary.join(
        a1,
        {
            messagesBySenderId = v2,
            _mutedUserIds = Set.subtract(a1._mutedUserIds, a2.userId),
        }
    )
end

v1[ChatPrivacySettingsReceived.name] = function(a1, a2) -- Line: 791; upvalues: Dictionary (val); types: a1: table
    return Dictionary.join(
        a1,
        {canLocalUserChat = a2.canUserChat}
    )
end

v1[ChatPrivacySettingsFetchFailed.name] = function(a1, a2)
    -- Line: 794
    -- upvalues: Dictionary (val)
    -- types: a1: table
    return Dictionary.join(
        a1,
        {canLocalUserChat = false}
    )
end

v1[ConfigurationObjectsLoaded.name] = function(a1, a2) -- Line: 797; upvalues: Dictionary (val)
    return Dictionary.join(
        a1,
        {
            isBubbleChatEnabled = if not a2.bubbleChatSettings.Enabled then
                false
            else
                a2.bubbleChatSettings.Enabled,
        }
    )
end

v1[BubbleChatSettingsChanged.name] = function(a1, a2) -- Line: 804; upvalues: Dictionary (val)
    if a2.property ~= "Enabled" then
        return a1
    end

    return Dictionary.join(
        a1,
        {
            byMessageId = Dictionary.map(
                a1.byMessageId,
                function(a1) -- Line: 809; upvalues: Dictionary (upval), a2 (val)
                    if a1.shouldOverrideBubbleChatSettings then
                        return a1
                    end

                    local join = Dictionary.join
                    local v1 = {}
                    local value = a2.value and a1.isVisibleInChatWindow
                    v1.isVisibleInBubbleChat = value

                    return join(a1, v1)
                end
            ),
            isBubbleChatEnabled = a2.value,
        }
    )
end

v1[ChatWindowMessagesCleared.name] = function(a1, a2) -- Line: 824; upvalues: Dictionary (val); types: a1: table
    return Dictionary.join(
        a1,
        {
            windowMessagesInOrder = {},
            windowMessagesInOrderByTabId = {},
            byMessageId = Dictionary.map(
                a1.byMessageId,
                function(a1) -- Line: 825; upvalues: Dictionary (upval)
                    return Dictionary.join(
                        a1,
                        {isVisibleInChatWindow = false}
                    )
                end
            ),
        }
    )
end

v1[ChatTranslationGlobalToggled.name] = function(a1, a2)
    -- Line: 415
    -- upvalues: getFFlagExpChatTelemetryEventTrigger (val), FFlagEnableInExpChatRewrite (val)
    -- upvalues: FFlagEnableInExpChatSummaryOnLua (val), FFlagExpChatPresetChatEnabled (val), Dictionary (val)
    -- types: a1: table
    local v1, v2
    local useTranslation = a2.useTranslation
    local byMessageId = a1.byMessageId
    local v3 = {}

    for k, v in pairs(byMessageId) do
        v1 = byMessageId[k]

        if v1 ~= nil then
            v2 = {
                prefixText = v1.prefixText,
                text = v1.text,
                translation = v1.translation,
                useTranslation = useTranslation,
                messageId = v1.messageId,
                status = v1.status,
                timestamp = v1.timestamp,
                isVisibleInBubbleChat = v1.isVisibleInBubbleChat,
                isVisibleInChatWindow = v1.isVisibleInChatWindow,
                partOrModel = v1.partOrModel,
                shouldOverrideBubbleChatSettings = v1.shouldOverrideBubbleChatSettings,
                bubbleChatMessageProperties = v1.bubbleChatMessageProperties,
                chatWindowMessageProperties = v1.chatWindowMessageProperties,
                userId = v1.userId,
                textChannel = v1.textChannel,
                textChatMessageInstance = if not getFFlagExpChatTelemetryEventTrigger() then nil else v1.textChatMessageInstance,
                wasRewritten = if not FFlagEnableInExpChatRewrite then nil else v1.wasRewritten,
                originalText = if not FFlagEnableInExpChatRewrite then nil else v1.originalText,
                chatActionType = if not FFlagEnableInExpChatSummaryOnLua then nil else v1.chatActionType,
                presetId = if not FFlagExpChatPresetChatEnabled then nil else v1.presetId,
                presetChatVersion = if not FFlagExpChatPresetChatEnabled then nil else v1.presetChatVersion,
            }
            v3[k] = v2
        end
    end

    return Dictionary.join(
        a1,
        {byMessageId = Dictionary.join(byMessageId, v3)}
    )
end

v1[ChatTranslationMessageToggled.name] = function(a1, a2)
    -- Line: 457
    -- upvalues: Dictionary (val), getFFlagExpChatTelemetryEventTrigger (val), FFlagEnableInExpChatRewrite (val)
    -- upvalues: FFlagEnableInExpChatSummaryOnLua (val), FFlagExpChatPresetChatEnabled (val)
    -- types: a1: table
    local useTranslation = a2.useTranslation
    local messageId = a2.messageId
    local byMessageId = a1.byMessageId
    local v1 = byMessageId[messageId]

    if v1 == nil then
        return nil
    end

    local join = Dictionary.join
    local v2 = {}
    local join_2 = Dictionary.join
    local v3 = {}
    v3[messageId] = {
        prefixText = v1.prefixText,
        text = v1.text,
        translation = v1.translation,
        useTranslation = useTranslation,
        messageId = v1.messageId,
        status = v1.status,
        timestamp = v1.timestamp,
        isVisibleInBubbleChat = v1.isVisibleInBubbleChat,
        isVisibleInChatWindow = v1.isVisibleInChatWindow,
        partOrModel = v1.partOrModel,
        shouldOverrideBubbleChatSettings = v1.shouldOverrideBubbleChatSettings,
        bubbleChatMessageProperties = v1.bubbleChatMessageProperties,
        chatWindowMessageProperties = v1.chatWindowMessageProperties,
        userId = v1.userId,
        textChannel = v1.textChannel,
        textChatMessageInstance = if not getFFlagExpChatTelemetryEventTrigger() then nil else v1.textChatMessageInstance,
        wasRewritten = if not FFlagEnableInExpChatRewrite then nil else v1.wasRewritten,
        originalText = if not FFlagEnableInExpChatRewrite then nil else v1.originalText,
        chatActionType = if not FFlagEnableInExpChatSummaryOnLua then nil else v1.chatActionType,
        presetId = if not FFlagExpChatPresetChatEnabled then nil else v1.presetId,
        presetChatVersion = if not FFlagExpChatPresetChatEnabled then nil else v1.presetChatVersion,
    }
    v2.byMessageId = join_2(byMessageId, v3)

    return join(a1, v2)
end

v1[LegacyBubbleCreated.name] = function(a1, a2)
    -- Line: 654
    -- upvalues: mapByMessageIdInOrderHelper (val)
    -- types: a1: table
    local messageData = a2.messageData
    return mapByMessageIdInOrderHelper(
        a1,
        {
            prefixText = "",
            shouldOverrideBubbleChatSettings = true,
            isVisibleInBubbleChat = true,
            isVisibleInChatWindow = false,
            userId = messageData.userId,
            text = messageData.text,
            messageId = messageData.id,
            status = Enum.TextChatMessageStatus.Success,
            timestamp = if not messageData.timestamp then
                DateTime.now()
            else
                DateTime.fromUnixTimestampMillis(messageData.timestamp),
            partOrModel = messageData.adornee,
        }
    )
end

v1[LegacyBubbleTextUpdated.name] = function(a1, a2)
    -- Line: 839
    -- upvalues: Dictionary (val), List (val)
    -- types: a1: table
    local byMessageId = a1.byMessageId
    local messagesBySenderId = a1.messagesBySenderId
    local messageId = a2.messageId
    local newText = a2.newText

    if byMessageId[messageId] then
        local v1 = byMessageId[messageId]
        v1.text = newText
        byMessageId = Dictionary.join(
            byMessageId,
            {[messageId] = v1}
        )
        local userId = v1.userId

        if userId and messagesBySenderId[userId] then
            local v2 = List.findWhere(
                messagesBySenderId[userId],
                function(a1, a2) -- Line: 853; upvalues: messageId (val)
                    return a1.messageId == messageId
                end
            )

            if v2 and v2 > 0 then
                local join_2 = Dictionary.join
                local v3 = {}
                v3[userId] = (List.set(messagesBySenderId[userId], v2, v1))
                messagesBySenderId = join_2(messagesBySenderId, v3)
            end
        end
    end

    return Dictionary.join(
        a1,
        {byMessageId = byMessageId, messagesBySenderId = messagesBySenderId}
    )
end

v1[HiddenMessageReceived.name] = function(a1, a2)
    -- Line: 678
    -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (val), FIntExpChatRandomCharChangeLowerBound (val)
    -- upvalues: FIntExpChatRandomCharChangeUpperBound (val), Config (val), getFFlagExpChatTelemetryEventTrigger (val)
    -- upvalues: mapByMessageIdInOrderHelper (val)
    -- types: a1: table
    local userMessageIntent = a2.userMessageIntent
    local v1 = string.len(if not getFFlagExpChatProtectedChatInternalAPIs() then userMessageIntent.Text else userMessageIntent.TextInternal)

    return mapByMessageIdInOrderHelper(
        a1,
        {
            isVisibleInBubbleChat = false,
            isVisibleInChatWindow = true,
            isHiddenMessage = true,
            prefixText = Config.LOCK_EMOJI .. " :",
            text = string.rep(Config.DOT_TEXT, v1 + (math.random(math.max(FIntExpChatRandomCharChangeLowerBound, -(v1 - 1)), FIntExpChatRandomCharChangeUpperBound))),
            textChannel = userMessageIntent.TextChannel,
            messageId = userMessageIntent.MessageId,
            status = userMessageIntent.Status,
            timestamp = userMessageIntent.Timestamp,
            textChatMessageInstance = if not getFFlagExpChatTelemetryEventTrigger() then nil else userMessageIntent,
        }
    )
end

v1[UniverseChatSystemMessageAdded.name] = function(a1, a2)
    -- Line: 712
    -- upvalues: HttpService (val), sanitizeForRichText (val), GetFFlagExpChatSyntheticSystemMessageRichText (val)
    -- upvalues: generateRichSystemMessageTextFormat (val), FFlagExpChatDictation (val)
    -- upvalues: mapByMessageIdInOrderHelper (val), GetFFlagTextChatEnableUniverseChatTabs (val)
    -- types: a1: table
    local v1 = HttpService:GenerateGUID(false)
    local v2 = sanitizeForRichText(a2.text)

    return mapByMessageIdInOrderHelper(
        a1,
        {
            prefixText = "",
            useTranslation = false,
            isVisibleInChatWindow = true,
            isVisibleInBubbleChat = false,
            text = if not GetFFlagExpChatSyntheticSystemMessageRichText() then
                v2
            else
                generateRichSystemMessageTextFormat(v2, if not FFlagExpChatDictation then nil else a2.isError, a2.postProcessMessage),
            messageId = v1,
            timestamp = DateTime.fromUnixTimestampMillis(workspace:GetServerTimeNow() * 1000),
            status = Enum.TextChatMessageStatus.Success,
            metadata = a2.metadata,
        },
        if not GetFFlagTextChatEnableUniverseChatTabs() then nil else a2.channelNameOverride
    )
end

v1[HiddenMessagesCleared.name] = function(a1, a2)
    -- Line: 871
    -- upvalues: FFlagExpChatClearHiddenMessagesPostAgeCheck (val), Dictionary (val), List (val)
    -- types: a1: table
    if not FFlagExpChatClearHiddenMessagesPostAgeCheck then
        return a1
    end

    local u7 = Dictionary.map(
        a1.byMessageId,
        function(a1) -- Line: 876; upvalues: Dictionary (upval)
            if a1.isHiddenMessage then
                return Dictionary.join(
                    a1,
                    {isVisibleInChatWindow = false}
                )
            end

            return a1
        end
    )

    return Dictionary.join(
        a1,
        {
            windowMessagesInOrder = List.filter(
                a1.windowMessagesInOrder,
                function(a1) -- Line: 886; upvalues: u7 (val)
                    local v1 = u7[a1]
                    return v1 and not v1.isHiddenMessage
                end
            ),
            windowMessagesInOrderByTabId = Dictionary.map(
                a1.windowMessagesInOrderByTabId,
                function(a1) -- Line: 893; upvalues: List (upval), u7 (val)
                    return List.filter(
                        a1,
                        function(a1) -- Line: 894; upvalues: u7 (upval)
                            local v1 = u7[a1]
                            return v1 and not v1.isHiddenMessage
                        end
                    )
                end
            ),
            byMessageId = u7,
        }
    )
end

return createReducer(
    {
        canLocalUserChat = false,
        isBubbleChatEnabled = false,
        channelTabsConfigurationEnabled = false,
        messageLimit = 50,
        _mutedUserIds = {},
        windowMessagesInOrder = {},
        windowMessagesInOrderByTabId = {},
        byMessageId = {},
        bubbleMessagesInOrderBySenderId = {},
        mockUserIdToPartOrModel = {},
        partOrModelToMockUserId = {},
        messagesBySenderId = {},
    },
    v1
)