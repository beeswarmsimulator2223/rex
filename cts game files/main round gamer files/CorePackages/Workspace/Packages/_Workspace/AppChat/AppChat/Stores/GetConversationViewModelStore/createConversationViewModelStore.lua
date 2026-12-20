-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetConversationViewModelStore.createConversationViewModelStore
-- Decompile time: 36.25 ms

local LocalizationService = game:GetService("LocalizationService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Signals = require(Parent.Signals)
local DomLocators = require(AppChat.Utils.DomLocators)
local getConversationTitle = require(AppChat.Conversations.getConversationTitle)
local useIsUserPending = require(AppChat.Hooks.useIsUserPending)
local shouldShowOSAForConversation = require(AppChat.Utils.shouldShowOSAForConversation)
local shouldShowU13ChatOptInForConversation = require(AppChat.Utils.shouldShowU13ChatOptInForConversation)

require(AppChat.Stores.GetConversationStore.createConversationStore)
require(AppChat.Stores.GetConversationMessageStore.createConversationMessageStore)
require(AppChat.Stores.GetConversationMessageListStore.createConversationMessageListStore)

local getUnixTimestampMillis = require(AppChat.Utils.getUnixTimestampMillis)
local Enums = require(AppChat.MessageData.Enums)

require(AppChat.MessageData.Types)

local Localization = require(Parent.RobloxAppLocales).Localization
local FFlagEnableExperienceInviteCard = require(Parent.SharedFlags).FFlagEnableExperienceInviteCard
local FFlagAppChatDerivedConversationLatestActivity = require(AppChat.Flags.FFlagAppChatDerivedConversationLatestActivity)
local FFlagAppChatStartChattingSubtitle = require(AppChat.Flags.FFlagAppChatStartChattingSubtitle)
local MessageType = Enums.MessageType
local MessageVisibility = Enums.MessageVisibility

local function getFirstCardAltText(a1) -- Line: 37
    if type(a1) == "table" and type(a1[1]) == "table" then
        if type(a1[1].alt_text) == "string" then
            return a1[1].alt_text
        end

        return nil
    end

    return nil
end

local function getContentFirstLine(a1) -- Line: 58; types: a1: string?
    if type(a1) ~= "string" then
        return ""
    end

    local v1 = a1:split("\n")

    return v1 and v1[1] or ""
end

local function getHiddenMessageText() -- Line: 66; upvalues: Localization (val), LocalizationService (val)
    return Localization.new(LocalizationService.RobloxLocaleId):Format("Feature.Chat.Label.MessageNotAvailable")
end

local function getStartChattingText() -- Line: 70; upvalues: Localization (val), LocalizationService (val)
    return Localization.new(LocalizationService.RobloxLocaleId):Format("Feature.Chat.Label.StartChatting")
end

local function hasNoMessages(a1) -- Line: 74
    local v1 = false

    if a1.previewMessageId == nil then
        v1 = true

        if a1.previewContent ~= nil then
            v1 = a1.previewContent == ""
        end
    end

    return v1
end

local function getUnixTime(a1) -- Line: 79
    if a1 == nil then
        return nil
    end

    if typeof(a1) == "DateTime" then
        return a1.UnixTimestamp
    end

    if type(a1) == "table" and a1.GetUnixTimestamp ~= nil then
        return a1:GetUnixTimestamp()
    end

    return nil
end

local function getLatestUnixSeconds(a1, a2) -- Line: 94; upvalues: getUnixTimestampMillis (val)
    local v1 = getUnixTimestampMillis(a1.lastUpdated)
    local v2 = if a2 == nil then nil else getUnixTimestampMillis(a2.created_at)
    local v3 = v1

    if v2 ~= nil then
        if v1 == nil or v1 < v2 then
            v3 = v2
        end
    end

    if v3 ~= nil then
        return v3 / 1000
    end

    return nil
end

local function isNewerPreviewThanServer(a1, a2) -- Line: 108; upvalues: getUnixTimestampMillis (val)
    local v1 = getUnixTimestampMillis(a1.lastUpdated)
    local v2 = getUnixTimestampMillis(a2.created_at)
    local v3 = false

    if v2 ~= nil then
        v3 = true

        if v1 ~= nil then
            v3 = v1 <= v2
        end
    end

    return v3
end

local function getSubtitle(a1, a2)
    -- Line: 114
    -- upvalues: MessageVisibility (val), Localization (val), LocalizationService (val)
    -- upvalues: FFlagEnableExperienceInviteCard (val), MessageType (val), FFlagAppChatStartChattingSubtitle (val)
    -- upvalues: getStartChattingText (val)
    if a2 == nil then
        if FFlagAppChatStartChattingSubtitle then
            local v1 = false

            if a1.previewMessageId == nil then
                v1 = true

                if a1.previewContent ~= nil then
                    v1 = a1.previewContent == ""
                end
            end

            if v1 then
                return getStartChattingText()
            end
        end

        local previewContent = a1.previewContent

        if type(previewContent) ~= "string" then
            return ""
        end

        local v2 = previewContent:split("\n")

        return v2 and v2[1] or ""
    end

    local preview_content = if a2.visibility ~= MessageVisibility.Hidden then
        a2.preview_content or a2.content_to_display or a2.content
    else
        Localization.new(LocalizationService.RobloxLocaleId):Format("Feature.Chat.Label.MessageNotAvailable")
    local v3 = true

    if preview_content ~= nil then
        v3 = FFlagEnableExperienceInviteCard and preview_content == ""
    end

    if v3 and a2.type == MessageType.System then
        local cards = a2.cards
        preview_content = (if type(cards) ~= "table" then
            nil
        else
            if type(cards[1]) == "table" then
                if type(cards[1].alt_text) ~= "string" then nil else cards[1].alt_text
            else
                nil)
            or preview_content
    end

    if type(preview_content) ~= "string" then
        return ""
    end

    local v4 = preview_content:split("\n")

    return v4 and v4[1] or ""
end

local function getTitle(a1) -- Line: 133; upvalues: getConversationTitle (val)
    return getConversationTitle(a1) or ""
end

local function getLocatorTitle(a1) -- Line: 137; upvalues: getConversationTitle (val)
    return a1.title or getConversationTitle(a1) or ""
end

local function getCachedGetter(a1, a2, a3, a4)
    -- Line: 143
    -- upvalues: Signals (val)
    -- types: a1: table, a2: string, a3: string, a4: function
    local v1
    local v2 = a1[a2]

    if not v2 then
        v2 = {}
        a1[a2] = v2
        v1 = Signals.createComputed(a4)
        v2[a3] = v1

        return v1
    end

    v1 = v2[a3]

    if v1 ~= nil then
        return v1
    end

    v1 = Signals.createComputed(a4)
    v2[a3] = v1

    return v1
end

return function(a1, a2, a3)
    -- Line: 165
    -- upvalues: getConversationTitle (val), Signals (val), FFlagAppChatDerivedConversationLatestActivity (val)
    -- upvalues: getUnixTimestampMillis (val), getSubtitle (val), useIsUserPending (val)
    -- upvalues: shouldShowOSAForConversation (val), shouldShowU13ChatOptInForConversation (val), DomLocators (val)
    local u3 = {}

    local function getNewestPreviewableMessageGetter(a1)
        -- Line: 179
        -- upvalues: u3 (val), a3 (val), a2 (val), Signals (upval)
        -- types: a1: string
        local v1

        local function v2(a1_2) -- Line: 180; upvalues: a3 (upval), a1 (val), a2 (upval)
            local v1

            for i, j in a3.getOrderedIds(a1, a1_2) do
                v1 = a2.getMessage(j, a1_2)

                if v1 ~= nil and v1.is_previewable == true then
                    return v1
                end
            end

            return nil
        end

        local v3 = u3[a1]

        if not v3 then
            v3 = {}
            u3[a1] = v3
            v1 = Signals.createComputed(v2)
            v3.newestPreviewableMessage = v1

            return v1
        end

        local newestPreviewableMessage = v3.newestPreviewableMessage

        if newestPreviewableMessage ~= nil then
            return newestPreviewableMessage
        end

        v1 = Signals.createComputed(v2)
        v3.newestPreviewableMessage = v1

        return v1
    end

    return {
        getTitle = function(a1_2)
            -- Line: 172
            -- upvalues: u3 (val), a1 (val), getConversationTitle (upval), Signals (upval)
            -- types: a1_2: string
            local v1

            local function v2(a1_3) -- Line: 173; upvalues: a1 (upval), a1_2 (val), getConversationTitle (upval)
                local v1 = a1.getConversation(a1_2, a1_3)

                if v1 ~= nil then
                    return getConversationTitle(v1) or ""
                end

                return nil
            end

            local v3 = u3[a1_2]

            if not v3 then
                v3 = {}
                u3[a1_2] = v3
                v1 = Signals.createComputed(v2)
                v3.title = v1

                return v1
            end

            local title = v3.title

            if title ~= nil then
                return title
            end

            v1 = Signals.createComputed(v2)
            v3.title = v1

            return v1
        end,
        getSubtitle = function(a1_2)
            -- Line: 192
            -- upvalues: u3 (val), a1 (val), FFlagAppChatDerivedConversationLatestActivity (upval), a3 (val), a2 (val)
            -- upvalues: Signals (upval), getUnixTimestampMillis (upval), getSubtitle (upval)
            -- types: a1_2: string
            local v1
            local v2 = u3

            local function v3(a1_3)
                -- Line: 193
                -- upvalues: a1 (upval), a1_2 (val), FFlagAppChatDerivedConversationLatestActivity (upval), u3 (upval)
                -- upvalues: a3 (upval), a2 (upval), Signals (upval), getUnixTimestampMillis (upval)
                -- upvalues: getSubtitle (upval)
                local v1 = a1.getConversation(a1_2, a1_3)

                if v1 == nil then
                    return ""
                end

                if FFlagAppChatDerivedConversationLatestActivity then
                    local v2, v3
                    local u8 = a1_2
                    local v4 = u3

                    local function v5(a1) -- Line: 180; upvalues: a3 (upval), u8 (val), a2 (upval)
                        local v1

                        for i, j in a3.getOrderedIds(u8, a1) do
                            v1 = a2.getMessage(j, a1)

                            if v1 ~= nil and v1.is_previewable == true then
                                return v1
                            end
                        end

                        return nil
                    end

                    local v6 = v4[u8]

                    if not v6 then
                        v6 = {}
                        v4[u8] = v6
                        v3 = Signals.createComputed(v5)
                        v6.newestPreviewableMessage = v3
                        v2 = v3
                    else
                        local newestPreviewableMessage = v6.newestPreviewableMessage

                        if newestPreviewableMessage == nil then
                            v3 = Signals.createComputed(v5)
                            v6.newestPreviewableMessage = v3
                            v2 = v3
                        else
                            v2 = newestPreviewableMessage
                        end
                    end

                    v2 = v2(a1_3)

                    if v2 ~= nil then
                        v4 = getUnixTimestampMillis(v1.lastUpdated)
                        v5 = getUnixTimestampMillis(v2.created_at)
                        local v7 = false

                        if v5 ~= nil then
                            v7 = true

                            if v4 ~= nil then
                                v7 = v4 <= v5
                            end
                        end

                        if v7 then
                            return getSubtitle(v1, v2)
                        end
                    end
                end

                return getSubtitle(v1, if v1.previewMessageId == nil then nil else a2.getMessage(v1.previewMessageId, a1_3))
            end

            local v4 = v2[a1_2]

            if not v4 then
                v4 = {}
                v2[a1_2] = v4
                v1 = Signals.createComputed(v3)
                v4.subtitle = v1

                return v1
            end

            local subtitle = v4.subtitle

            if subtitle ~= nil then
                return subtitle
            end

            v1 = Signals.createComputed(v3)
            v4.subtitle = v1

            return v1
        end,
        getIsSubtitlePending = function(a1_2)
            -- Line: 216
            -- upvalues: u3 (val), a1 (val), useIsUserPending (upval), Signals (upval)
            -- types: a1_2: string
            local v1

            local function v2(a1_3) -- Line: 217; upvalues: a1 (upval), a1_2 (val), useIsUserPending (upval)
                local v1 = a1.getConversation(a1_2, a1_3)

                if v1 ~= nil then
                    return (useIsUserPending(v1))
                end

                return false
            end

            local v3 = u3[a1_2]

            if not v3 then
                v3 = {}
                u3[a1_2] = v3
                v1 = Signals.createComputed(v2)
                v3.isSubtitlePending = v1

                return v1
            end

            local isSubtitlePending = v3.isSubtitlePending

            if isSubtitlePending ~= nil then
                return isSubtitlePending
            end

            v1 = Signals.createComputed(v2)
            v3.isSubtitlePending = v1

            return v1
        end,
        getHasUnreadMessages = function(a1_2) -- Line: 223; upvalues: u3 (val), a1 (val), Signals (upval); types: a1_2: string
            local v1

            local function v2(a1_3) -- Line: 224; upvalues: a1 (upval), a1_2 (val)
                local v1 = a1.getConversation(a1_2, a1_3)
                local v2 = false

                if v1 ~= nil then
                    v2 = v1.hasUnreadMessages == true
                end

                return v2
            end

            local v3 = u3[a1_2]

            if not v3 then
                v3 = {}
                u3[a1_2] = v3
                v1 = Signals.createComputed(v2)
                v3.hasUnreadMessages = v1

                return v1
            end

            local hasUnreadMessages = v3.hasUnreadMessages

            if hasUnreadMessages ~= nil then
                return hasUnreadMessages
            end

            v1 = Signals.createComputed(v2)
            v3.hasUnreadMessages = v1

            return v1
        end,
        getHasGroupUp = function(a1_2) -- Line: 230; upvalues: u3 (val), a1 (val), Signals (upval); types: a1_2: string
            local v1

            local function v2(a1_3) -- Line: 231; upvalues: a1 (upval), a1_2 (val)
                local v1 = a1.getConversation(a1_2, a1_3)
                local v2 = false

                if v1 ~= nil then
                    v2 = v1.hasGroupUp == true
                end

                return v2
            end

            local v3 = u3[a1_2]

            if not v3 then
                v3 = {}
                u3[a1_2] = v3
                v1 = Signals.createComputed(v2)
                v3.hasGroupUp = v1

                return v1
            end

            local hasGroupUp = v3.hasGroupUp

            if hasGroupUp ~= nil then
                return hasGroupUp
            end

            v1 = Signals.createComputed(v2)
            v3.hasGroupUp = v1

            return v1
        end,
        getShouldShowOSA = function(a1_2)
            -- Line: 237
            -- upvalues: u3 (val), a1 (val), shouldShowOSAForConversation (upval), Signals (upval)
            -- types: a1_2: string
            local v1

            local function v2(a1_3)
                -- Line: 238
                -- upvalues: a1 (upval), a1_2 (val), shouldShowOSAForConversation (upval)
                local v1 = a1.getConversation(a1_2, a1_3)
                local v2 = false

                if v1 ~= nil then
                    v2 = shouldShowOSAForConversation(v1) == true
                end

                return v2
            end

            local v3 = u3[a1_2]

            if not v3 then
                v3 = {}
                u3[a1_2] = v3
                v1 = Signals.createComputed(v2)
                v3.shouldShowOSA = v1

                return v1
            end

            local shouldShowOSA = v3.shouldShowOSA

            if shouldShowOSA ~= nil then
                return shouldShowOSA
            end

            v1 = Signals.createComputed(v2)
            v3.shouldShowOSA = v1

            return v1
        end,
        getShouldShowU13ChatOptIn = function(a1_2)
            -- Line: 244
            -- upvalues: u3 (val), a1 (val), shouldShowU13ChatOptInForConversation (upval), Signals (upval)
            -- types: a1_2: string
            local v1

            local function v2(a1_3)
                -- Line: 245
                -- upvalues: a1 (upval), a1_2 (val), shouldShowU13ChatOptInForConversation (upval)
                local v1 = a1.getConversation(a1_2, a1_3)
                local v2 = false

                if v1 ~= nil then
                    v2 = shouldShowU13ChatOptInForConversation(v1) == true
                end

                return v2
            end

            local v3 = u3[a1_2]

            if not v3 then
                v3 = {}
                u3[a1_2] = v3
                v1 = Signals.createComputed(v2)
                v3.shouldShowU13ChatOptIn = v1

                return v1
            end

            local shouldShowU13ChatOptIn = v3.shouldShowU13ChatOptIn

            if shouldShowU13ChatOptIn ~= nil then
                return shouldShowU13ChatOptIn
            end

            v1 = Signals.createComputed(v2)
            v3.shouldShowU13ChatOptIn = v1

            return v1
        end,
        getConversationType = function(a1_2) -- Line: 251; upvalues: u3 (val), a1 (val), Signals (upval); types: a1_2: string
            local v1

            local function v2(a1_3) -- Line: 252; upvalues: a1 (upval), a1_2 (val)
                local v1 = a1.getConversation(a1_2, a1_3)

                if v1 ~= nil then
                    return v1.conversationType
                end

                return nil
            end

            local v3 = u3[a1_2]

            if not v3 then
                v3 = {}
                u3[a1_2] = v3
                v1 = Signals.createComputed(v2)
                v3.conversationType = v1

                return v1
            end

            local conversationType = v3.conversationType

            if conversationType ~= nil then
                return conversationType
            end

            v1 = Signals.createComputed(v2)
            v3.conversationType = v1

            return v1
        end,
        getUnixTime = function(a1_2)
            -- Line: 258
            -- upvalues: u3 (val), a1 (val), FFlagAppChatDerivedConversationLatestActivity (upval), a3 (val), a2 (val)
            -- upvalues: Signals (upval), getUnixTimestampMillis (upval)
            -- types: a1_2: string
            local v1
            local v2 = u3

            local function v3(a1_3)
                -- Line: 259
                -- upvalues: a1 (upval), a1_2 (val), FFlagAppChatDerivedConversationLatestActivity (upval), u3 (upval)
                -- upvalues: a3 (upval), a2 (upval), Signals (upval), getUnixTimestampMillis (upval)
                local v1, v2
                local v3 = a1.getConversation(a1_2, a1_3)

                if not FFlagAppChatDerivedConversationLatestActivity then
                    if v3 ~= nil then
                        local lastUpdated = v3.lastUpdated

                        if lastUpdated == nil then
                            return nil
                        end

                        if typeof(lastUpdated) == "DateTime" then
                            return lastUpdated.UnixTimestamp
                        end

                        if type(lastUpdated) == "table" and lastUpdated.GetUnixTimestamp ~= nil then
                            return (lastUpdated:GetUnixTimestamp())
                        end

                        return nil
                    end

                    return nil
                end

                if v3 == nil then
                    return nil
                end

                local u7 = a1_2
                local v4 = u3

                local function v5(a1) -- Line: 180; upvalues: a3 (upval), u7 (val), a2 (upval)
                    local v1

                    for i, j in a3.getOrderedIds(u7, a1) do
                        v1 = a2.getMessage(j, a1)

                        if v1 ~= nil and v1.is_previewable == true then
                            return v1
                        end
                    end

                    return nil
                end

                local v6 = v4[u7]

                if not v6 then
                    v6 = {}
                    v4[u7] = v6
                    v2 = Signals.createComputed(v5)
                    v6.newestPreviewableMessage = v2
                    v1 = v2
                else
                    local newestPreviewableMessage = v6.newestPreviewableMessage

                    if newestPreviewableMessage == nil then
                        v2 = Signals.createComputed(v5)
                        v6.newestPreviewableMessage = v2
                        v1 = v2
                    else
                        v1 = newestPreviewableMessage
                    end
                end

                v1 = v1(a1_3)
                local v7 = getUnixTimestampMillis(v3.lastUpdated)
                v4 = if v1 == nil then nil else getUnixTimestampMillis(v1.created_at)
                v5 = v7

                if v4 ~= nil then
                    if v7 == nil or v7 < v4 then
                        v5 = v4
                    end
                end

                if v5 ~= nil then
                    return v5 / 1000
                end

                return nil
            end

            local v4 = v2[a1_2]

            if not v4 then
                v4 = {}
                v2[a1_2] = v4
                v1 = Signals.createComputed(v3)
                v4.unixTime = v1

                return v1
            end

            local unixTime = v4.unixTime

            if unixTime ~= nil then
                return unixTime
            end

            v1 = Signals.createComputed(v3)
            v4.unixTime = v1

            return v1
        end,
        getTestId = function(a1_2)
            -- Line: 270
            -- upvalues: u3 (val), a1 (val), DomLocators (upval), getConversationTitle (upval), Signals (upval)
            -- types: a1_2: string
            local v1

            local function v2(a1_3)
                -- Line: 271
                -- upvalues: a1 (upval), a1_2 (val), DomLocators (upval), getConversationTitle (upval)
                local v1 = a1.getConversation(a1_2, a1_3)

                if v1 == nil then
                    return nil
                end

                return DomLocators.chatLandingConversationEntry(v1.title or getConversationTitle(v1) or "")
            end

            local v3 = u3[a1_2]

            if not v3 then
                v3 = {}
                u3[a1_2] = v3
                v1 = Signals.createComputed(v2)
                v3.testId = v1

                return v1
            end

            local testId = v3.testId

            if testId ~= nil then
                return testId
            end

            v1 = Signals.createComputed(v2)
            v3.testId = v1

            return v1
        end,
        getLocatorTitle = function(a1_2)
            -- Line: 280
            -- upvalues: u3 (val), a1 (val), getConversationTitle (upval), Signals (upval)
            -- types: a1_2: string
            local v1

            local function v2(a1_3) -- Line: 281; upvalues: a1 (upval), a1_2 (val), getConversationTitle (upval)
                local v1 = a1.getConversation(a1_2, a1_3)

                if v1 == nil then
                    return nil
                end

                local title = v1.title

                if not title then
                    return getConversationTitle(v1) or ""
                end

                return title
            end

            local v3 = u3[a1_2]

            if not v3 then
                v3 = {}
                u3[a1_2] = v3
                v1 = Signals.createComputed(v2)
                v3.locatorTitle = v1

                return v1
            end

            local locatorTitle = v3.locatorTitle

            if locatorTitle ~= nil then
                return locatorTitle
            end

            v1 = Signals.createComputed(v2)
            v3.locatorTitle = v1

            return v1
        end,
    }
end