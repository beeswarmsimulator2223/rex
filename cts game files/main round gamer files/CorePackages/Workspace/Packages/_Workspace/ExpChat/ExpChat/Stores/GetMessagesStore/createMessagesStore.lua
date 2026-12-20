-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetMessagesStore.createMessagesStore
-- Decompile time: 308.27 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Signals = require(Parent.Signals)
local SignalsExperimental = require(Parent.SignalsExperimental)
local SharedFlags = require(Parent.SharedFlags)
local isWhiteSpaceOnly = require(ExpChat.isWhiteSpaceOnly)
local GetChatConfigurationStore = require(ExpChat.Stores.GetChatConfigurationStore)
local computeNameColor = require(Parent.ChatUIPrimitives).Utils.computeNameColor

require(ExpChat.TextChatMessageChatActionType)

local ExpChatShared = require(ExpChat.Parent.ExpChatShared)
local shouldRenderTextChannelInDefaultWindow = ExpChatShared.shouldRenderTextChannelInDefaultWindow
local getTextChannelDisplayMode = ExpChatShared.getTextChannelDisplayMode
local getTextAndTranslation = require(ExpChat.getTextAndTranslation)
local getServerTimeNowMillis = require(ExpChat.BubbleChat.Helpers.getServerTimeNowMillis)
local Config = require(ExpChat.Config)
local sanitizeForRichText = require(ExpChat.sanitizeForRichText)
local generateRichSystemMessageTextFormat = require(ExpChat.generateRichSystemMessageTextFormat)
local TextChatService = game:GetService("TextChatService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local llama = require(Parent.llama)
local List = llama.List
local Dictionary = llama.Dictionary
local Set = llama.Set
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local createProxy = SignalsExperimental.createProxy
local FFlagExpChatUseChatConfigStore = SharedFlags.FFlagExpChatUseChatConfigStore
local FFlagEnableInExpChatRewrite = require(ExpChat.Flags.FFlagEnableInExpChatRewrite)
local FFlagEnableInExpChatSummaryOnLua = require(ExpChat.Flags.FFlagEnableInExpChatSummaryOnLua)
local FIntExpChatRandomCharChangeLowerBound = require(ExpChat.Flags.FIntExpChatRandomCharChangeLowerBound)
local FIntExpChatRandomCharChangeUpperBound = require(ExpChat.Flags.FIntExpChatRandomCharChangeUpperBound)
local getFFlagExpChatTelemetryEventTrigger = require(ExpChat.Flags.getFFlagExpChatTelemetryEventTrigger)
local FFlagExpChatClearHiddenMessagesPostAgeCheck = require(ExpChat.Flags.FFlagExpChatClearHiddenMessagesPostAgeCheck)
local FFlagExpChatEnableV2ChatWindow = require(ExpChat.Flags.FFlagExpChatEnableV2ChatWindow)
local GetFFlagTextChatEnableUniverseChatTabs = ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
local FFlagExpChatDisableUniverseBubbleChat = ExpChatShared.Flags.FFlagExpChatDisableUniverseBubbleChat
local isGlobalBubbleChatEnabled = require(ExpChat.isGlobalBubbleChatEnabled)
local FFlagExpChatGlobalTabDefault = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)
local GetFFlagExpChatSyntheticSystemMessageRichText = ExpChatShared.Flags.GetFFlagExpChatSyntheticSystemMessageRichText
local FFlagExpChatMessagesStoreKeepInByMessageId = require(ExpChat.Flags.FFlagExpChatMessagesStoreKeepInByMessageId)
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled
local getFFlagExpChatProtectedChatInternalAPIs = SharedFlags.getFFlagExpChatProtectedChatInternalAPIs
local FFlagExpChatDictation = SharedFlags.FFlagExpChatDictation
local FFlagExpChatMessagesStoreBatch = require(ExpChat.Flags.FFlagExpChatMessagesStoreBatch)
local FFlagExpChatMessagesStoreUseProxy = require(ExpChat.Flags.FFlagExpChatMessagesStoreUseProxy)
local FFlagExpChatMessagesStoreMemoryCleanup = require(ExpChat.Flags.FFlagExpChatMessagesStoreMemoryCleanup)
local FFlagExpChatEvictFloodcheckedFromWindowOrder = require(ExpChat.Flags.FFlagExpChatEvictFloodcheckedFromWindowOrder)
local FFlagExpChatFixLocalUserVerifiedBadge = require(ExpChat.Flags.FFlagExpChatFixLocalUserVerifiedBadge)
local isBorderlessBubbleChatEnabled = require(ExpChat.isBorderlessBubbleChatEnabled)
local ExpChatPresetChatEmojiEffectExperimentation = require(Parent.SocialExperiments).ExpChatPresetChatEmojiEffectExperimentation
local logPresetChatEmojiEffectExposure = require(ExpChat.PresetChat.logPresetChatEmojiEffectExposure)
local FFlagExpChatRenderHistoricalMessages = require(ExpChat.Flags.FFlagExpChatRenderHistoricalMessages)
local FFlagExpChatMessageHistoryExperiment = SharedFlags.FFlagExpChatMessageHistoryExperiment
local FFlagChatTranslationReadsUserGameSettings = SharedFlags.FFlagChatTranslationReadsUserGameSettings
local ExpChatMessageHistoryExperimentation = (require(Parent.SocialExperiments)).ExpChatMessageHistoryExperimentation

function getChatTranslationEnabled()
    -- Line: 67
    -- upvalues: FFlagChatTranslationReadsUserGameSettings (val), TextChatService (val)
    if FFlagChatTranslationReadsUserGameSettings then
        return UserSettings().GameSettings.ChatTranslationEnabled
    end

    return TextChatService.ChatTranslationEnabled
end

return function(a1)
    -- Line: 198
    -- upvalues: createSignal (val), FFlagExpChatMessagesStoreUseProxy (val), createProxy (val), createComputed (val)
    -- upvalues: Dictionary (val), GetFFlagTextChatEnableUniverseChatTabs (val), FFlagExpChatMessagesStoreBatch (val)
    -- upvalues: SignalsExperimental (val), FFlagExpChatRenderHistoricalMessages (val), Players (val), List (val)
    -- upvalues: ExpChatMessageHistoryExperimentation (val), isBorderlessBubbleChatEnabled (val)
    -- upvalues: getServerTimeNowMillis (val), FFlagExpChatEvictFloodcheckedFromWindowOrder (val)
    -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (val), HttpService (val)
    -- upvalues: FFlagExpChatMessagesStoreKeepInByMessageId (val), FFlagExpChatMessageHistoryExperiment (val)
    -- upvalues: FFlagExpChatEnableV2ChatWindow (val), Set (val), sanitizeForRichText (val)
    -- upvalues: GetFFlagExpChatSyntheticSystemMessageRichText (val), generateRichSystemMessageTextFormat (val)
    -- upvalues: FFlagExpChatDictation (val), computeNameColor (val), FFlagEnableInExpChatRewrite (val)
    -- upvalues: getTextAndTranslation (val), getFFlagExpChatProtectedChatInternalAPIs (val), isWhiteSpaceOnly (val)
    -- upvalues: FFlagExpChatFixLocalUserVerifiedBadge (val), FFlagExpChatPresetChatEnabled (val)
    -- upvalues: FFlagExpChatUseChatConfigStore (val), GetChatConfigurationStore (val), ExpChatShared (val)
    -- upvalues: FFlagEnableInExpChatSummaryOnLua (val), FFlagExpChatDisableUniverseBubbleChat (val)
    -- upvalues: FFlagExpChatGlobalTabDefault (val), isGlobalBubbleChatEnabled (val)
    -- upvalues: shouldRenderTextChannelInDefaultWindow (val), getTextChannelDisplayMode (val)
    -- upvalues: getFFlagExpChatTelemetryEventTrigger (val), ExpChatPresetChatEmojiEffectExperimentation (val)
    -- upvalues: logPresetChatEmojiEffectExposure (val), FIntExpChatRandomCharChangeLowerBound (val)
    -- upvalues: FIntExpChatRandomCharChangeUpperBound (val), Config (val)
    -- upvalues: FFlagExpChatClearHiddenMessagesPostAgeCheck (val)
    local u1 = {
        canLocalUserChat = false,
        isBubbleChatEnabled = false,
        messageLimit = 50,
        nextMessageComponentPointer = 1,
        mutedUserIds = {},
        windowMessagesInOrder = {},
        windowMessagesInOrderByTabId = {},
        byMessageId = {},
        mockUserIdToPartOrModel = {},
        partOrModelToMockUserId = {},
        messagesBySenderId = {},
        messageComponentRingBuffer = {},
    }
    local u12, u13 = createSignal(u1.byMessageId)
    local u18 = if not FFlagExpChatMessagesStoreUseProxy then nil else createProxy({})
    local u22, u23 = createSignal(u1.messagesBySenderId)
    local u28 = if not FFlagExpChatMessagesStoreUseProxy then nil else createProxy({})
    local u32, u33 = createSignal(u1.windowMessagesInOrder)
    local u36, u37 = createSignal(u1.windowMessagesInOrderByTabId)
    local u40, u41 = createSignal(u1.mutedUserIds)
    local u47 = if a1 == nil then
        u40
    else
        createComputed(function(a1_2) -- Line: 231; upvalues: u40 (val), a1 (val)
            local v1 = u40(a1_2)
            local v2 = a1(a1_2)
            local v3 = table.clone(v1)

            for i in v2 do
                v3[i] = true
            end

            return v3
        end)
    local u51, v1 = createSignal(u1.canLocalUserChat)
    local u55 = createSignal(u1.isBubbleChatEnabled)
    local u59, u60 = createSignal(u1.mockUserIdToPartOrModel)
    local u63, u64 = createSignal(u1.partOrModelToMockUserId)
    local u67, v2 = createSignal(false)
    local u71, u72 = createSignal(u1.messageComponentRingBuffer)
    local u75, u76 = createSignal(u1.nextMessageComponentPointer)
    local u77 = {}
    local u78 = 0
    local u79 = 0
    local u80 = {}
    local u83, v3 = createSignal(nil)
    local updateNextMessageComponent = nil
    local repopulateMessageComponents = nil
    local u87 = false
    local u88 = false
    local u89 = {}

    local function readByMessageId()
        -- Line: 278
        -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u12 (val)
        if FFlagExpChatMessagesStoreUseProxy then
            return u18
        end

        return u12(false)
    end

    local function readByMessageIdReactive(a1)
        -- Line: 285
        -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u12 (val)
        if FFlagExpChatMessagesStoreUseProxy then
            return u18(a1)
        end

        return u12(a1)
    end

    local function writeByMessageId(a1, a2)
        -- Line: 292
        -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u13 (val), Dictionary (upval)
        -- types: a1: string, a2: table?
        if FFlagExpChatMessagesStoreUseProxy then
            u18[a1] = a2
            return
        end

        if a2 ~= nil then
            u13(function(a1_2) -- Line: 296; upvalues: Dictionary (upval), a1 (val), a2 (val)
                return Dictionary.join(
                    a1_2,
                    {[a1] = a2}
                )
            end)
            return
        end

        u13(function(a1_2) -- Line: 300; upvalues: Dictionary (upval), a1 (val)
            return Dictionary.removeKey(a1_2, a1)
        end)
    end

    local function updateByMessageId(a1, a2)
        -- Line: 307
        -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u13 (val), Dictionary (upval)
        -- types: a1: string, a2: function
        if not FFlagExpChatMessagesStoreUseProxy then
            u13(function(a1_2) -- Line: 317; upvalues: a1 (val), a2 (val), Dictionary (upval)
                if a1_2 and a1_2[a1] then
                    local v1 = a2(a1_2[a1])

                    if v1 then
                        return Dictionary.join(
                            a1_2,
                            {[a1] = v1}
                        )
                    end

                    return a1_2
                end

                return a1_2 or {}
            end)
            return
        end

        local v1 = u18[a1]

        if v1 then
            local v2 = a2(v1)

            if v2 then
                u18[a1] = v2
            end
        end
    end

    local function forEachByMessageId(a1)
        -- Line: 330
        -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u13 (val)
        -- types: a1: function
        local v1, v2

        if not FFlagExpChatMessagesStoreUseProxy then
            u13(function(a1_2) -- Line: 342; upvalues: a1 (val)
                if not a1_2 then
                    return {}
                end

                local v1 = {}

                for i, j in a1_2 do
                    v1[i] = a1(i, j) or j
                end

                return v1
            end)
            return
        end

        for i in u18 do
            v1 = u18[i]

            if v1 then
                v2 = a1(i, v1)

                if v2 then
                    u18[i] = v2
                end
            end
        end
    end

    local function readMessagesBySenderIdReactive(a1)
        -- Line: 358
        -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u28 (val), u22 (val)
        if FFlagExpChatMessagesStoreUseProxy then
            return u28(a1)
        end

        return u22(a1)
    end

    local function writeMessagesBySenderId(a1, a2)
        -- Line: 365
        -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u28 (val), u23 (val), Dictionary (upval)
        -- types: a1: string
        if FFlagExpChatMessagesStoreUseProxy then
            u28[a1] = a2
            return
        end

        if a2 ~= nil then
            u23(function(a1_2) -- Line: 369; upvalues: Dictionary (upval), a1 (val), a2 (val)
                return Dictionary.join(
                    a1_2,
                    {[a1] = a2}
                )
            end)
            return
        end

        u23(function(a1_2) -- Line: 373; upvalues: Dictionary (upval), a1 (val)
            return Dictionary.removeKey(a1_2, a1)
        end)
    end

    local function updateMessagesBySenderId(a1, a2)
        -- Line: 379
        -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u28 (val), u23 (val), Dictionary (upval)
        -- types: a1: string, a2: function
        if FFlagExpChatMessagesStoreUseProxy then
            u28[a1] = (a2(u28[a1]))
            return
        end

        u23(function(a1_2) -- Line: 384; upvalues: a2 (val), a1 (val), Dictionary (upval)
            local v1 = a2(a1_2[a1])

            if v1 == nil then
                return Dictionary.removeKey(a1_2, a1)
            end

            return Dictionary.join(
                a1_2,
                {[a1] = v1}
            )
        end)
    end

    local function resolveChannelNameForMapOrder(a1, a2)
        -- Line: 394
        -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval), u67 (val)
        -- types: a1: table, a2: string?
        if not GetFFlagTextChatEnableUniverseChatTabs() then
            if a1.textChannel then
                if a1.textChannel.Name == "RBXSystem" then
                    return "RBXGeneral"
                end

                return a1.textChannel.Name
            end

            return nil
        end

        if a2 then
            return a2
        end

        if not a1.textChannel then
            return nil
        end

        if a1.textChannel.Name ~= "RBXSystem" and u67(false) then
            return a1.textChannel.Name
        end

        return "RBXGeneral"
    end

    local function maybeBatch(a1)
        -- Line: 414
        -- upvalues: FFlagExpChatMessagesStoreBatch (upval), SignalsExperimental (upval)
        -- types: a1: function
        if FFlagExpChatMessagesStoreBatch then
            SignalsExperimental.batch(a1)
            return
        end

        a1()
    end

    local function isHistoricalWindowMessage(a1)
        -- Line: 439
        -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u12 (val)
        -- types: a1: string
        local v1 = if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18
        local v2 = v1 and v1[a1]
        local v3 = false

        if v2 ~= nil then
            v3 = v2.isHistorical == true
        end

        return v3
    end

    local function countHistoricalPrefix(a1, a2) -- Line: 445; types: a1: table, a2: function
        local v1
        local v2 = 0

        for i, v in ipairs(a1) do
            v1 = a2(v)

            if not v1 or not v1.isHistorical then
                break
            end

            v2 = v2 + 1
        end

        return v2
    end

    local v4 = if not FFlagExpChatRenderHistoricalMessages then
        nil
    else
        createComputed(function(a1)
            -- Line: 458
            -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u12 (val), countHistoricalPrefix (val)
            -- upvalues: u32 (val)
            local u7 = if not FFlagExpChatMessagesStoreUseProxy then u12(a1) else u18(a1)
            return (countHistoricalPrefix(
                u32(a1),
                function(a1) -- Line: 460; upvalues: u7 (val)
                    return u7[a1]
                end
            ))
        end)
    local v5 = if not FFlagExpChatRenderHistoricalMessages then
        nil
    else
        createComputed(function(a1)
            -- Line: 467
            -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u12 (val), Players (upval), u32 (val)
            local v1
            local v2 = if not FFlagExpChatMessagesStoreUseProxy then u12(a1) else u18(a1)
            local v3 = if not Players.LocalPlayer then
                nil
            else
                tostring(Players.LocalPlayer.UserId)
            local v4 = 0

            for i, j in u32(a1) do
                v1 = v2[j]

                if not v1 or not v1.isHistorical then
                    break
                end

                if v1.userId ~= v3 then
                    v4 = v4 + 1
                end
            end

            return v4
        end)

    local function insertWindowMessageIdInOrder(a1, a2, a3)
        -- Line: 484
        -- upvalues: FFlagExpChatRenderHistoricalMessages (upval), List (upval)
        -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u12 (val), countHistoricalPrefix (val)
        -- types: a1: table, a2: string, a3: boolean?
        if FFlagExpChatRenderHistoricalMessages and a3 then
            local u8 = if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18
            local v1 = countHistoricalPrefix(
                a1,
                function(a1) -- Line: 493; upvalues: u8 (val)
                    return u8[a1]
                end
            )

            if v1 == #a1 then
                return List.append(a1, a2)
            end

            return List.insert(a1, v1 + 1, a2)
        end

        return List.append(a1, a2)
    end

    local function capHistoricalPrefix(a1, a2)
        -- Line: 502
        -- upvalues: ExpChatMessageHistoryExperimentation (upval), u51 (val), FFlagExpChatMessagesStoreUseProxy (upval)
        -- upvalues: u18 (val), u12 (val), countHistoricalPrefix (val), List (upval)
        -- types: a1: table, a2: table
        local v1

        if not a2.isHistorical then
            return a1
        end

        local v2 = ExpChatMessageHistoryExperimentation.getHistoryArm(u51(false))
        local u85 = if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18
        local v3 = countHistoricalPrefix(
            a1,
            function(a1) -- Line: 510; upvalues: a2 (val), u85 (val); types: a1: string
                if a1 == a2.messageId then
                    return a2
                end

                return u85 and u85[a1]
            end
        )
        local maxCount = if not v2 then 0 else v2.maxCount
        local maxAgeSeconds = if not v2 then 0 else v2.maxAgeSeconds
        local v4 = math.max(1, v3 - maxCount + 1)

        if not (maxAgeSeconds > 0) then
            v1 = a1
        else
            local v5, v6
            local v7 = workspace:GetServerTimeNow() - maxAgeSeconds

            for i = v4, v3 do
                v6 = a1[i]
                v5 = if v6 ~= a2.messageId then u85 and u85[v6] else a2

                if v5 and v7 <= v5.timestamp.UnixTimestamp then
                    break
                end

                v4 = i + 1
            end
        end

        if v4 == 1 then
            return v1
        end

        if #v1 < v4 then
            return {}
        end

        return List.slice(v1, v4)
    end

    local function shouldDropHistoricalAtLimit(a1)
        -- Line: 541
        -- upvalues: u32 (val), u1 (val), FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u12 (val)
        -- types: a1: table
        local v1 = u32(false)
        local isVisibleInChatWindow = false

        if a1.isHistorical == true then
            isVisibleInChatWindow = a1.isVisibleInChatWindow

            if isVisibleInChatWindow then
                isVisibleInChatWindow = false
                local v2 = #v1

                if u1.messageLimit <= v2 then
                    local v3 = v1[1]
                    local v4 = if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18
                    local v5 = v4 and v4[v3]
                    v2 = false

                    if v5 ~= nil then
                        v2 = v5.isHistorical == true
                    end

                    isVisibleInChatWindow = not v2
                end
            end
        end

        return isVisibleInChatWindow
    end

    local function syncPoolForInsert(a1, a2)
        -- Line: 549
        -- upvalues: u88 (ref), updateNextMessageComponent (ref), u87 (ref), repopulateMessageComponents (ref)
        -- types: a1: string, a2: boolean
        if not a2 and not u88 then
            updateNextMessageComponent(a1)
            return
        end

        if u87 then
            u88 = true
            return
        end

        repopulateMessageComponents()
    end

    local function keepHistoricalFlag(a1)
        -- Line: 559
        -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u12 (val), Dictionary (upval)
        -- types: a1: table
        local messageId = a1.messageId
        local v1 = if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18
        local v2 = v1 and v1[messageId]
        local v3 = false

        if v2 ~= nil then
            v3 = v2.isHistorical == true
        end

        if v3 then
            return Dictionary.join(
                a1,
                {isHistorical = true}
            )
        end

        return a1
    end

    local function addMessage(a1)
        -- Line: 566
        -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u12 (val)
        -- upvalues: isBorderlessBubbleChatEnabled (upval), getServerTimeNowMillis (upval)
        -- upvalues: FFlagExpChatEvictFloodcheckedFromWindowOrder (upval), u33 (val), List (upval)
        -- upvalues: resolveChannelNameForMapOrder (val), u37 (val), Dictionary (upval), u13 (val)
        -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), u28 (val), u23 (val)
        -- upvalues: FFlagExpChatRenderHistoricalMessages (upval), writeByMessageId (val), keepHistoricalFlag (val)
        -- upvalues: u32 (val), u1 (val), u63 (val), HttpService (upval), u60 (val), u64 (val)
        -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval), u67 (val), u36 (val)
        -- upvalues: FFlagExpChatMessagesStoreKeepInByMessageId (upval), u59 (val), u89 (val)
        -- upvalues: insertWindowMessageIdInOrder (val), FFlagExpChatMessageHistoryExperiment (upval)
        -- upvalues: capHistoricalPrefix (val), FFlagExpChatEnableV2ChatWindow (upval), u83 (val), u88 (ref)
        -- upvalues: updateNextMessageComponent (ref), u87 (ref), repopulateMessageComponents (ref)
        -- upvalues: FFlagExpChatMessagesStoreBatch (upval), SignalsExperimental (upval)
        -- types: a1: table
        local function v1()
            -- Line: 567
            -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (upval), u12 (upval)
            -- upvalues: isBorderlessBubbleChatEnabled (upval), a1 (val), getServerTimeNowMillis (upval)
            -- upvalues: FFlagExpChatEvictFloodcheckedFromWindowOrder (upval), u33 (upval), List (upval)
            -- upvalues: resolveChannelNameForMapOrder (upval), u37 (upval), Dictionary (upval), u13 (upval)
            -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), u28 (upval), u23 (upval)
            -- upvalues: FFlagExpChatRenderHistoricalMessages (upval), writeByMessageId (upval)
            -- upvalues: keepHistoricalFlag (upval), u32 (upval), u1 (upval), u63 (upval), HttpService (upval)
            -- upvalues: u60 (upval), u64 (upval), GetFFlagTextChatEnableUniverseChatTabs (upval), u67 (upval)
            -- upvalues: u36 (upval), FFlagExpChatMessagesStoreKeepInByMessageId (upval), u59 (upval), u89 (upval)
            -- upvalues: insertWindowMessageIdInOrder (upval), FFlagExpChatMessageHistoryExperiment (upval)
            -- upvalues: capHistoricalPrefix (upval), FFlagExpChatEnableV2ChatWindow (upval), u83 (upval), u88 (upval)
            -- upvalues: updateNextMessageComponent (upval), u87 (upval), repopulateMessageComponents (upval)
            local v1, v2, v3, v4, v5, v6
            local v7 = if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18

            if isBorderlessBubbleChatEnabled() then
                local v8 = v7 and v7[a1.messageId]
                v1 = a1
                local bubbleChatReceivedAtMillis = v8 and v8.bubbleChatReceivedAtMillis
                    or getServerTimeNowMillis()
                v1.bubbleChatReceivedAtMillis = bubbleChatReceivedAtMillis
            end

            if v7 and v7[a1.messageId] then
                local u85, userId_2

                if not FFlagExpChatEvictFloodcheckedFromWindowOrder then
                    if not FFlagExpChatRenderHistoricalMessages then
                        writeByMessageId(a1.messageId, a1)
                    else
                        writeByMessageId(a1.messageId, keepHistoricalFlag(a1))
                    end

                    if not FFlagExpChatMessagesStoreMemoryCleanup and a1.userId then
                        userId_2 = a1.userId

                        function u85(a1_2) -- Line: 642; upvalues: a1 (upval), List (upval)
                            if not a1_2 then
                                return nil
                            end

                            local v1 = nil

                            for i, v in ipairs(a1_2) do
                                if v.messageId == a1.messageId then
                                    v1 = i
                                    break
                                end
                            end

                            if v1 then
                                return List.set(a1_2, v1, a1)
                            end

                            return a1_2
                        end

                        if FFlagExpChatMessagesStoreUseProxy then
                            v2 = u85(u28[userId_2])
                            u28[userId_2] = v2

                            return
                        end

                        u23(function(a1) -- Line: 384; upvalues: u85 (val), userId_2 (val), Dictionary (upval)
                            local v1 = u85(a1[userId_2])

                            if v1 == nil then
                                return Dictionary.removeKey(a1, userId_2)
                            end

                            return Dictionary.join(
                                a1,
                                {[userId_2] = v1}
                            )
                        end)
                    end

                    return
                end

                if a1.status ~= Enum.TextChatMessageStatus.Floodchecked
                    and a1.status ~= Enum.TextChatMessageStatus.MessageTooLong then
                    if not FFlagExpChatRenderHistoricalMessages then
                        writeByMessageId(a1.messageId, a1)
                    else
                        writeByMessageId(a1.messageId, keepHistoricalFlag(a1))
                    end

                    if not FFlagExpChatMessagesStoreMemoryCleanup and a1.userId then
                        userId_2 = a1.userId

                        function u85(a1_2) -- Line: 642; upvalues: a1 (upval), List (upval)
                            if not a1_2 then
                                return nil
                            end

                            local v1 = nil

                            for i, v in ipairs(a1_2) do
                                if v.messageId == a1.messageId then
                                    v1 = i
                                    break
                                end
                            end

                            if v1 then
                                return List.set(a1_2, v1, a1)
                            end

                            return a1_2
                        end

                        if FFlagExpChatMessagesStoreUseProxy then
                            v2 = u85(u28[userId_2])
                            u28[userId_2] = v2

                            return
                        end

                        u23(function(a1) -- Line: 384; upvalues: u85 (val), userId_2 (val), Dictionary (upval)
                            local v1 = u85(a1[userId_2])

                            if v1 == nil then
                                return Dictionary.removeKey(a1, userId_2)
                            end

                            return Dictionary.join(
                                a1,
                                {[userId_2] = v1}
                            )
                        end)
                    end

                    return
                end

                u33(function(a1_2) -- Line: 584; upvalues: List (upval), a1 (upval)
                    return List.filter(
                        a1_2,
                        function(a1_2) -- Line: 585; upvalues: a1 (upval)
                            return a1_2 ~= a1.messageId
                        end
                    )
                end)

                local u41 = resolveChannelNameForMapOrder(a1, a1.channelNameOverride)

                if u41 then
                    u37(function(a1_2) -- Line: 592; upvalues: u41 (val), List (upval), a1 (upval), Dictionary (upval)
                        local v1 = a1_2[u41]

                        if not v1 then
                            return a1_2
                        end

                        return Dictionary.join(
                            a1_2,
                            {
                                [u41] = List.filter(
                                    v1,
                                    function(a1_2) -- Line: 597; upvalues: a1 (upval)
                                        return a1_2 ~= a1.messageId
                                    end
                                ),
                            }
                        )
                    end)
                end

                local messageId = a1.messageId

                if not FFlagExpChatMessagesStoreUseProxy then
                    u13(function(a1) -- Line: 300; upvalues: Dictionary (upval), messageId (val)
                        return Dictionary.removeKey(a1, messageId)
                    end)
                else
                    u18[messageId] = nil
                end

                if a1.userId then
                    local userId = a1.userId

                    local function u57(a1_2)
                        -- Line: 609
                        -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), List (upval), a1 (upval)
                        local v1

                        if not a1_2 then
                            return nil
                        end

                        if #(if not FFlagExpChatMessagesStoreMemoryCleanup then
                            List.filter(
                                a1_2,
                                function(a1_2) -- Line: 619; upvalues: a1 (upval)
                                    return a1_2.messageId ~= a1.messageId
                                end
                            )
                        else
                            List.filter(
                                a1_2,
                                function(a1_2) -- Line: 615; upvalues: a1 (upval)
                                    return a1_2 ~= a1.messageId
                                end
                            ))
                            == 0 then
                            return nil
                        end

                        return v1
                    end

                    if FFlagExpChatMessagesStoreUseProxy then
                        v3 = u57(u28[userId])
                        u28[userId] = v3

                        return
                    end

                    u23(function(a1) -- Line: 384; upvalues: u57 (val), userId (val), Dictionary (upval)
                        local v1 = u57(a1[userId])

                        if v1 == nil then
                            return Dictionary.removeKey(a1, userId)
                        end

                        return Dictionary.join(
                            a1,
                            {[userId] = v1}
                        )
                    end)
                end

                return
            end

            if FFlagExpChatRenderHistoricalMessages then
                v1 = a1
                v2 = u32(false)
                local isVisibleInChatWindow = false

                if v1.isHistorical == true then
                    isVisibleInChatWindow = v1.isVisibleInChatWindow

                    if isVisibleInChatWindow then
                        isVisibleInChatWindow = false
                        v3 = #v2

                        if u1.messageLimit <= v3 then
                            v4 = v2[1]
                            v5 = if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18
                            v6 = v5 and v5[v4]
                            v3 = false

                            if v6 ~= nil then
                                v3 = v6.isHistorical == true
                            end

                            isVisibleInChatWindow = not v3
                        end
                    end
                end

                if isVisibleInChatWindow then
                    return
                end
            end

            local userId_3 = a1.userId
            local partOrModel = a1.partOrModel

            if not userId_3 and partOrModel then
                userId_3 = u63(false)[partOrModel]

                if not userId_3 then
                    userId_3 = HttpService:GenerateGUID(false)
                    u60(function(a1) -- Line: 681; upvalues: Dictionary (upval), userId_3 (ref), partOrModel (val)
                        return Dictionary.join(
                            a1,
                            {[userId_3] = partOrModel}
                        )
                    end)

                    u64(function(a1) -- Line: 688; upvalues: Dictionary (upval), partOrModel (val), userId_3 (ref)
                        return Dictionary.join(
                            a1,
                            {[partOrModel] = userId_3}
                        )
                    end)
                end
            end

            local u153 = if userId_3 == a1.userId then
                a1
            else
                Dictionary.join(
                    a1,
                    {userId = userId_3}
                )
            local channelNameOverride = nil

            if not GetFFlagTextChatEnableUniverseChatTabs() then
                if u153.textChannel then
                    channelNameOverride = if u153.textChannel.Name == "RBXSystem" then
                        "RBXGeneral"
                    else
                        if not GetFFlagTextChatEnableUniverseChatTabs() then
                            u153.textChannel.Name
                        else
                            if u67(false) then u153.textChannel.Name else "RBXGeneral"
                end
            elseif u153.channelNameOverride then
                channelNameOverride = u153.channelNameOverride
            elseif u153.textChannel then
                channelNameOverride = if u153.textChannel.Name == "RBXSystem" then
                    "RBXGeneral"
                else
                    if not GetFFlagTextChatEnableUniverseChatTabs() then
                        u153.textChannel.Name
                    else
                        if u67(false) then u153.textChannel.Name else "RBXGeneral"
            end

            if u153.isVisibleInChatWindow then
                v4 = u32(false)
                v5 = channelNameOverride and u36(false)[channelNameOverride] or {}
                v6 = #v4

                if u1.messageLimit <= v6 then
                    local u191 = v4[1]
                    local u206 = v7

                    if u206 then
                        u206 = v7[u191]
                    end

                    if u206 then
                        if not FFlagExpChatMessagesStoreKeepInByMessageId then
                            if not FFlagExpChatMessagesStoreUseProxy then
                                u13(function(a1) -- Line: 300; upvalues: Dictionary (upval), u191 (val)
                                    return Dictionary.removeKey(a1, u191)
                                end)
                            else
                                u18[u191] = nil
                            end
                        end

                        if u206.userId then
                            local userId_4 = u206.userId

                            local function u219(a1)
                                -- Line: 735
                                -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), List (upval), u191 (val)
                                -- upvalues: u59 (upval), u206 (val), u64 (upval), Dictionary (upval), u60 (upval)
                                if not a1 then
                                    return nil
                                end

                                local v1 = if not FFlagExpChatMessagesStoreMemoryCleanup then
                                    List.filter(
                                        a1,
                                        function(a1) -- Line: 745; upvalues: u191 (upval)
                                            return a1.messageId ~= u191
                                        end
                                    )
                                else
                                    List.filter(
                                        a1,
                                        function(a1) -- Line: 741; upvalues: u191 (upval)
                                            return a1 ~= u191
                                        end
                                    )

                                if #v1 ~= 0 then
                                    return v1
                                end

                                local v2 = u59(false)

                                if v2[u206.userId] then
                                    local u26 = v2[u206.userId]
                                    u64(function(a1) -- Line: 756; upvalues: Dictionary (upval), u26 (val)
                                        return Dictionary.removeKey(a1, u26)
                                    end)

                                    u60(function(a1) -- Line: 760; upvalues: Dictionary (upval), u206 (upval)
                                        return Dictionary.removeKey(a1, u206.userId)
                                    end)
                                end

                                return nil
                            end

                            if not FFlagExpChatMessagesStoreUseProxy then
                                u23(function(a1)
                                    -- Line: 384
                                    -- upvalues: u219 (val), userId_4 (val), Dictionary (upval)
                                    local v1 = u219(a1[userId_4])

                                    if v1 == nil then
                                        return Dictionary.removeKey(a1, userId_4)
                                    end

                                    return Dictionary.join(
                                        a1,
                                        {[userId_4] = v1}
                                    )
                                end)
                            else
                                local v9 = u219(u28[userId_4])
                                u28[userId_4] = v9
                            end
                        end

                        u33(function(a1) -- Line: 772; upvalues: List (upval)
                            return List.removeIndex(a1, 1)
                        end)

                        if FFlagExpChatMessagesStoreMemoryCleanup then
                            u89[u191] = nil
                        end
                    end
                end

                if channelNameOverride then
                    v6 = #v5

                    if u1.messageLimit <= v6 then
                        local u250 = v5[1]

                        if u250 then
                            u37(function(a1)
                                -- Line: 786
                                -- upvalues: channelNameOverride (ref), List (upval), Dictionary (upval)
                                return Dictionary.join(
                                    a1,
                                    {
                                        [channelNameOverride] = List.removeIndex(
                                            a1[channelNameOverride] or {},
                                            1
                                        ),
                                    }
                                )
                            end)

                            if v7 and v7[u250] then
                                if not FFlagExpChatMessagesStoreUseProxy then
                                    u13(function(a1) -- Line: 300; upvalues: Dictionary (upval), u250 (val)
                                        return Dictionary.removeKey(a1, u250)
                                    end)
                                else
                                    u18[u250] = nil
                                end
                            end

                            if FFlagExpChatMessagesStoreMemoryCleanup then
                                u89[u250] = nil
                            end
                        end
                    end
                end
            end

            writeByMessageId(u153.messageId, u153)

            if u153.userId then
                local userId_5 = u153.userId

                local function u282(a1)
                    -- Line: 808
                    -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), u153 (val), List (upval)
                    local v1 = a1 or {}
                    local v2 = false

                    if not FFlagExpChatMessagesStoreMemoryCleanup then
                        for i, v in ipairs(v1) do
                            if v.messageId == u153.messageId then
                                v2 = true
                                break
                            end
                        end
                    else
                        for i2, i3 in ipairs(v1) do
                            if i3 == u153.messageId then
                                if false then
                                    return List.append(v1, if not FFlagExpChatMessagesStoreMemoryCleanup then u153 else u153.messageId)
                                end

                                return v1
                            end
                        end
                    end

                    if not v2 then
                        return List.append(v1, if not FFlagExpChatMessagesStoreMemoryCleanup then u153 else u153.messageId)
                    end

                    return v1
                end

                if not FFlagExpChatMessagesStoreUseProxy then
                    u23(function(a1) -- Line: 384; upvalues: u282 (val), userId_5 (val), Dictionary (upval)
                        local v1 = u282(a1[userId_5])

                        if v1 == nil then
                            return Dictionary.removeKey(a1, userId_5)
                        end

                        return Dictionary.join(
                            a1,
                            {[userId_5] = v1}
                        )
                    end)
                else
                    v6 = u282(u28[userId_5])
                    u28[userId_5] = v6
                end
            end

            local u292 = false

            if u153.isVisibleInChatWindow then
                u33(function(a1)
                    -- Line: 842
                    -- upvalues: insertWindowMessageIdInOrder (upval), u153 (val), u292 (ref)
                    -- upvalues: FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval)
                    local v1 = insertWindowMessageIdInOrder(a1, u153.messageId, u153.isHistorical)
                    u292 = u292 or v1[#v1] ~= u153.messageId

                    if not FFlagExpChatMessageHistoryExperiment then
                        return v1
                    end

                    local v2 = capHistoricalPrefix(v1, u153)
                    u292 = u292 or #v2 < #v1

                    return v2
                end)

                if channelNameOverride then
                    u37(function(a1)
                        -- Line: 856
                        -- upvalues: channelNameOverride (ref), insertWindowMessageIdInOrder (upval), u153 (val)
                        -- upvalues: u292 (ref), FFlagExpChatMessageHistoryExperiment (upval)
                        -- upvalues: capHistoricalPrefix (upval), Dictionary (upval)
                        local v1 = a1[channelNameOverride] or {}
                        local v2 = insertWindowMessageIdInOrder(v1, u153.messageId, u153.isHistorical)
                        u292 = u292 or v2[#v2] ~= u153.messageId

                        if FFlagExpChatMessageHistoryExperiment then
                            v2 = capHistoricalPrefix(v2, u153)
                        end

                        return Dictionary.join(
                            a1,
                            {[channelNameOverride] = v2}
                        )
                    end)
                end

                if FFlagExpChatEnableV2ChatWindow then
                    v5 = u83(false)
                    v6 = true

                    if v5 ~= nil then
                        v6 = channelNameOverride == v5
                    end

                    if v6 then
                        local messageId_3 = u153.messageId

                        if u292 then
                            if not u87 then
                                repopulateMessageComponents()
                            else
                                u88 = true
                            end
                        elseif not u88 then
                            updateNextMessageComponent(messageId_3)
                        elseif not u87 then
                            repopulateMessageComponents()
                        else
                            u88 = true
                        end
                    end
                end
            end
        end

        if FFlagExpChatMessagesStoreBatch then
            SignalsExperimental.batch(v1)
            return
        end

        v1()
    end

    local u188 = {}

    local function getUserMessageCache(a1)
        -- Line: 916
        -- upvalues: u188 (val), FFlagExpChatMessagesStoreMemoryCleanup (upval), createComputed (upval)
        -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u28 (val), u22 (val), u18 (val), u12 (val), u47 (val)
        -- upvalues: Set (upval)
        -- types: a1: string
        local u3 = tostring(a1)

        if not u188[u3] then
            local v1
            u188[u3] = {}

            if not FFlagExpChatMessagesStoreMemoryCleanup then
                v1 = u188[u3]
                v1.messages = createComputed(function(a1)
                    -- Line: 922
                    -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u28 (upval), u22 (upval), u3 (val)
                    local v1 = if not FFlagExpChatMessagesStoreUseProxy then u22(a1) else u28(a1)
                    return v1[u3] or {}
                end)
            end

            if not FFlagExpChatMessagesStoreMemoryCleanup then
                v1 = u188[u3]
                v1.bubbleMessages = createComputed(function(a1)
                    -- Line: 947
                    -- upvalues: u188 (upval), u3 (val), u47 (upval), Set (upval)
                    local v1
                    local v2 = u188[u3].messages(a1)
                    local v3 = u47(a1)
                    local v4 = {}

                    for i, v in ipairs(v2) do
                        v1 = v.userId and Set.has(v3, v.userId) or false

                        if v.isVisibleInBubbleChat and not v1 then
                            table.insert(v4, v)
                        end
                    end

                    return v4
                end)
            else
                v1 = u188[u3]
                v1.bubbleMessages = createComputed(function(a1)
                    -- Line: 929
                    -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u28 (upval), u22 (upval), u3 (val)
                    -- upvalues: u18 (upval), u12 (upval), u47 (upval), Set (upval)
                    local v1, v2
                    local v3 = if not FFlagExpChatMessagesStoreUseProxy then u22(a1) else u28(a1)
                    local v4 = v3[u3] or {}
                    local v5 = if not FFlagExpChatMessagesStoreUseProxy then u12(a1) else u18(a1)
                    local v6 = u47(a1)
                    local v7 = {}

                    for i, v in ipairs(v4) do
                        v1 = v5[v]

                        if v1 then
                            v2 = v1.userId and Set.has(v6, v1.userId) or false

                            if v1.isVisibleInBubbleChat and not v2 then
                                table.insert(v7, v1)
                            end
                        end
                    end

                    return v7
                end)
            end

            if not FFlagExpChatMessagesStoreMemoryCleanup then
                v1 = u188[u3]
                v1.lastMessage = createComputed(function(a1) -- Line: 962; upvalues: u188 (upval), u3 (val)
                    local v1 = u188[u3].messages(a1)

                    if #v1 > 0 then
                        return v1[#v1]
                    end

                    return nil
                end)
            end
        end

        return u188[u3]
    end

    local function createMessagesArraySignal()
        -- Line: 989
        -- upvalues: createComputed (upval), FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u12 (val)
        return createComputed(function(a1)
            -- Line: 990
            -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (upval), u12 (upval)
            local v1 = if not FFlagExpChatMessagesStoreUseProxy then u12(a1) else u18(a1)

            if not v1 then
                return {}
            end

            local v2 = {}

            for i, j in v1 do
                table.insert(v2, j)
            end

            return v2
        end)
    end

    local function formatPrefixForUniverseChatTabs(a1, a2, a3)
        -- Line: 1045
        -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval), computeNameColor (upval), Players (upval)
        -- types: a1: string, a2: string?, a3: userdata
        if GetFFlagTextChatEnableUniverseChatTabs() and a2 and #a1 ~= 0 then
            return (("<font color=\"#%*\">%*</font>"):format((if not a3.TextSource then computeNameColor(if not Players.LocalPlayer then "" else Players.LocalPlayer.Name) else computeNameColor(a3.TextSource.Username)):ToHex(), a1))
        end

        return a1
    end

    local function rebuildMessageWithTranslation(a1, a2)
        -- Line: 1442
        -- upvalues: isBorderlessBubbleChatEnabled (upval), getFFlagExpChatTelemetryEventTrigger (upval)
        -- upvalues: FFlagEnableInExpChatRewrite (upval), FFlagEnableInExpChatSummaryOnLua (upval)
        -- upvalues: FFlagExpChatPresetChatEnabled (upval), FFlagExpChatRenderHistoricalMessages (upval)
        -- types: a1: table, a2: boolean
        return {
            prefixText = a1.prefixText,
            text = a1.text,
            translation = a1.translation,
            useTranslation = a2,
            messageId = a1.messageId,
            status = a1.status,
            timestamp = a1.timestamp,
            bubbleChatReceivedAtMillis = if not isBorderlessBubbleChatEnabled() then nil else a1.bubbleChatReceivedAtMillis,
            isVisibleInBubbleChat = a1.isVisibleInBubbleChat,
            isVisibleInChatWindow = a1.isVisibleInChatWindow,
            partOrModel = a1.partOrModel,
            shouldOverrideBubbleChatSettings = a1.shouldOverrideBubbleChatSettings,
            bubbleChatMessageProperties = a1.bubbleChatMessageProperties,
            chatWindowMessageProperties = a1.chatWindowMessageProperties,
            textChatMessageInstance = if not getFFlagExpChatTelemetryEventTrigger() then nil else a1.textChatMessageInstance,
            userId = a1.userId,
            textChannel = a1.textChannel,
            wasRewritten = if not FFlagEnableInExpChatRewrite then nil else a1.wasRewritten,
            originalText = if not FFlagEnableInExpChatRewrite then nil else a1.originalText,
            chatActionType = if not FFlagEnableInExpChatSummaryOnLua then nil else a1.chatActionType,
            presetId = if not FFlagExpChatPresetChatEnabled then nil else a1.presetId,
            presetChatVersion = if not FFlagExpChatPresetChatEnabled then nil else a1.presetChatVersion,
            isHistorical = if not FFlagExpChatRenderHistoricalMessages then nil else a1.isHistorical,
        }
    end

    function updateNextMessageComponent(a1)
        -- Line: 1624
        -- upvalues: u71 (val), u75 (val), u76 (val), u77 (val), FFlagEnableInExpChatRewrite (upval), u80 (val)
        -- upvalues: FFlagExpChatRenderHistoricalMessages (upval), FFlagExpChatMessagesStoreUseProxy (upval), u18 (val)
        -- upvalues: u12 (val), u79 (ref), u78 (ref)
        -- types: a1: string
        local v1 = u71(false)

        if #v1 == 0 then
            return
        end

        local v2 = u75(false)
        local v3 = v1[v2]

        if not v3 then
            u76(1)
            return
        end

        local v4 = u77[v3]

        if v4 then
            v4.setter(a1)
        end

        local v5 = if not FFlagEnableInExpChatRewrite then 1 else 10
        local v6 = u80[v3]

        if not FFlagExpChatRenderHistoricalMessages then
            u78 = u78 + v5

            if v6 then
                v6.setter(u78)
            end
        else
            local v7 = if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18
            local v8 = v7 and v7[a1]
            local v9 = false

            if v8 ~= nil then
                v9 = v8.isHistorical == true
            end

            if not v9 then
                u78 = u78 + v5

                if v6 then
                    v6.setter(u78)
                end
            else
                u79 = u79 + v5

                if v6 then
                    v6.setter(u79 + -1000000)
                end
            end
        end

        u76(v2 % #v1 + 1)
    end

    function repopulateMessageComponents()
        -- Line: 1668
        -- upvalues: u83 (val), u36 (val), u32 (val), u76 (val), u78 (ref), u79 (ref), updateNextMessageComponent (ref)
        -- upvalues: u71 (val), u75 (val), u77 (val), FFlagExpChatMessagesStoreBatch (upval)
        -- upvalues: SignalsExperimental (upval)
        local function doRepopulate()
            -- Line: 1669
            -- upvalues: u83 (upval), u36 (upval), u32 (upval), u76 (upval), u78 (upval), u79 (upval)
            -- upvalues: updateNextMessageComponent (upval), u71 (upval), u75 (upval), u77 (upval)
            local v1 = u83(false)
            local v2 = if not v1 then u32(false) else u36(false)[v1] or {}

            u76(1)

            u78 = 0
            u79 = 0

            for i, v in ipairs(v2) do
                updateNextMessageComponent(v)
            end

            local v3 = u71(false)

            if #v2 < #v3 then
                local v4, v5
                local v6 = u75(false)
                local v7 = #v3

                for i2 = v6, v7 do
                    v4 = v3[i2]
                    v5 = u77[v4]

                    if v5 then
                        v5.setter(nil)
                    end
                end
            end
        end

        if FFlagExpChatMessagesStoreBatch then
            SignalsExperimental.batch(doRepopulate)
            return
        end

        doRepopulate()
    end

    return {
        getByMessageId = if not FFlagExpChatMessagesStoreUseProxy then u12 else u18,
        getMessages = if not FFlagExpChatMessagesStoreMemoryCleanup then
            createComputed(function(a1)
                -- Line: 990
                -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u12 (val)
                local v1 = if not FFlagExpChatMessagesStoreUseProxy then u12(a1) else u18(a1)

                if not v1 then
                    return {}
                end

                local v2 = {}

                for i, j in v1 do
                    table.insert(v2, j)
                end

                return v2
            end)
        else
            nil,
        getMessagesBySenderId = if not FFlagExpChatMessagesStoreUseProxy then u22 else u28,
        getWindowMessagesInOrder = u32,
        getWindowMessagesInOrderByTabId = u36,
        getHistoricalWindowMessageCount = v4,
        getHistoricalWindowUnreadCount = v5,
        getMutedUserIds = u47,
        getCanLocalUserChat = u51,
        getIsBubbleChatEnabled = u55,
        getMockUserIdToPartOrModel = u59,
        getPartOrModelToMockUserId = u63,
        getMessage = function(a1)
            -- Line: 897
            -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u12 (val), u89 (val)
            -- upvalues: createComputed (upval)
            -- types: a1: string
            if FFlagExpChatMessagesStoreUseProxy then
                return function(a1_2)
                    -- Line: 899
                    -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (upval), u12 (upval), a1 (val)
                    local v1 = if not FFlagExpChatMessagesStoreUseProxy then u12(a1_2) else u18(a1_2)
                    return v1[a1]
                end
            end

            if not u89[a1] then
                u89[a1] = (createComputed(function(a1_2) -- Line: 905; upvalues: u12 (upval), a1 (val)
                    local v1 = u12(a1_2)

                    if v1 and v1[a1] then
                        return v1[a1]
                    end

                    return nil
                end))
            end

            return u89[a1]
        end,
        getUserMessages = if not FFlagExpChatMessagesStoreMemoryCleanup then
            function(a1) -- Line: 974; upvalues: getUserMessageCache (val); types: a1: string
                return getUserMessageCache(a1).messages
            end
        else
            nil,
        getUserBubbleMessages = function(a1) -- Line: 979; upvalues: getUserMessageCache (val); types: a1: string
            return getUserMessageCache(a1).bubbleMessages
        end,
        getUserLastMessage = if not FFlagExpChatMessagesStoreMemoryCleanup then
            function(a1) -- Line: 984; upvalues: getUserMessageCache (val); types: a1: string
                return getUserMessageCache(a1).lastMessage
            end
        else
            nil,
        registerMessageComponent = function(a1)
            -- Line: 1537
            -- upvalues: u77 (val), createSignal (upval), u80 (val), u72 (val), List (upval)
            -- types: a1: string
            if not u77[a1] then
                local v1, v2 = createSignal(nil)
                u77[a1] = {getter = v1, setter = v2}
                local v3, v4 = createSignal(0)
                u80[a1] = {getter = v3, setter = v4}

                u72(function(a1_2) -- Line: 1552; upvalues: List (upval), a1 (val)
                    return List.append(a1_2, a1)
                end)
            end

            return u77[a1].getter
        end,
        unregisterMessageComponent = function(a1)
            -- Line: 1561
            -- upvalues: u71 (val), u77 (val), u80 (val), u72 (val), List (upval), u75 (val), u76 (val)
            -- upvalues: FFlagExpChatMessagesStoreBatch (upval), SignalsExperimental (upval)
            -- types: a1: string
            local v1 = u71(false)
            local u4 = nil

            for i, v in ipairs(v1) do
                if v == a1 then
                    u4 = i
                    break
                end
            end

            if u77[a1] then
                u77[a1] = nil
            end

            if u80[a1] then
                u80[a1] = nil
            end

            if u4 then
                local function doUnregister()
                    -- Line: 1584
                    -- upvalues: u72 (upval), List (upval), a1 (val), u71 (upval), u75 (upval), u76 (upval), u4 (ref)
                    u72(function(a1_2) -- Line: 1585; upvalues: List (upval), a1 (upval)
                        return List.filter(
                            a1_2,
                            function(a1_2) -- Line: 1586; upvalues: a1 (upval)
                                return a1_2 ~= a1
                            end
                        )
                    end)

                    local v1 = u71(false)
                    local v2 = u75(false)

                    if #v1 == 0 then
                        u76(1)
                        return
                    end

                    if u4 < v2 then
                        u76(v2 - 1)
                        return
                    end

                    if #v1 < v2 then
                        u76(1)
                    end
                end

                if not FFlagExpChatMessagesStoreBatch then
                    doUnregister()
                else
                    SignalsExperimental.batch(doUnregister)
                end
            end
        end,
        repopulateMessageComponents = repopulateMessageComponents,
        getMessageComponentSignal = function(a1) -- Line: 1612; upvalues: u77 (val); types: a1: string
            local v1 = u77[a1]

            if v1 then
                return v1.getter
            end

            return nil
        end,
        getLayoutOrderSignal = function(a1) -- Line: 1618; upvalues: u80 (val); types: a1: string
            local v1 = u80[a1]

            if v1 then
                return v1.getter
            end

            return nil
        end,
        updateNextMessageComponent = updateNextMessageComponent,
        getMessageComponentRingBuffer = u71,
        getNextMessageComponentPointer = u75,
        setActiveChannelFilter = v3,
        getActiveChannelFilter = u83,
        setCanLocalUserChat = v1,
        muteUser = function(a1) -- Line: 1354; upvalues: u41 (val), Set (upval); types: a1: string
            u41(function(a1_2) -- Line: 1355; upvalues: Set (upval), a1 (val)
                if not a1_2 then
                    return {}
                end

                return (Set.add(a1_2, a1))
            end)
        end,
        unmuteUser = function(a1) -- Line: 1364; upvalues: u41 (val), Set (upval); types: a1: string
            u41(function(a1_2) -- Line: 1365; upvalues: Set (upval), a1 (val)
                if not a1_2 then
                    return {}
                end

                return (Set.subtract(a1_2, a1))
            end)
        end,
        handlePlayerRemoved = function(a1)
            -- Line: 1309
            -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u28 (val), u23 (val), Dictionary (upval)
            -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), u188 (val), u41 (val), Set (upval), u22 (val)
            -- upvalues: u59 (val), u64 (val), u60 (val), FFlagExpChatMessagesStoreBatch (upval)
            -- upvalues: SignalsExperimental (upval)
            -- types: a1: string
            local u3 = tostring(a1)

            if FFlagExpChatMessagesStoreBatch then
                SignalsExperimental.batch(function()
                    -- Line: 1312
                    -- upvalues: u3 (val), FFlagExpChatMessagesStoreUseProxy (upval), u28 (upval), u23 (upval)
                    -- upvalues: Dictionary (upval), FFlagExpChatMessagesStoreMemoryCleanup (upval), u188 (upval)
                    -- upvalues: u41 (upval), Set (upval), u22 (upval), u59 (upval), u64 (upval), u60 (upval)
                    local u0 = u3

                    if not FFlagExpChatMessagesStoreUseProxy then
                        u23(function(a1) -- Line: 373; upvalues: Dictionary (upval), u0 (val)
                            return Dictionary.removeKey(a1, u0)
                        end)
                    else
                        u28[u0] = nil
                    end

                    if FFlagExpChatMessagesStoreMemoryCleanup then
                        u188[u3] = nil
                    end

                    u41(function(a1)
                        -- Line: 1320
                        -- upvalues: Set (upval), u3 (upval), FFlagExpChatMessagesStoreUseProxy (upval), u28 (upval)
                        -- upvalues: u22 (upval), u59 (upval), u64 (upval), Dictionary (upval), u60 (upval)
                        if not a1 then
                            return {}
                        end

                        local v1 = not Set.has(a1, u3)
                        local v2 = (if not FFlagExpChatMessagesStoreUseProxy then u22(false) else u28)[u3]
                            or {}

                        if #v2 == 0 and v1 then
                            return a1
                        end

                        local v3 = u59(false)

                        if v3[u3] then
                            local u29 = v3[u3]
                            u64(function(a1) -- Line: 1338; upvalues: Dictionary (upval), u29 (val)
                                return Dictionary.removeKey(a1, u29)
                            end)

                            u60(function(a1) -- Line: 1342; upvalues: Dictionary (upval), u3 (upval)
                                return Dictionary.removeKey(a1, u3)
                            end)
                        end

                        return Set.subtract(a1, u3)
                    end)
                end)
                return
            end

            if not FFlagExpChatMessagesStoreUseProxy then
                u23(function(a1) -- Line: 373; upvalues: Dictionary (upval), u3 (val)
                    return Dictionary.removeKey(a1, u3)
                end)
            else
                u28[u3] = nil
            end

            if FFlagExpChatMessagesStoreMemoryCleanup then
                u188[u3] = nil
            end

            u41(function(a1)
                -- Line: 1320
                -- upvalues: Set (upval), u3 (val), FFlagExpChatMessagesStoreUseProxy (upval), u28 (upval), u22 (upval)
                -- upvalues: u59 (upval), u64 (upval), Dictionary (upval), u60 (upval)
                if not a1 then
                    return {}
                end

                local v1 = not Set.has(a1, u3)
                local v2 = (if not FFlagExpChatMessagesStoreUseProxy then u22(false) else u28)[u3] or {}

                if #v2 == 0 and v1 then
                    return a1
                end

                local v3 = u59(false)

                if v3[u3] then
                    local u29 = v3[u3]
                    u64(function(a1) -- Line: 1338; upvalues: Dictionary (upval), u29 (val)
                        return Dictionary.removeKey(a1, u29)
                    end)

                    u60(function(a1) -- Line: 1342; upvalues: Dictionary (upval), u3 (upval)
                        return Dictionary.removeKey(a1, u3)
                    end)
                end

                return Set.subtract(a1, u3)
            end)
        end,
        clearWindowMessages = function()
            -- Line: 1374
            -- upvalues: forEachByMessageId (val), Dictionary (upval), u33 (val), u37 (val)
            -- upvalues: FFlagExpChatEnableV2ChatWindow (upval), u76 (val), u78 (ref), u79 (ref), u71 (val), u77 (val)
            -- upvalues: FFlagExpChatMessagesStoreBatch (upval), SignalsExperimental (upval)
            local function doClearWindowMessages()
                -- Line: 1375
                -- upvalues: forEachByMessageId (upval), Dictionary (upval), u33 (upval), u37 (upval)
                -- upvalues: FFlagExpChatEnableV2ChatWindow (upval), u76 (upval), u78 (upval), u79 (upval), u71 (upval)
                -- upvalues: u77 (upval)
                forEachByMessageId(function(a1, a2) -- Line: 1376; upvalues: Dictionary (upval)
                    return Dictionary.join(
                        a2,
                        {isVisibleInChatWindow = false}
                    )
                end)

                u33(function(a1) -- Line: 1381
                    return {}
                end)

                u37(function(a1) -- Line: 1386
                    return {}
                end)

                if FFlagExpChatEnableV2ChatWindow then
                    local v1
                    u76(1)

                    u78 = 0
                    u79 = 0

                    for i, v in ipairs((u71(false))) do
                        v1 = u77[v]

                        if v1 then
                            v1.setter(nil)
                        end
                    end
                end
            end

            if FFlagExpChatMessagesStoreBatch then
                SignalsExperimental.batch(doClearWindowMessages)
                return
            end

            doClearWindowMessages()
        end,
        toggleGlobalTranslation = function(a1)
            -- Line: 1476
            -- upvalues: forEachByMessageId (val), rebuildMessageWithTranslation (val)
            -- upvalues: FFlagExpChatMessagesStoreBatch (upval), SignalsExperimental (upval)
            -- types: a1: boolean
            if FFlagExpChatMessagesStoreBatch then
                SignalsExperimental.batch(function()
                    -- Line: 1477
                    -- upvalues: forEachByMessageId (upval), rebuildMessageWithTranslation (upval), a1 (val)
                    forEachByMessageId(function(a1_2, a2)
                        -- Line: 1478
                        -- upvalues: rebuildMessageWithTranslation (upval), a1 (upval)
                        return (rebuildMessageWithTranslation(a2, a1))
                    end)
                end)
                return
            end

            forEachByMessageId(function(a1_2, a2)
                -- Line: 1478
                -- upvalues: rebuildMessageWithTranslation (upval), a1 (val)
                return (rebuildMessageWithTranslation(a2, a1))
            end)
        end,
        toggleMessageTranslation = function(a1, a2)
            -- Line: 1486
            -- upvalues: rebuildMessageWithTranslation (val), FFlagExpChatMessagesStoreUseProxy (upval), u18 (val)
            -- upvalues: u13 (val), Dictionary (upval)
            -- types: a1: boolean, a2: string
            local function u2(a1_2) -- Line: 1487; upvalues: rebuildMessageWithTranslation (upval), a1 (val)
                return (rebuildMessageWithTranslation(a1_2, a1))
            end

            if not FFlagExpChatMessagesStoreUseProxy then
                u13(function(a1) -- Line: 317; upvalues: a2 (val), u2 (val), Dictionary (upval)
                    if a1 and a1[a2] then
                        local v1 = u2(a1[a2])

                        if v1 then
                            return Dictionary.join(
                                a1,
                                {[a2] = v1}
                            )
                        end

                        return a1
                    end

                    return a1 or {}
                end)
                return
            end

            local v1 = u18[a2]

            if v1 then
                local v2 = rebuildMessageWithTranslation(v1, a1)

                if v2 then
                    u18[a2] = v2
                end
            end
        end,
        handleIncomingOrOutgoingMessage = function(a1, a2, a3, a4, a5)
            -- Line: 1068
            -- upvalues: FFlagEnableInExpChatRewrite (upval), getTextAndTranslation (upval)
            -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (upval), isWhiteSpaceOnly (upval)
            -- upvalues: FFlagExpChatFixLocalUserVerifiedBadge (upval), Players (upval)
            -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u12 (val), u51 (val)
            -- upvalues: FFlagExpChatPresetChatEnabled (upval), u47 (val), Set (upval)
            -- upvalues: FFlagExpChatUseChatConfigStore (upval), GetChatConfigurationStore (upval)
            -- upvalues: ExpChatShared (upval), u55 (val), FFlagEnableInExpChatSummaryOnLua (upval)
            -- upvalues: FFlagExpChatDisableUniverseBubbleChat (upval), GetFFlagTextChatEnableUniverseChatTabs (upval)
            -- upvalues: FFlagExpChatGlobalTabDefault (upval), isGlobalBubbleChatEnabled (upval)
            -- upvalues: shouldRenderTextChannelInDefaultWindow (upval), getTextChannelDisplayMode (upval)
            -- upvalues: formatPrefixForUniverseChatTabs (val), getFFlagExpChatTelemetryEventTrigger (upval)
            -- upvalues: FFlagExpChatMessageHistoryExperiment (upval), ExpChatMessageHistoryExperimentation (upval)
            -- upvalues: isBorderlessBubbleChatEnabled (upval), getServerTimeNowMillis (upval)
            -- upvalues: FFlagExpChatEvictFloodcheckedFromWindowOrder (upval), u33 (val), List (upval)
            -- upvalues: resolveChannelNameForMapOrder (val), u37 (val), Dictionary (upval), u13 (val)
            -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), u28 (val), u23 (val)
            -- upvalues: FFlagExpChatRenderHistoricalMessages (upval), writeByMessageId (val), keepHistoricalFlag (val)
            -- upvalues: u32 (val), u1 (val), u63 (val), HttpService (upval), u60 (val), u64 (val), u67 (val), u36 (val)
            -- upvalues: FFlagExpChatMessagesStoreKeepInByMessageId (upval), u59 (val), u89 (val)
            -- upvalues: insertWindowMessageIdInOrder (val), capHistoricalPrefix (val)
            -- upvalues: FFlagExpChatEnableV2ChatWindow (upval), u83 (val), u88 (ref), updateNextMessageComponent (ref)
            -- upvalues: u87 (ref), repopulateMessageComponents (ref), FFlagExpChatMessagesStoreBatch (upval)
            -- upvalues: SignalsExperimental (upval), ExpChatPresetChatEmojiEffectExperimentation (upval)
            -- upvalues: logPresetChatEmojiEffectExposure (upval)
            -- types: a1: userdata, a2: boolean, a3: string?, a4: boolean?, a5: boolean?
            local TextInternal, TranslationInternal, isBubbleChatEnabled, v1, v2, v3

            if not FFlagEnableInExpChatRewrite then
                TextInternal = if not getFFlagExpChatProtectedChatInternalAPIs() then
                    a1.Text
                else
                    a1.TextInternal
                TranslationInternal = if not getFFlagExpChatProtectedChatInternalAPIs() then
                    a1.Translation
                else
                    a1.TranslationInternal
            else
                local v4
                v3, v4 = getTextAndTranslation(a1)
                TextInternal = v3
                TranslationInternal = v4
            end

            if isWhiteSpaceOnly(TextInternal)
                and a1.Status ~= Enum.TextChatMessageStatus.Floodchecked
                and a1.Status ~= Enum.TextChatMessageStatus.MessageTooLong then
                return
            end

            v3 = if a1.TextSource then
                tostring(a1.TextSource.UserId)
            else
                if not FFlagExpChatFixLocalUserVerifiedBadge
                    or not a2 or not Players.LocalPlayer then
                    nil
                else
                    tostring(Players.LocalPlayer.UserId)

            if not (if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18) then
                return
            end

            local v5 = u51(false)

            if v3 == nil then
                v1 = true
            elseif v5 then
                v2 = true

                if a1.Status ~= Enum.TextChatMessageStatus.Success then
                    v2 = a1.Status == Enum.TextChatMessageStatus.Sending
                end

                v1 = v2
            elseif not FFlagExpChatPresetChatEnabled then
                v1 = false
            elseif (a1.PresetId or "") ~= "" then
                v2 = true

                if a1.Status ~= Enum.TextChatMessageStatus.Success then
                    v2 = a1.Status == Enum.TextChatMessageStatus.Sending
                end

                v1 = v2
            else
                v1 = false
            end

            v2 = if not v3 or not u47(false) then false else Set.has(u47(false), v3)
            v1 = v1 and not v2
            local v6 = false

            if not FFlagExpChatUseChatConfigStore then
                local context = ExpChatShared.context and ExpChatShared.context.store
                isBubbleChatEnabled = if not context then
                    u55(false)
                else
                    context:getState().Messages.isBubbleChatEnabled
            else
                isBubbleChatEnabled = GetChatConfigurationStore(false).getIsBubbleChatEnabled(false)
            end

            if isBubbleChatEnabled and v1 then
                if not FFlagEnableInExpChatSummaryOnLua or v3 ~= nil then
                    if a1.Status == Enum.TextChatMessageStatus.Success
                        or a1.Status == Enum.TextChatMessageStatus.Sending then
                        v6 = true
                    end
                end
            end

            if FFlagExpChatDisableUniverseBubbleChat
                and GetFFlagTextChatEnableUniverseChatTabs()
                and a4 == true then
                if not FFlagExpChatGlobalTabDefault or not isGlobalBubbleChatEnabled() then
                    v6 = false
                end
            end

            if a1.Status ~= Enum.TextChatMessageStatus.Success
                and a1.Status ~= Enum.TextChatMessageStatus.Sending then
                v1 = false
                v6 = false
            end

            if a5 then
                v6 = false
            end

            if not a4
                and a3 == nil
                and not shouldRenderTextChannelInDefaultWindow(a1.TextChannel, getTextChannelDisplayMode()) then
                v1 = false
            end

            local u257 = {
                shouldOverrideBubbleChatSettings = false,
                userId = v3,
                prefixText = formatPrefixForUniverseChatTabs(if not getFFlagExpChatProtectedChatInternalAPIs() then a1.PrefixText else a1.PrefixTextInternal, a3, a1),
                text = TextInternal,
                translation = TranslationInternal,
            }
            local v7 = getChatTranslationEnabled() and TranslationInternal ~= nil
            u257.useTranslation = v7
            u257.messageId = a1.MessageId
            u257.status = a1.Status
            u257.timestamp = a1.Timestamp
            u257.isVisibleInBubbleChat = v6
            u257.isVisibleInChatWindow = v1
            u257.textChannel = a1.TextChannel
            u257.bubbleChatMessageProperties = a1.BubbleChatMessageProperties
            u257.chatWindowMessageProperties = a1.ChatWindowMessageProperties
            u257.textChatMessageInstance = if not getFFlagExpChatTelemetryEventTrigger() then nil else a1
            u257.partOrModel = a1.TextSource and a1.TextSource.Parent or nil
            u257.wasRewritten = if not FFlagEnableInExpChatRewrite then nil else a1.WasRewritten
            u257.originalText = if not FFlagEnableInExpChatRewrite then nil else a1.OriginalText
            u257.isHistorical = a5
            u257.channelNameOverride = if not GetFFlagTextChatEnableUniverseChatTabs() then
                nil
            else
                if not a3 then nil else a3
            u257.chatActionType = if not FFlagEnableInExpChatSummaryOnLua then nil else a1.ChatActionType
            u257.isUniverseChat = a4
            u257.presetId = if not FFlagExpChatPresetChatEnabled then nil else a1.PresetId
            u257.presetChatVersion = if not FFlagExpChatPresetChatEnabled then nil else a1.PresetChatVersion
            v7 = if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18
            local v8 = v7 and v7[u257.messageId] ~= nil

            if a5 and v8 then
                return
            end

            if FFlagExpChatMessageHistoryExperiment and a5 then
                ExpChatMessageHistoryExperimentation.logExposure(u51(false))
            end

            if u257.isVisibleInChatWindow or u257.isVisibleInBubbleChat or v8 then
                local function v9()
                    -- Line: 567
                    -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (upval), u12 (upval)
                    -- upvalues: isBorderlessBubbleChatEnabled (upval), u257 (val), getServerTimeNowMillis (upval)
                    -- upvalues: FFlagExpChatEvictFloodcheckedFromWindowOrder (upval), u33 (upval), List (upval)
                    -- upvalues: resolveChannelNameForMapOrder (upval), u37 (upval), Dictionary (upval), u13 (upval)
                    -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), u28 (upval), u23 (upval)
                    -- upvalues: FFlagExpChatRenderHistoricalMessages (upval), writeByMessageId (upval)
                    -- upvalues: keepHistoricalFlag (upval), u32 (upval), u1 (upval), u63 (upval), HttpService (upval)
                    -- upvalues: u60 (upval), u64 (upval), GetFFlagTextChatEnableUniverseChatTabs (upval), u67 (upval)
                    -- upvalues: u36 (upval), FFlagExpChatMessagesStoreKeepInByMessageId (upval), u59 (upval)
                    -- upvalues: u89 (upval), insertWindowMessageIdInOrder (upval)
                    -- upvalues: FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval)
                    -- upvalues: FFlagExpChatEnableV2ChatWindow (upval), u83 (upval), u88 (upval)
                    -- upvalues: updateNextMessageComponent (upval), u87 (upval), repopulateMessageComponents (upval)
                    local v1, v2, v3, v4, v5, v6
                    local v7 = if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18

                    if isBorderlessBubbleChatEnabled() then
                        local v8 = v7 and v7[u257.messageId]
                        v1 = u257
                        local bubbleChatReceivedAtMillis = v8 and v8.bubbleChatReceivedAtMillis
                            or getServerTimeNowMillis()
                        v1.bubbleChatReceivedAtMillis = bubbleChatReceivedAtMillis
                    end

                    if v7 and v7[u257.messageId] then
                        local u85, userId_2

                        if not FFlagExpChatEvictFloodcheckedFromWindowOrder then
                            if not FFlagExpChatRenderHistoricalMessages then
                                writeByMessageId(u257.messageId, u257)
                            else
                                writeByMessageId(u257.messageId, keepHistoricalFlag(u257))
                            end

                            if not FFlagExpChatMessagesStoreMemoryCleanup and u257.userId then
                                userId_2 = u257.userId

                                function u85(a1) -- Line: 642; upvalues: u257 (upval), List (upval)
                                    if not a1 then
                                        return nil
                                    end

                                    local v1 = nil

                                    for i, v in ipairs(a1) do
                                        if v.messageId == u257.messageId then
                                            v1 = i
                                            break
                                        end
                                    end

                                    if v1 then
                                        return List.set(a1, v1, u257)
                                    end

                                    return a1
                                end

                                if FFlagExpChatMessagesStoreUseProxy then
                                    v2 = u85(u28[userId_2])
                                    u28[userId_2] = v2

                                    return
                                end

                                u23(function(a1) -- Line: 384; upvalues: u85 (val), userId_2 (val), Dictionary (upval)
                                    local v1 = u85(a1[userId_2])

                                    if v1 == nil then
                                        return Dictionary.removeKey(a1, userId_2)
                                    end

                                    return Dictionary.join(
                                        a1,
                                        {[userId_2] = v1}
                                    )
                                end)
                            end

                            return
                        end

                        if u257.status ~= Enum.TextChatMessageStatus.Floodchecked
                            and u257.status ~= Enum.TextChatMessageStatus.MessageTooLong then
                            if not FFlagExpChatRenderHistoricalMessages then
                                writeByMessageId(u257.messageId, u257)
                            else
                                writeByMessageId(u257.messageId, keepHistoricalFlag(u257))
                            end

                            if not FFlagExpChatMessagesStoreMemoryCleanup and u257.userId then
                                userId_2 = u257.userId

                                function u85(a1) -- Line: 642; upvalues: u257 (upval), List (upval)
                                    if not a1 then
                                        return nil
                                    end

                                    local v1 = nil

                                    for i, v in ipairs(a1) do
                                        if v.messageId == u257.messageId then
                                            v1 = i
                                            break
                                        end
                                    end

                                    if v1 then
                                        return List.set(a1, v1, u257)
                                    end

                                    return a1
                                end

                                if FFlagExpChatMessagesStoreUseProxy then
                                    v2 = u85(u28[userId_2])
                                    u28[userId_2] = v2

                                    return
                                end

                                u23(function(a1) -- Line: 384; upvalues: u85 (val), userId_2 (val), Dictionary (upval)
                                    local v1 = u85(a1[userId_2])

                                    if v1 == nil then
                                        return Dictionary.removeKey(a1, userId_2)
                                    end

                                    return Dictionary.join(
                                        a1,
                                        {[userId_2] = v1}
                                    )
                                end)
                            end

                            return
                        end

                        u33(function(a1) -- Line: 584; upvalues: List (upval), u257 (upval)
                            return List.filter(
                                a1,
                                function(a1) -- Line: 585; upvalues: u257 (upval)
                                    return a1 ~= u257.messageId
                                end
                            )
                        end)

                        local u41 = resolveChannelNameForMapOrder(u257, u257.channelNameOverride)

                        if u41 then
                            u37(function(a1)
                                -- Line: 592
                                -- upvalues: u41 (val), List (upval), u257 (upval), Dictionary (upval)
                                local v1 = a1[u41]

                                if not v1 then
                                    return a1
                                end

                                return Dictionary.join(
                                    a1,
                                    {
                                        [u41] = List.filter(
                                            v1,
                                            function(a1) -- Line: 597; upvalues: u257 (upval)
                                                return a1 ~= u257.messageId
                                            end
                                        ),
                                    }
                                )
                            end)
                        end

                        local messageId = u257.messageId

                        if not FFlagExpChatMessagesStoreUseProxy then
                            u13(function(a1) -- Line: 300; upvalues: Dictionary (upval), messageId (val)
                                return Dictionary.removeKey(a1, messageId)
                            end)
                        else
                            u18[messageId] = nil
                        end

                        if u257.userId then
                            local userId = u257.userId

                            local function u57(a1)
                                -- Line: 609
                                -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), List (upval), u257 (upval)
                                local v1

                                if not a1 then
                                    return nil
                                end

                                if #(if not FFlagExpChatMessagesStoreMemoryCleanup then
                                    List.filter(
                                        a1,
                                        function(a1) -- Line: 619; upvalues: u257 (upval)
                                            return a1.messageId ~= u257.messageId
                                        end
                                    )
                                else
                                    List.filter(
                                        a1,
                                        function(a1) -- Line: 615; upvalues: u257 (upval)
                                            return a1 ~= u257.messageId
                                        end
                                    ))
                                    == 0 then
                                    return nil
                                end

                                return v1
                            end

                            if FFlagExpChatMessagesStoreUseProxy then
                                v3 = u57(u28[userId])
                                u28[userId] = v3

                                return
                            end

                            u23(function(a1) -- Line: 384; upvalues: u57 (val), userId (val), Dictionary (upval)
                                local v1 = u57(a1[userId])

                                if v1 == nil then
                                    return Dictionary.removeKey(a1, userId)
                                end

                                return Dictionary.join(
                                    a1,
                                    {[userId] = v1}
                                )
                            end)
                        end

                        return
                    end

                    if FFlagExpChatRenderHistoricalMessages then
                        v1 = u257
                        v2 = u32(false)
                        local isVisibleInChatWindow = false

                        if v1.isHistorical == true then
                            isVisibleInChatWindow = v1.isVisibleInChatWindow

                            if isVisibleInChatWindow then
                                isVisibleInChatWindow = false
                                v3 = #v2

                                if u1.messageLimit <= v3 then
                                    v4 = v2[1]
                                    v5 = if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18
                                    v6 = v5 and v5[v4]
                                    v3 = false

                                    if v6 ~= nil then
                                        v3 = v6.isHistorical == true
                                    end

                                    isVisibleInChatWindow = not v3
                                end
                            end
                        end

                        if isVisibleInChatWindow then
                            return
                        end
                    end

                    local userId_3 = u257.userId
                    local partOrModel = u257.partOrModel

                    if not userId_3 and partOrModel then
                        userId_3 = u63(false)[partOrModel]

                        if not userId_3 then
                            userId_3 = HttpService:GenerateGUID(false)
                            u60(function(a1)
                                -- Line: 681
                                -- upvalues: Dictionary (upval), userId_3 (ref), partOrModel (val)
                                return Dictionary.join(
                                    a1,
                                    {[userId_3] = partOrModel}
                                )
                            end)

                            u64(function(a1)
                                -- Line: 688
                                -- upvalues: Dictionary (upval), partOrModel (val), userId_3 (ref)
                                return Dictionary.join(
                                    a1,
                                    {[partOrModel] = userId_3}
                                )
                            end)
                        end
                    end

                    local u153 = if userId_3 == u257.userId then
                        u257
                    else
                        Dictionary.join(
                            u257,
                            {userId = userId_3}
                        )
                    local channelNameOverride = nil

                    if not GetFFlagTextChatEnableUniverseChatTabs() then
                        if u153.textChannel then
                            channelNameOverride = if u153.textChannel.Name == "RBXSystem" then
                                "RBXGeneral"
                            else
                                if not GetFFlagTextChatEnableUniverseChatTabs() then
                                    u153.textChannel.Name
                                else
                                    if u67(false) then u153.textChannel.Name else "RBXGeneral"
                        end
                    elseif u153.channelNameOverride then
                        channelNameOverride = u153.channelNameOverride
                    elseif u153.textChannel then
                        channelNameOverride = if u153.textChannel.Name == "RBXSystem" then
                            "RBXGeneral"
                        else
                            if not GetFFlagTextChatEnableUniverseChatTabs() then
                                u153.textChannel.Name
                            else
                                if u67(false) then u153.textChannel.Name else "RBXGeneral"
                    end

                    if u153.isVisibleInChatWindow then
                        v4 = u32(false)
                        v5 = channelNameOverride and u36(false)[channelNameOverride] or {}
                        v6 = #v4

                        if u1.messageLimit <= v6 then
                            local u191 = v4[1]
                            local u206 = v7

                            if u206 then
                                u206 = v7[u191]
                            end

                            if u206 then
                                if not FFlagExpChatMessagesStoreKeepInByMessageId then
                                    if not FFlagExpChatMessagesStoreUseProxy then
                                        u13(function(a1) -- Line: 300; upvalues: Dictionary (upval), u191 (val)
                                            return Dictionary.removeKey(a1, u191)
                                        end)
                                    else
                                        u18[u191] = nil
                                    end
                                end

                                if u206.userId then
                                    local userId_4 = u206.userId

                                    local function u219(a1)
                                        -- Line: 735
                                        -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), List (upval)
                                        -- upvalues: u191 (val), u59 (upval), u206 (val), u64 (upval)
                                        -- upvalues: Dictionary (upval), u60 (upval)
                                        if not a1 then
                                            return nil
                                        end

                                        local v1 = if not FFlagExpChatMessagesStoreMemoryCleanup then
                                            List.filter(
                                                a1,
                                                function(a1) -- Line: 745; upvalues: u191 (upval)
                                                    return a1.messageId ~= u191
                                                end
                                            )
                                        else
                                            List.filter(
                                                a1,
                                                function(a1) -- Line: 741; upvalues: u191 (upval)
                                                    return a1 ~= u191
                                                end
                                            )

                                        if #v1 ~= 0 then
                                            return v1
                                        end

                                        local v2 = u59(false)

                                        if v2[u206.userId] then
                                            local u26 = v2[u206.userId]
                                            u64(function(a1) -- Line: 756; upvalues: Dictionary (upval), u26 (val)
                                                return Dictionary.removeKey(a1, u26)
                                            end)

                                            u60(function(a1) -- Line: 760; upvalues: Dictionary (upval), u206 (upval)
                                                return Dictionary.removeKey(a1, u206.userId)
                                            end)
                                        end

                                        return nil
                                    end

                                    if not FFlagExpChatMessagesStoreUseProxy then
                                        u23(function(a1)
                                            -- Line: 384
                                            -- upvalues: u219 (val), userId_4 (val), Dictionary (upval)
                                            local v1 = u219(a1[userId_4])

                                            if v1 == nil then
                                                return Dictionary.removeKey(a1, userId_4)
                                            end

                                            return Dictionary.join(
                                                a1,
                                                {[userId_4] = v1}
                                            )
                                        end)
                                    else
                                        local v9 = u219(u28[userId_4])
                                        u28[userId_4] = v9
                                    end
                                end

                                u33(function(a1) -- Line: 772; upvalues: List (upval)
                                    return List.removeIndex(a1, 1)
                                end)

                                if FFlagExpChatMessagesStoreMemoryCleanup then
                                    u89[u191] = nil
                                end
                            end
                        end

                        if channelNameOverride then
                            v6 = #v5

                            if u1.messageLimit <= v6 then
                                local u250 = v5[1]

                                if u250 then
                                    u37(function(a1)
                                        -- Line: 786
                                        -- upvalues: channelNameOverride (ref), List (upval), Dictionary (upval)
                                        return Dictionary.join(
                                            a1,
                                            {
                                                [channelNameOverride] = List.removeIndex(
                                                    a1[channelNameOverride] or {},
                                                    1
                                                ),
                                            }
                                        )
                                    end)

                                    if v7 and v7[u250] then
                                        if not FFlagExpChatMessagesStoreUseProxy then
                                            u13(function(a1) -- Line: 300; upvalues: Dictionary (upval), u250 (val)
                                                return Dictionary.removeKey(a1, u250)
                                            end)
                                        else
                                            u18[u250] = nil
                                        end
                                    end

                                    if FFlagExpChatMessagesStoreMemoryCleanup then
                                        u89[u250] = nil
                                    end
                                end
                            end
                        end
                    end

                    writeByMessageId(u153.messageId, u153)

                    if u153.userId then
                        local userId_5 = u153.userId

                        local function u282(a1)
                            -- Line: 808
                            -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), u153 (val), List (upval)
                            local v1 = a1 or {}
                            local v2 = false

                            if not FFlagExpChatMessagesStoreMemoryCleanup then
                                for i, v in ipairs(v1) do
                                    if v.messageId == u153.messageId then
                                        v2 = true
                                        break
                                    end
                                end
                            else
                                for i2, i3 in ipairs(v1) do
                                    if i3 == u153.messageId then
                                        if false then
                                            return List.append(v1, if not FFlagExpChatMessagesStoreMemoryCleanup then u153 else u153.messageId)
                                        end

                                        return v1
                                    end
                                end
                            end

                            if not v2 then
                                return List.append(v1, if not FFlagExpChatMessagesStoreMemoryCleanup then u153 else u153.messageId)
                            end

                            return v1
                        end

                        if not FFlagExpChatMessagesStoreUseProxy then
                            u23(function(a1) -- Line: 384; upvalues: u282 (val), userId_5 (val), Dictionary (upval)
                                local v1 = u282(a1[userId_5])

                                if v1 == nil then
                                    return Dictionary.removeKey(a1, userId_5)
                                end

                                return Dictionary.join(
                                    a1,
                                    {[userId_5] = v1}
                                )
                            end)
                        else
                            v6 = u282(u28[userId_5])
                            u28[userId_5] = v6
                        end
                    end

                    local u292 = false

                    if u153.isVisibleInChatWindow then
                        u33(function(a1)
                            -- Line: 842
                            -- upvalues: insertWindowMessageIdInOrder (upval), u153 (val), u292 (ref)
                            -- upvalues: FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval)
                            local v1 = insertWindowMessageIdInOrder(a1, u153.messageId, u153.isHistorical)
                            u292 = u292 or v1[#v1] ~= u153.messageId

                            if not FFlagExpChatMessageHistoryExperiment then
                                return v1
                            end

                            local v2 = capHistoricalPrefix(v1, u153)
                            u292 = u292 or #v2 < #v1

                            return v2
                        end)

                        if channelNameOverride then
                            u37(function(a1)
                                -- Line: 856
                                -- upvalues: channelNameOverride (ref), insertWindowMessageIdInOrder (upval), u153 (val)
                                -- upvalues: u292 (ref), FFlagExpChatMessageHistoryExperiment (upval)
                                -- upvalues: capHistoricalPrefix (upval), Dictionary (upval)
                                local v1 = a1[channelNameOverride] or {}
                                local v2 = insertWindowMessageIdInOrder(v1, u153.messageId, u153.isHistorical)
                                u292 = u292 or v2[#v2] ~= u153.messageId

                                if FFlagExpChatMessageHistoryExperiment then
                                    v2 = capHistoricalPrefix(v2, u153)
                                end

                                return Dictionary.join(
                                    a1,
                                    {[channelNameOverride] = v2}
                                )
                            end)
                        end

                        if FFlagExpChatEnableV2ChatWindow then
                            v5 = u83(false)
                            v6 = true

                            if v5 ~= nil then
                                v6 = channelNameOverride == v5
                            end

                            if v6 then
                                local messageId_3 = u153.messageId

                                if u292 then
                                    if not u87 then
                                        repopulateMessageComponents()
                                    else
                                        u88 = true
                                    end
                                elseif not u88 then
                                    updateNextMessageComponent(messageId_3)
                                elseif not u87 then
                                    repopulateMessageComponents()
                                else
                                    u88 = true
                                end
                            end
                        end
                    end
                end

                if not FFlagExpChatMessagesStoreBatch then
                    v9()
                else
                    SignalsExperimental.batch(v9)
                end
            end

            if ExpChatPresetChatEmojiEffectExperimentation.isExperimentEnabled then
                logPresetChatEmojiEffectExposure(u257)
            end
        end,
        batchWrites = function(a1)
            -- Line: 422
            -- upvalues: u87 (ref), FFlagExpChatMessagesStoreBatch (upval), SignalsExperimental (upval), u88 (ref)
            -- upvalues: repopulateMessageComponents (ref)
            -- types: a1: function
            if u87 then
                if FFlagExpChatMessagesStoreBatch then
                    SignalsExperimental.batch(a1)
                    return
                end

                a1()

                return
            end

            u87 = true
            u88 = false

            if not FFlagExpChatMessagesStoreBatch then
                a1()
            else
                SignalsExperimental.batch(a1)
            end

            u87 = false

            if u88 then
                u88 = false
                repopulateMessageComponents()
            end
        end,
        handleIncomingBubbleChatMessage = function(a1)
            -- Line: 1249
            -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u12 (val)
            -- upvalues: isBorderlessBubbleChatEnabled (upval), getServerTimeNowMillis (upval)
            -- upvalues: FFlagExpChatEvictFloodcheckedFromWindowOrder (upval), u33 (val), List (upval)
            -- upvalues: resolveChannelNameForMapOrder (val), u37 (val), Dictionary (upval), u13 (val)
            -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), u28 (val), u23 (val)
            -- upvalues: FFlagExpChatRenderHistoricalMessages (upval), writeByMessageId (val), keepHistoricalFlag (val)
            -- upvalues: u32 (val), u1 (val), u63 (val), HttpService (upval), u60 (val), u64 (val)
            -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval), u67 (val), u36 (val)
            -- upvalues: FFlagExpChatMessagesStoreKeepInByMessageId (upval), u59 (val), u89 (val)
            -- upvalues: insertWindowMessageIdInOrder (val), FFlagExpChatMessageHistoryExperiment (upval)
            -- upvalues: capHistoricalPrefix (val), FFlagExpChatEnableV2ChatWindow (upval), u83 (val), u88 (ref)
            -- upvalues: updateNextMessageComponent (ref), u87 (ref), repopulateMessageComponents (ref)
            -- upvalues: FFlagExpChatMessagesStoreBatch (upval), SignalsExperimental (upval)
            -- upvalues: ExpChatPresetChatEmojiEffectExperimentation (upval), logPresetChatEmojiEffectExposure (upval)
            -- types: a1: table
            local u1_2 = {
                prefixText = "",
                shouldOverrideBubbleChatSettings = true,
                isVisibleInBubbleChat = true,
                isVisibleInChatWindow = false,
                userId = a1.bubbleChatMessageUserId,
                text = a1.message,
                translation = a1.translation,
            }
            u1_2.useTranslation = getChatTranslationEnabled()
            u1_2.messageId = a1.bubbleChatMessageId
            u1_2.status = Enum.TextChatMessageStatus.Success
            u1_2.timestamp = a1.timestamp
            u1_2.partOrModel = a1.partOrModel
            u1_2.bubbleChatMessageProperties = a1.bubbleChatMessageProperties

            local function v1()
                -- Line: 567
                -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (upval), u12 (upval)
                -- upvalues: isBorderlessBubbleChatEnabled (upval), u1_2 (val), getServerTimeNowMillis (upval)
                -- upvalues: FFlagExpChatEvictFloodcheckedFromWindowOrder (upval), u33 (upval), List (upval)
                -- upvalues: resolveChannelNameForMapOrder (upval), u37 (upval), Dictionary (upval), u13 (upval)
                -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), u28 (upval), u23 (upval)
                -- upvalues: FFlagExpChatRenderHistoricalMessages (upval), writeByMessageId (upval)
                -- upvalues: keepHistoricalFlag (upval), u32 (upval), u1 (upval), u63 (upval), HttpService (upval)
                -- upvalues: u60 (upval), u64 (upval), GetFFlagTextChatEnableUniverseChatTabs (upval), u67 (upval)
                -- upvalues: u36 (upval), FFlagExpChatMessagesStoreKeepInByMessageId (upval), u59 (upval), u89 (upval)
                -- upvalues: insertWindowMessageIdInOrder (upval), FFlagExpChatMessageHistoryExperiment (upval)
                -- upvalues: capHistoricalPrefix (upval), FFlagExpChatEnableV2ChatWindow (upval), u83 (upval)
                -- upvalues: u88 (upval), updateNextMessageComponent (upval), u87 (upval)
                -- upvalues: repopulateMessageComponents (upval)
                local v1, v2, v3, v4, v5, v6
                local v7 = if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18

                if isBorderlessBubbleChatEnabled() then
                    local v8 = v7 and v7[u1_2.messageId]
                    v1 = u1_2
                    local bubbleChatReceivedAtMillis = v8 and v8.bubbleChatReceivedAtMillis
                        or getServerTimeNowMillis()
                    v1.bubbleChatReceivedAtMillis = bubbleChatReceivedAtMillis
                end

                if v7 and v7[u1_2.messageId] then
                    local u85, userId_2

                    if not FFlagExpChatEvictFloodcheckedFromWindowOrder then
                        if not FFlagExpChatRenderHistoricalMessages then
                            writeByMessageId(u1_2.messageId, u1_2)
                        else
                            writeByMessageId(u1_2.messageId, keepHistoricalFlag(u1_2))
                        end

                        if not FFlagExpChatMessagesStoreMemoryCleanup and u1_2.userId then
                            userId_2 = u1_2.userId

                            function u85(a1) -- Line: 642; upvalues: u1_2 (upval), List (upval)
                                if not a1 then
                                    return nil
                                end

                                local v1 = nil

                                for i, v in ipairs(a1) do
                                    if v.messageId == u1_2.messageId then
                                        v1 = i
                                        break
                                    end
                                end

                                if v1 then
                                    return List.set(a1, v1, u1_2)
                                end

                                return a1
                            end

                            if FFlagExpChatMessagesStoreUseProxy then
                                v2 = u85(u28[userId_2])
                                u28[userId_2] = v2

                                return
                            end

                            u23(function(a1) -- Line: 384; upvalues: u85 (val), userId_2 (val), Dictionary (upval)
                                local v1 = u85(a1[userId_2])

                                if v1 == nil then
                                    return Dictionary.removeKey(a1, userId_2)
                                end

                                return Dictionary.join(
                                    a1,
                                    {[userId_2] = v1}
                                )
                            end)
                        end

                        return
                    end

                    if u1_2.status ~= Enum.TextChatMessageStatus.Floodchecked
                        and u1_2.status ~= Enum.TextChatMessageStatus.MessageTooLong then
                        if not FFlagExpChatRenderHistoricalMessages then
                            writeByMessageId(u1_2.messageId, u1_2)
                        else
                            writeByMessageId(u1_2.messageId, keepHistoricalFlag(u1_2))
                        end

                        if not FFlagExpChatMessagesStoreMemoryCleanup and u1_2.userId then
                            userId_2 = u1_2.userId

                            function u85(a1) -- Line: 642; upvalues: u1_2 (upval), List (upval)
                                if not a1 then
                                    return nil
                                end

                                local v1 = nil

                                for i, v in ipairs(a1) do
                                    if v.messageId == u1_2.messageId then
                                        v1 = i
                                        break
                                    end
                                end

                                if v1 then
                                    return List.set(a1, v1, u1_2)
                                end

                                return a1
                            end

                            if FFlagExpChatMessagesStoreUseProxy then
                                v2 = u85(u28[userId_2])
                                u28[userId_2] = v2

                                return
                            end

                            u23(function(a1) -- Line: 384; upvalues: u85 (val), userId_2 (val), Dictionary (upval)
                                local v1 = u85(a1[userId_2])

                                if v1 == nil then
                                    return Dictionary.removeKey(a1, userId_2)
                                end

                                return Dictionary.join(
                                    a1,
                                    {[userId_2] = v1}
                                )
                            end)
                        end

                        return
                    end

                    u33(function(a1) -- Line: 584; upvalues: List (upval), u1_2 (upval)
                        return List.filter(
                            a1,
                            function(a1) -- Line: 585; upvalues: u1_2 (upval)
                                return a1 ~= u1_2.messageId
                            end
                        )
                    end)

                    local u41 = resolveChannelNameForMapOrder(u1_2, u1_2.channelNameOverride)

                    if u41 then
                        u37(function(a1)
                            -- Line: 592
                            -- upvalues: u41 (val), List (upval), u1_2 (upval), Dictionary (upval)
                            local v1 = a1[u41]

                            if not v1 then
                                return a1
                            end

                            return Dictionary.join(
                                a1,
                                {
                                    [u41] = List.filter(
                                        v1,
                                        function(a1) -- Line: 597; upvalues: u1_2 (upval)
                                            return a1 ~= u1_2.messageId
                                        end
                                    ),
                                }
                            )
                        end)
                    end

                    local messageId = u1_2.messageId

                    if not FFlagExpChatMessagesStoreUseProxy then
                        u13(function(a1) -- Line: 300; upvalues: Dictionary (upval), messageId (val)
                            return Dictionary.removeKey(a1, messageId)
                        end)
                    else
                        u18[messageId] = nil
                    end

                    if u1_2.userId then
                        local userId = u1_2.userId

                        local function u57(a1)
                            -- Line: 609
                            -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), List (upval), u1_2 (upval)
                            local v1

                            if not a1 then
                                return nil
                            end

                            if #(if not FFlagExpChatMessagesStoreMemoryCleanup then
                                List.filter(
                                    a1,
                                    function(a1) -- Line: 619; upvalues: u1_2 (upval)
                                        return a1.messageId ~= u1_2.messageId
                                    end
                                )
                            else
                                List.filter(
                                    a1,
                                    function(a1) -- Line: 615; upvalues: u1_2 (upval)
                                        return a1 ~= u1_2.messageId
                                    end
                                ))
                                == 0 then
                                return nil
                            end

                            return v1
                        end

                        if FFlagExpChatMessagesStoreUseProxy then
                            v3 = u57(u28[userId])
                            u28[userId] = v3

                            return
                        end

                        u23(function(a1) -- Line: 384; upvalues: u57 (val), userId (val), Dictionary (upval)
                            local v1 = u57(a1[userId])

                            if v1 == nil then
                                return Dictionary.removeKey(a1, userId)
                            end

                            return Dictionary.join(
                                a1,
                                {[userId] = v1}
                            )
                        end)
                    end

                    return
                end

                if FFlagExpChatRenderHistoricalMessages then
                    v1 = u1_2
                    v2 = u32(false)
                    local isVisibleInChatWindow = false

                    if v1.isHistorical == true then
                        isVisibleInChatWindow = v1.isVisibleInChatWindow

                        if isVisibleInChatWindow then
                            isVisibleInChatWindow = false
                            v3 = #v2

                            if u1.messageLimit <= v3 then
                                v4 = v2[1]
                                v5 = if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18
                                v6 = v5 and v5[v4]
                                v3 = false

                                if v6 ~= nil then
                                    v3 = v6.isHistorical == true
                                end

                                isVisibleInChatWindow = not v3
                            end
                        end
                    end

                    if isVisibleInChatWindow then
                        return
                    end
                end

                local userId_3 = u1_2.userId
                local partOrModel = u1_2.partOrModel

                if not userId_3 and partOrModel then
                    userId_3 = u63(false)[partOrModel]

                    if not userId_3 then
                        userId_3 = HttpService:GenerateGUID(false)
                        u60(function(a1) -- Line: 681; upvalues: Dictionary (upval), userId_3 (ref), partOrModel (val)
                            return Dictionary.join(
                                a1,
                                {[userId_3] = partOrModel}
                            )
                        end)

                        u64(function(a1) -- Line: 688; upvalues: Dictionary (upval), partOrModel (val), userId_3 (ref)
                            return Dictionary.join(
                                a1,
                                {[partOrModel] = userId_3}
                            )
                        end)
                    end
                end

                local u153 = if userId_3 == u1_2.userId then
                    u1_2
                else
                    Dictionary.join(
                        u1_2,
                        {userId = userId_3}
                    )
                local channelNameOverride = nil

                if not GetFFlagTextChatEnableUniverseChatTabs() then
                    if u153.textChannel then
                        channelNameOverride = if u153.textChannel.Name == "RBXSystem" then
                            "RBXGeneral"
                        else
                            if not GetFFlagTextChatEnableUniverseChatTabs() then
                                u153.textChannel.Name
                            else
                                if u67(false) then u153.textChannel.Name else "RBXGeneral"
                    end
                elseif u153.channelNameOverride then
                    channelNameOverride = u153.channelNameOverride
                elseif u153.textChannel then
                    channelNameOverride = if u153.textChannel.Name == "RBXSystem" then
                        "RBXGeneral"
                    else
                        if not GetFFlagTextChatEnableUniverseChatTabs() then
                            u153.textChannel.Name
                        else
                            if u67(false) then u153.textChannel.Name else "RBXGeneral"
                end

                if u153.isVisibleInChatWindow then
                    v4 = u32(false)
                    v5 = channelNameOverride and u36(false)[channelNameOverride] or {}
                    v6 = #v4

                    if u1.messageLimit <= v6 then
                        local u191 = v4[1]
                        local u206 = v7

                        if u206 then
                            u206 = v7[u191]
                        end

                        if u206 then
                            if not FFlagExpChatMessagesStoreKeepInByMessageId then
                                if not FFlagExpChatMessagesStoreUseProxy then
                                    u13(function(a1) -- Line: 300; upvalues: Dictionary (upval), u191 (val)
                                        return Dictionary.removeKey(a1, u191)
                                    end)
                                else
                                    u18[u191] = nil
                                end
                            end

                            if u206.userId then
                                local userId_4 = u206.userId

                                local function u219(a1)
                                    -- Line: 735
                                    -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), List (upval)
                                    -- upvalues: u191 (val), u59 (upval), u206 (val), u64 (upval), Dictionary (upval)
                                    -- upvalues: u60 (upval)
                                    if not a1 then
                                        return nil
                                    end

                                    local v1 = if not FFlagExpChatMessagesStoreMemoryCleanup then
                                        List.filter(
                                            a1,
                                            function(a1) -- Line: 745; upvalues: u191 (upval)
                                                return a1.messageId ~= u191
                                            end
                                        )
                                    else
                                        List.filter(
                                            a1,
                                            function(a1) -- Line: 741; upvalues: u191 (upval)
                                                return a1 ~= u191
                                            end
                                        )

                                    if #v1 ~= 0 then
                                        return v1
                                    end

                                    local v2 = u59(false)

                                    if v2[u206.userId] then
                                        local u26 = v2[u206.userId]
                                        u64(function(a1) -- Line: 756; upvalues: Dictionary (upval), u26 (val)
                                            return Dictionary.removeKey(a1, u26)
                                        end)

                                        u60(function(a1) -- Line: 760; upvalues: Dictionary (upval), u206 (upval)
                                            return Dictionary.removeKey(a1, u206.userId)
                                        end)
                                    end

                                    return nil
                                end

                                if not FFlagExpChatMessagesStoreUseProxy then
                                    u23(function(a1)
                                        -- Line: 384
                                        -- upvalues: u219 (val), userId_4 (val), Dictionary (upval)
                                        local v1 = u219(a1[userId_4])

                                        if v1 == nil then
                                            return Dictionary.removeKey(a1, userId_4)
                                        end

                                        return Dictionary.join(
                                            a1,
                                            {[userId_4] = v1}
                                        )
                                    end)
                                else
                                    local v9 = u219(u28[userId_4])
                                    u28[userId_4] = v9
                                end
                            end

                            u33(function(a1) -- Line: 772; upvalues: List (upval)
                                return List.removeIndex(a1, 1)
                            end)

                            if FFlagExpChatMessagesStoreMemoryCleanup then
                                u89[u191] = nil
                            end
                        end
                    end

                    if channelNameOverride then
                        v6 = #v5

                        if u1.messageLimit <= v6 then
                            local u250 = v5[1]

                            if u250 then
                                u37(function(a1)
                                    -- Line: 786
                                    -- upvalues: channelNameOverride (ref), List (upval), Dictionary (upval)
                                    return Dictionary.join(
                                        a1,
                                        {
                                            [channelNameOverride] = List.removeIndex(
                                                a1[channelNameOverride] or {},
                                                1
                                            ),
                                        }
                                    )
                                end)

                                if v7 and v7[u250] then
                                    if not FFlagExpChatMessagesStoreUseProxy then
                                        u13(function(a1) -- Line: 300; upvalues: Dictionary (upval), u250 (val)
                                            return Dictionary.removeKey(a1, u250)
                                        end)
                                    else
                                        u18[u250] = nil
                                    end
                                end

                                if FFlagExpChatMessagesStoreMemoryCleanup then
                                    u89[u250] = nil
                                end
                            end
                        end
                    end
                end

                writeByMessageId(u153.messageId, u153)

                if u153.userId then
                    local userId_5 = u153.userId

                    local function u282(a1)
                        -- Line: 808
                        -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), u153 (val), List (upval)
                        local v1 = a1 or {}
                        local v2 = false

                        if not FFlagExpChatMessagesStoreMemoryCleanup then
                            for i, v in ipairs(v1) do
                                if v.messageId == u153.messageId then
                                    v2 = true
                                    break
                                end
                            end
                        else
                            for i2, i3 in ipairs(v1) do
                                if i3 == u153.messageId then
                                    if false then
                                        return List.append(v1, if not FFlagExpChatMessagesStoreMemoryCleanup then u153 else u153.messageId)
                                    end

                                    return v1
                                end
                            end
                        end

                        if not v2 then
                            return List.append(v1, if not FFlagExpChatMessagesStoreMemoryCleanup then u153 else u153.messageId)
                        end

                        return v1
                    end

                    if not FFlagExpChatMessagesStoreUseProxy then
                        u23(function(a1) -- Line: 384; upvalues: u282 (val), userId_5 (val), Dictionary (upval)
                            local v1 = u282(a1[userId_5])

                            if v1 == nil then
                                return Dictionary.removeKey(a1, userId_5)
                            end

                            return Dictionary.join(
                                a1,
                                {[userId_5] = v1}
                            )
                        end)
                    else
                        v6 = u282(u28[userId_5])
                        u28[userId_5] = v6
                    end
                end

                local u292 = false

                if u153.isVisibleInChatWindow then
                    u33(function(a1)
                        -- Line: 842
                        -- upvalues: insertWindowMessageIdInOrder (upval), u153 (val), u292 (ref)
                        -- upvalues: FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval)
                        local v1 = insertWindowMessageIdInOrder(a1, u153.messageId, u153.isHistorical)
                        u292 = u292 or v1[#v1] ~= u153.messageId

                        if not FFlagExpChatMessageHistoryExperiment then
                            return v1
                        end

                        local v2 = capHistoricalPrefix(v1, u153)
                        u292 = u292 or #v2 < #v1

                        return v2
                    end)

                    if channelNameOverride then
                        u37(function(a1)
                            -- Line: 856
                            -- upvalues: channelNameOverride (ref), insertWindowMessageIdInOrder (upval), u153 (val)
                            -- upvalues: u292 (ref), FFlagExpChatMessageHistoryExperiment (upval)
                            -- upvalues: capHistoricalPrefix (upval), Dictionary (upval)
                            local v1 = a1[channelNameOverride] or {}
                            local v2 = insertWindowMessageIdInOrder(v1, u153.messageId, u153.isHistorical)
                            u292 = u292 or v2[#v2] ~= u153.messageId

                            if FFlagExpChatMessageHistoryExperiment then
                                v2 = capHistoricalPrefix(v2, u153)
                            end

                            return Dictionary.join(
                                a1,
                                {[channelNameOverride] = v2}
                            )
                        end)
                    end

                    if FFlagExpChatEnableV2ChatWindow then
                        v5 = u83(false)
                        v6 = true

                        if v5 ~= nil then
                            v6 = channelNameOverride == v5
                        end

                        if v6 then
                            local messageId_3 = u153.messageId

                            if u292 then
                                if not u87 then
                                    repopulateMessageComponents()
                                else
                                    u88 = true
                                end
                            elseif not u88 then
                                updateNextMessageComponent(messageId_3)
                            elseif not u87 then
                                repopulateMessageComponents()
                            else
                                u88 = true
                            end
                        end
                    end
                end
            end

            if not FFlagExpChatMessagesStoreBatch then
                v1()
            else
                SignalsExperimental.batch(v1)
            end

            if ExpChatPresetChatEmojiEffectExperimentation.isExperimentEnabled then
                logPresetChatEmojiEffectExposure(u1_2)
            end
        end,
        handleLegacyBubbleCreated = function(a1)
            -- Line: 1492
            -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u12 (val)
            -- upvalues: isBorderlessBubbleChatEnabled (upval), getServerTimeNowMillis (upval)
            -- upvalues: FFlagExpChatEvictFloodcheckedFromWindowOrder (upval), u33 (val), List (upval)
            -- upvalues: resolveChannelNameForMapOrder (val), u37 (val), Dictionary (upval), u13 (val)
            -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), u28 (val), u23 (val)
            -- upvalues: FFlagExpChatRenderHistoricalMessages (upval), writeByMessageId (val), keepHistoricalFlag (val)
            -- upvalues: u32 (val), u1 (val), u63 (val), HttpService (upval), u60 (val), u64 (val)
            -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval), u67 (val), u36 (val)
            -- upvalues: FFlagExpChatMessagesStoreKeepInByMessageId (upval), u59 (val), u89 (val)
            -- upvalues: insertWindowMessageIdInOrder (val), FFlagExpChatMessageHistoryExperiment (upval)
            -- upvalues: capHistoricalPrefix (val), FFlagExpChatEnableV2ChatWindow (upval), u83 (val), u88 (ref)
            -- upvalues: updateNextMessageComponent (ref), u87 (ref), repopulateMessageComponents (ref)
            -- upvalues: FFlagExpChatMessagesStoreBatch (upval), SignalsExperimental (upval)
            -- types: a1: table
            local timestamp = a1.timestamp
            local u10 = {
                prefixText = "",
                shouldOverrideBubbleChatSettings = true,
                isVisibleInBubbleChat = true,
                isVisibleInChatWindow = false,
                useTranslation = false,
                userId = a1.userId,
                text = a1.text,
                messageId = a1.id,
                status = Enum.TextChatMessageStatus.Success,
                timestamp = if not timestamp then
                    DateTime.now()
                else
                    DateTime.fromUnixTimestampMillis(timestamp),
                partOrModel = a1.adornee,
            }

            local function v1()
                -- Line: 567
                -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (upval), u12 (upval)
                -- upvalues: isBorderlessBubbleChatEnabled (upval), u10 (val), getServerTimeNowMillis (upval)
                -- upvalues: FFlagExpChatEvictFloodcheckedFromWindowOrder (upval), u33 (upval), List (upval)
                -- upvalues: resolveChannelNameForMapOrder (upval), u37 (upval), Dictionary (upval), u13 (upval)
                -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), u28 (upval), u23 (upval)
                -- upvalues: FFlagExpChatRenderHistoricalMessages (upval), writeByMessageId (upval)
                -- upvalues: keepHistoricalFlag (upval), u32 (upval), u1 (upval), u63 (upval), HttpService (upval)
                -- upvalues: u60 (upval), u64 (upval), GetFFlagTextChatEnableUniverseChatTabs (upval), u67 (upval)
                -- upvalues: u36 (upval), FFlagExpChatMessagesStoreKeepInByMessageId (upval), u59 (upval), u89 (upval)
                -- upvalues: insertWindowMessageIdInOrder (upval), FFlagExpChatMessageHistoryExperiment (upval)
                -- upvalues: capHistoricalPrefix (upval), FFlagExpChatEnableV2ChatWindow (upval), u83 (upval)
                -- upvalues: u88 (upval), updateNextMessageComponent (upval), u87 (upval)
                -- upvalues: repopulateMessageComponents (upval)
                local v1, v2, v3, v4, v5, v6
                local v7 = if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18

                if isBorderlessBubbleChatEnabled() then
                    local v8 = v7 and v7[u10.messageId]
                    v1 = u10
                    local bubbleChatReceivedAtMillis = v8 and v8.bubbleChatReceivedAtMillis
                        or getServerTimeNowMillis()
                    v1.bubbleChatReceivedAtMillis = bubbleChatReceivedAtMillis
                end

                if v7 and v7[u10.messageId] then
                    local u85, userId_2

                    if not FFlagExpChatEvictFloodcheckedFromWindowOrder then
                        if not FFlagExpChatRenderHistoricalMessages then
                            writeByMessageId(u10.messageId, u10)
                        else
                            writeByMessageId(u10.messageId, keepHistoricalFlag(u10))
                        end

                        if not FFlagExpChatMessagesStoreMemoryCleanup and u10.userId then
                            userId_2 = u10.userId

                            function u85(a1) -- Line: 642; upvalues: u10 (upval), List (upval)
                                if not a1 then
                                    return nil
                                end

                                local v1 = nil

                                for i, v in ipairs(a1) do
                                    if v.messageId == u10.messageId then
                                        v1 = i
                                        break
                                    end
                                end

                                if v1 then
                                    return List.set(a1, v1, u10)
                                end

                                return a1
                            end

                            if FFlagExpChatMessagesStoreUseProxy then
                                v2 = u85(u28[userId_2])
                                u28[userId_2] = v2

                                return
                            end

                            u23(function(a1) -- Line: 384; upvalues: u85 (val), userId_2 (val), Dictionary (upval)
                                local v1 = u85(a1[userId_2])

                                if v1 == nil then
                                    return Dictionary.removeKey(a1, userId_2)
                                end

                                return Dictionary.join(
                                    a1,
                                    {[userId_2] = v1}
                                )
                            end)
                        end

                        return
                    end

                    if u10.status ~= Enum.TextChatMessageStatus.Floodchecked
                        and u10.status ~= Enum.TextChatMessageStatus.MessageTooLong then
                        if not FFlagExpChatRenderHistoricalMessages then
                            writeByMessageId(u10.messageId, u10)
                        else
                            writeByMessageId(u10.messageId, keepHistoricalFlag(u10))
                        end

                        if not FFlagExpChatMessagesStoreMemoryCleanup and u10.userId then
                            userId_2 = u10.userId

                            function u85(a1) -- Line: 642; upvalues: u10 (upval), List (upval)
                                if not a1 then
                                    return nil
                                end

                                local v1 = nil

                                for i, v in ipairs(a1) do
                                    if v.messageId == u10.messageId then
                                        v1 = i
                                        break
                                    end
                                end

                                if v1 then
                                    return List.set(a1, v1, u10)
                                end

                                return a1
                            end

                            if FFlagExpChatMessagesStoreUseProxy then
                                v2 = u85(u28[userId_2])
                                u28[userId_2] = v2

                                return
                            end

                            u23(function(a1) -- Line: 384; upvalues: u85 (val), userId_2 (val), Dictionary (upval)
                                local v1 = u85(a1[userId_2])

                                if v1 == nil then
                                    return Dictionary.removeKey(a1, userId_2)
                                end

                                return Dictionary.join(
                                    a1,
                                    {[userId_2] = v1}
                                )
                            end)
                        end

                        return
                    end

                    u33(function(a1) -- Line: 584; upvalues: List (upval), u10 (upval)
                        return List.filter(
                            a1,
                            function(a1) -- Line: 585; upvalues: u10 (upval)
                                return a1 ~= u10.messageId
                            end
                        )
                    end)

                    local u41 = resolveChannelNameForMapOrder(u10, u10.channelNameOverride)

                    if u41 then
                        u37(function(a1)
                            -- Line: 592
                            -- upvalues: u41 (val), List (upval), u10 (upval), Dictionary (upval)
                            local v1 = a1[u41]

                            if not v1 then
                                return a1
                            end

                            return Dictionary.join(
                                a1,
                                {
                                    [u41] = List.filter(
                                        v1,
                                        function(a1) -- Line: 597; upvalues: u10 (upval)
                                            return a1 ~= u10.messageId
                                        end
                                    ),
                                }
                            )
                        end)
                    end

                    local messageId = u10.messageId

                    if not FFlagExpChatMessagesStoreUseProxy then
                        u13(function(a1) -- Line: 300; upvalues: Dictionary (upval), messageId (val)
                            return Dictionary.removeKey(a1, messageId)
                        end)
                    else
                        u18[messageId] = nil
                    end

                    if u10.userId then
                        local userId = u10.userId

                        local function u57(a1)
                            -- Line: 609
                            -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), List (upval), u10 (upval)
                            local v1

                            if not a1 then
                                return nil
                            end

                            if #(if not FFlagExpChatMessagesStoreMemoryCleanup then
                                List.filter(
                                    a1,
                                    function(a1) -- Line: 619; upvalues: u10 (upval)
                                        return a1.messageId ~= u10.messageId
                                    end
                                )
                            else
                                List.filter(
                                    a1,
                                    function(a1) -- Line: 615; upvalues: u10 (upval)
                                        return a1 ~= u10.messageId
                                    end
                                ))
                                == 0 then
                                return nil
                            end

                            return v1
                        end

                        if FFlagExpChatMessagesStoreUseProxy then
                            v3 = u57(u28[userId])
                            u28[userId] = v3

                            return
                        end

                        u23(function(a1) -- Line: 384; upvalues: u57 (val), userId (val), Dictionary (upval)
                            local v1 = u57(a1[userId])

                            if v1 == nil then
                                return Dictionary.removeKey(a1, userId)
                            end

                            return Dictionary.join(
                                a1,
                                {[userId] = v1}
                            )
                        end)
                    end

                    return
                end

                if FFlagExpChatRenderHistoricalMessages then
                    v1 = u10
                    v2 = u32(false)
                    local isVisibleInChatWindow = false

                    if v1.isHistorical == true then
                        isVisibleInChatWindow = v1.isVisibleInChatWindow

                        if isVisibleInChatWindow then
                            isVisibleInChatWindow = false
                            v3 = #v2

                            if u1.messageLimit <= v3 then
                                v4 = v2[1]
                                v5 = if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18
                                v6 = v5 and v5[v4]
                                v3 = false

                                if v6 ~= nil then
                                    v3 = v6.isHistorical == true
                                end

                                isVisibleInChatWindow = not v3
                            end
                        end
                    end

                    if isVisibleInChatWindow then
                        return
                    end
                end

                local userId_3 = u10.userId
                local partOrModel = u10.partOrModel

                if not userId_3 and partOrModel then
                    userId_3 = u63(false)[partOrModel]

                    if not userId_3 then
                        userId_3 = HttpService:GenerateGUID(false)
                        u60(function(a1) -- Line: 681; upvalues: Dictionary (upval), userId_3 (ref), partOrModel (val)
                            return Dictionary.join(
                                a1,
                                {[userId_3] = partOrModel}
                            )
                        end)

                        u64(function(a1) -- Line: 688; upvalues: Dictionary (upval), partOrModel (val), userId_3 (ref)
                            return Dictionary.join(
                                a1,
                                {[partOrModel] = userId_3}
                            )
                        end)
                    end
                end

                local u153 = if userId_3 == u10.userId then
                    u10
                else
                    Dictionary.join(
                        u10,
                        {userId = userId_3}
                    )
                local channelNameOverride = nil

                if not GetFFlagTextChatEnableUniverseChatTabs() then
                    if u153.textChannel then
                        channelNameOverride = if u153.textChannel.Name == "RBXSystem" then
                            "RBXGeneral"
                        else
                            if not GetFFlagTextChatEnableUniverseChatTabs() then
                                u153.textChannel.Name
                            else
                                if u67(false) then u153.textChannel.Name else "RBXGeneral"
                    end
                elseif u153.channelNameOverride then
                    channelNameOverride = u153.channelNameOverride
                elseif u153.textChannel then
                    channelNameOverride = if u153.textChannel.Name == "RBXSystem" then
                        "RBXGeneral"
                    else
                        if not GetFFlagTextChatEnableUniverseChatTabs() then
                            u153.textChannel.Name
                        else
                            if u67(false) then u153.textChannel.Name else "RBXGeneral"
                end

                if u153.isVisibleInChatWindow then
                    v4 = u32(false)
                    v5 = channelNameOverride and u36(false)[channelNameOverride] or {}
                    v6 = #v4

                    if u1.messageLimit <= v6 then
                        local u191 = v4[1]
                        local u206 = v7

                        if u206 then
                            u206 = v7[u191]
                        end

                        if u206 then
                            if not FFlagExpChatMessagesStoreKeepInByMessageId then
                                if not FFlagExpChatMessagesStoreUseProxy then
                                    u13(function(a1) -- Line: 300; upvalues: Dictionary (upval), u191 (val)
                                        return Dictionary.removeKey(a1, u191)
                                    end)
                                else
                                    u18[u191] = nil
                                end
                            end

                            if u206.userId then
                                local userId_4 = u206.userId

                                local function u219(a1)
                                    -- Line: 735
                                    -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), List (upval)
                                    -- upvalues: u191 (val), u59 (upval), u206 (val), u64 (upval), Dictionary (upval)
                                    -- upvalues: u60 (upval)
                                    if not a1 then
                                        return nil
                                    end

                                    local v1 = if not FFlagExpChatMessagesStoreMemoryCleanup then
                                        List.filter(
                                            a1,
                                            function(a1) -- Line: 745; upvalues: u191 (upval)
                                                return a1.messageId ~= u191
                                            end
                                        )
                                    else
                                        List.filter(
                                            a1,
                                            function(a1) -- Line: 741; upvalues: u191 (upval)
                                                return a1 ~= u191
                                            end
                                        )

                                    if #v1 ~= 0 then
                                        return v1
                                    end

                                    local v2 = u59(false)

                                    if v2[u206.userId] then
                                        local u26 = v2[u206.userId]
                                        u64(function(a1) -- Line: 756; upvalues: Dictionary (upval), u26 (val)
                                            return Dictionary.removeKey(a1, u26)
                                        end)

                                        u60(function(a1) -- Line: 760; upvalues: Dictionary (upval), u206 (upval)
                                            return Dictionary.removeKey(a1, u206.userId)
                                        end)
                                    end

                                    return nil
                                end

                                if not FFlagExpChatMessagesStoreUseProxy then
                                    u23(function(a1)
                                        -- Line: 384
                                        -- upvalues: u219 (val), userId_4 (val), Dictionary (upval)
                                        local v1 = u219(a1[userId_4])

                                        if v1 == nil then
                                            return Dictionary.removeKey(a1, userId_4)
                                        end

                                        return Dictionary.join(
                                            a1,
                                            {[userId_4] = v1}
                                        )
                                    end)
                                else
                                    local v9 = u219(u28[userId_4])
                                    u28[userId_4] = v9
                                end
                            end

                            u33(function(a1) -- Line: 772; upvalues: List (upval)
                                return List.removeIndex(a1, 1)
                            end)

                            if FFlagExpChatMessagesStoreMemoryCleanup then
                                u89[u191] = nil
                            end
                        end
                    end

                    if channelNameOverride then
                        v6 = #v5

                        if u1.messageLimit <= v6 then
                            local u250 = v5[1]

                            if u250 then
                                u37(function(a1)
                                    -- Line: 786
                                    -- upvalues: channelNameOverride (ref), List (upval), Dictionary (upval)
                                    return Dictionary.join(
                                        a1,
                                        {
                                            [channelNameOverride] = List.removeIndex(
                                                a1[channelNameOverride] or {},
                                                1
                                            ),
                                        }
                                    )
                                end)

                                if v7 and v7[u250] then
                                    if not FFlagExpChatMessagesStoreUseProxy then
                                        u13(function(a1) -- Line: 300; upvalues: Dictionary (upval), u250 (val)
                                            return Dictionary.removeKey(a1, u250)
                                        end)
                                    else
                                        u18[u250] = nil
                                    end
                                end

                                if FFlagExpChatMessagesStoreMemoryCleanup then
                                    u89[u250] = nil
                                end
                            end
                        end
                    end
                end

                writeByMessageId(u153.messageId, u153)

                if u153.userId then
                    local userId_5 = u153.userId

                    local function u282(a1)
                        -- Line: 808
                        -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), u153 (val), List (upval)
                        local v1 = a1 or {}
                        local v2 = false

                        if not FFlagExpChatMessagesStoreMemoryCleanup then
                            for i, v in ipairs(v1) do
                                if v.messageId == u153.messageId then
                                    v2 = true
                                    break
                                end
                            end
                        else
                            for i2, i3 in ipairs(v1) do
                                if i3 == u153.messageId then
                                    if false then
                                        return List.append(v1, if not FFlagExpChatMessagesStoreMemoryCleanup then u153 else u153.messageId)
                                    end

                                    return v1
                                end
                            end
                        end

                        if not v2 then
                            return List.append(v1, if not FFlagExpChatMessagesStoreMemoryCleanup then u153 else u153.messageId)
                        end

                        return v1
                    end

                    if not FFlagExpChatMessagesStoreUseProxy then
                        u23(function(a1) -- Line: 384; upvalues: u282 (val), userId_5 (val), Dictionary (upval)
                            local v1 = u282(a1[userId_5])

                            if v1 == nil then
                                return Dictionary.removeKey(a1, userId_5)
                            end

                            return Dictionary.join(
                                a1,
                                {[userId_5] = v1}
                            )
                        end)
                    else
                        v6 = u282(u28[userId_5])
                        u28[userId_5] = v6
                    end
                end

                local u292 = false

                if u153.isVisibleInChatWindow then
                    u33(function(a1)
                        -- Line: 842
                        -- upvalues: insertWindowMessageIdInOrder (upval), u153 (val), u292 (ref)
                        -- upvalues: FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval)
                        local v1 = insertWindowMessageIdInOrder(a1, u153.messageId, u153.isHistorical)
                        u292 = u292 or v1[#v1] ~= u153.messageId

                        if not FFlagExpChatMessageHistoryExperiment then
                            return v1
                        end

                        local v2 = capHistoricalPrefix(v1, u153)
                        u292 = u292 or #v2 < #v1

                        return v2
                    end)

                    if channelNameOverride then
                        u37(function(a1)
                            -- Line: 856
                            -- upvalues: channelNameOverride (ref), insertWindowMessageIdInOrder (upval), u153 (val)
                            -- upvalues: u292 (ref), FFlagExpChatMessageHistoryExperiment (upval)
                            -- upvalues: capHistoricalPrefix (upval), Dictionary (upval)
                            local v1 = a1[channelNameOverride] or {}
                            local v2 = insertWindowMessageIdInOrder(v1, u153.messageId, u153.isHistorical)
                            u292 = u292 or v2[#v2] ~= u153.messageId

                            if FFlagExpChatMessageHistoryExperiment then
                                v2 = capHistoricalPrefix(v2, u153)
                            end

                            return Dictionary.join(
                                a1,
                                {[channelNameOverride] = v2}
                            )
                        end)
                    end

                    if FFlagExpChatEnableV2ChatWindow then
                        v5 = u83(false)
                        v6 = true

                        if v5 ~= nil then
                            v6 = channelNameOverride == v5
                        end

                        if v6 then
                            local messageId_3 = u153.messageId

                            if u292 then
                                if not u87 then
                                    repopulateMessageComponents()
                                else
                                    u88 = true
                                end
                            elseif not u88 then
                                updateNextMessageComponent(messageId_3)
                            elseif not u87 then
                                repopulateMessageComponents()
                            else
                                u88 = true
                            end
                        end
                    end
                end
            end

            if FFlagExpChatMessagesStoreBatch then
                SignalsExperimental.batch(v1)
                return
            end

            v1()
        end,
        handleLegacyBubbleTextUpdated = function(a1, a2)
            -- Line: 1529
            -- upvalues: Dictionary (upval), FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u13 (val)
            -- types: a1: string, a2: string
            local function u2(a1) -- Line: 1530; upvalues: Dictionary (upval), a2 (val)
                return Dictionary.join(
                    a1,
                    {text = a2}
                )
            end

            if not FFlagExpChatMessagesStoreUseProxy then
                u13(function(a1_2) -- Line: 317; upvalues: a1 (val), u2 (val), Dictionary (upval)
                    if a1_2 and a1_2[a1] then
                        local v1 = u2(a1_2[a1])

                        if v1 then
                            return Dictionary.join(
                                a1_2,
                                {[a1] = v1}
                            )
                        end

                        return a1_2
                    end

                    return a1_2 or {}
                end)
                return
            end

            local v1 = u18[a1]

            if v1 then
                local v2 = Dictionary.join(
                    v1,
                    {text = a2}
                )

                if v2 then
                    u18[a1] = v2
                end
            end
        end,
        handleHiddenMessageReceived = function(a1)
            -- Line: 1276
            -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (upval), FIntExpChatRandomCharChangeLowerBound (upval)
            -- upvalues: FIntExpChatRandomCharChangeUpperBound (upval), Config (upval)
            -- upvalues: getFFlagExpChatTelemetryEventTrigger (upval), FFlagExpChatMessagesStoreUseProxy (upval)
            -- upvalues: u18 (val), u12 (val), isBorderlessBubbleChatEnabled (upval), getServerTimeNowMillis (upval)
            -- upvalues: FFlagExpChatEvictFloodcheckedFromWindowOrder (upval), u33 (val), List (upval)
            -- upvalues: resolveChannelNameForMapOrder (val), u37 (val), Dictionary (upval), u13 (val)
            -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), u28 (val), u23 (val)
            -- upvalues: FFlagExpChatRenderHistoricalMessages (upval), writeByMessageId (val), keepHistoricalFlag (val)
            -- upvalues: u32 (val), u1 (val), u63 (val), HttpService (upval), u60 (val), u64 (val)
            -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval), u67 (val), u36 (val)
            -- upvalues: FFlagExpChatMessagesStoreKeepInByMessageId (upval), u59 (val), u89 (val)
            -- upvalues: insertWindowMessageIdInOrder (val), FFlagExpChatMessageHistoryExperiment (upval)
            -- upvalues: capHistoricalPrefix (val), FFlagExpChatEnableV2ChatWindow (upval), u83 (val), u88 (ref)
            -- upvalues: updateNextMessageComponent (ref), u87 (ref), repopulateMessageComponents (ref)
            -- upvalues: FFlagExpChatMessagesStoreBatch (upval), SignalsExperimental (upval)
            -- types: a1: userdata
            local v1 = string.len(if not getFFlagExpChatProtectedChatInternalAPIs() then a1.Text else a1.TextInternal)
            local v2 = math.random(math.max(FIntExpChatRandomCharChangeLowerBound, -(v1 - 1)), FIntExpChatRandomCharChangeUpperBound)
            local v3 = string.rep(Config.DOT_TEXT, v1 + v2)
            local u23_2 = {isVisibleInBubbleChat = false, isVisibleInChatWindow = true, isHiddenMessage = true}
            u23_2.prefixText = Config.LOCK_EMOJI .. " :"
            u23_2.text = v3
            u23_2.textChannel = a1.TextChannel
            u23_2.messageId = a1.MessageId
            u23_2.status = a1.Status
            u23_2.timestamp = a1.Timestamp
            u23_2.textChatMessageInstance = if not getFFlagExpChatTelemetryEventTrigger() then nil else a1

            local function v4()
                -- Line: 567
                -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (upval), u12 (upval)
                -- upvalues: isBorderlessBubbleChatEnabled (upval), u23_2 (val), getServerTimeNowMillis (upval)
                -- upvalues: FFlagExpChatEvictFloodcheckedFromWindowOrder (upval), u33 (upval), List (upval)
                -- upvalues: resolveChannelNameForMapOrder (upval), u37 (upval), Dictionary (upval), u13 (upval)
                -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), u28 (upval), u23 (upval)
                -- upvalues: FFlagExpChatRenderHistoricalMessages (upval), writeByMessageId (upval)
                -- upvalues: keepHistoricalFlag (upval), u32 (upval), u1 (upval), u63 (upval), HttpService (upval)
                -- upvalues: u60 (upval), u64 (upval), GetFFlagTextChatEnableUniverseChatTabs (upval), u67 (upval)
                -- upvalues: u36 (upval), FFlagExpChatMessagesStoreKeepInByMessageId (upval), u59 (upval), u89 (upval)
                -- upvalues: insertWindowMessageIdInOrder (upval), FFlagExpChatMessageHistoryExperiment (upval)
                -- upvalues: capHistoricalPrefix (upval), FFlagExpChatEnableV2ChatWindow (upval), u83 (upval)
                -- upvalues: u88 (upval), updateNextMessageComponent (upval), u87 (upval)
                -- upvalues: repopulateMessageComponents (upval)
                local v1, v2, v3, v4, v5, v6
                local v7 = if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18

                if isBorderlessBubbleChatEnabled() then
                    local v8 = v7 and v7[u23_2.messageId]
                    v1 = u23_2
                    local bubbleChatReceivedAtMillis = v8 and v8.bubbleChatReceivedAtMillis
                        or getServerTimeNowMillis()
                    v1.bubbleChatReceivedAtMillis = bubbleChatReceivedAtMillis
                end

                if v7 and v7[u23_2.messageId] then
                    local u85, userId_2

                    if not FFlagExpChatEvictFloodcheckedFromWindowOrder then
                        if not FFlagExpChatRenderHistoricalMessages then
                            writeByMessageId(u23_2.messageId, u23_2)
                        else
                            writeByMessageId(u23_2.messageId, keepHistoricalFlag(u23_2))
                        end

                        if not FFlagExpChatMessagesStoreMemoryCleanup and u23_2.userId then
                            userId_2 = u23_2.userId

                            function u85(a1) -- Line: 642; upvalues: u23_2 (upval), List (upval)
                                if not a1 then
                                    return nil
                                end

                                local v1 = nil

                                for i, v in ipairs(a1) do
                                    if v.messageId == u23_2.messageId then
                                        v1 = i
                                        break
                                    end
                                end

                                if v1 then
                                    return List.set(a1, v1, u23_2)
                                end

                                return a1
                            end

                            if FFlagExpChatMessagesStoreUseProxy then
                                v2 = u85(u28[userId_2])
                                u28[userId_2] = v2

                                return
                            end

                            u23(function(a1) -- Line: 384; upvalues: u85 (val), userId_2 (val), Dictionary (upval)
                                local v1 = u85(a1[userId_2])

                                if v1 == nil then
                                    return Dictionary.removeKey(a1, userId_2)
                                end

                                return Dictionary.join(
                                    a1,
                                    {[userId_2] = v1}
                                )
                            end)
                        end

                        return
                    end

                    if u23_2.status ~= Enum.TextChatMessageStatus.Floodchecked
                        and u23_2.status ~= Enum.TextChatMessageStatus.MessageTooLong then
                        if not FFlagExpChatRenderHistoricalMessages then
                            writeByMessageId(u23_2.messageId, u23_2)
                        else
                            writeByMessageId(u23_2.messageId, keepHistoricalFlag(u23_2))
                        end

                        if not FFlagExpChatMessagesStoreMemoryCleanup and u23_2.userId then
                            userId_2 = u23_2.userId

                            function u85(a1) -- Line: 642; upvalues: u23_2 (upval), List (upval)
                                if not a1 then
                                    return nil
                                end

                                local v1 = nil

                                for i, v in ipairs(a1) do
                                    if v.messageId == u23_2.messageId then
                                        v1 = i
                                        break
                                    end
                                end

                                if v1 then
                                    return List.set(a1, v1, u23_2)
                                end

                                return a1
                            end

                            if FFlagExpChatMessagesStoreUseProxy then
                                v2 = u85(u28[userId_2])
                                u28[userId_2] = v2

                                return
                            end

                            u23(function(a1) -- Line: 384; upvalues: u85 (val), userId_2 (val), Dictionary (upval)
                                local v1 = u85(a1[userId_2])

                                if v1 == nil then
                                    return Dictionary.removeKey(a1, userId_2)
                                end

                                return Dictionary.join(
                                    a1,
                                    {[userId_2] = v1}
                                )
                            end)
                        end

                        return
                    end

                    u33(function(a1) -- Line: 584; upvalues: List (upval), u23_2 (upval)
                        return List.filter(
                            a1,
                            function(a1) -- Line: 585; upvalues: u23_2 (upval)
                                return a1 ~= u23_2.messageId
                            end
                        )
                    end)

                    local u41 = resolveChannelNameForMapOrder(u23_2, u23_2.channelNameOverride)

                    if u41 then
                        u37(function(a1)
                            -- Line: 592
                            -- upvalues: u41 (val), List (upval), u23_2 (upval), Dictionary (upval)
                            local v1 = a1[u41]

                            if not v1 then
                                return a1
                            end

                            return Dictionary.join(
                                a1,
                                {
                                    [u41] = List.filter(
                                        v1,
                                        function(a1) -- Line: 597; upvalues: u23_2 (upval)
                                            return a1 ~= u23_2.messageId
                                        end
                                    ),
                                }
                            )
                        end)
                    end

                    local messageId = u23_2.messageId

                    if not FFlagExpChatMessagesStoreUseProxy then
                        u13(function(a1) -- Line: 300; upvalues: Dictionary (upval), messageId (val)
                            return Dictionary.removeKey(a1, messageId)
                        end)
                    else
                        u18[messageId] = nil
                    end

                    if u23_2.userId then
                        local userId = u23_2.userId

                        local function u57(a1)
                            -- Line: 609
                            -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), List (upval), u23_2 (upval)
                            local v1

                            if not a1 then
                                return nil
                            end

                            if #(if not FFlagExpChatMessagesStoreMemoryCleanup then
                                List.filter(
                                    a1,
                                    function(a1) -- Line: 619; upvalues: u23_2 (upval)
                                        return a1.messageId ~= u23_2.messageId
                                    end
                                )
                            else
                                List.filter(
                                    a1,
                                    function(a1) -- Line: 615; upvalues: u23_2 (upval)
                                        return a1 ~= u23_2.messageId
                                    end
                                ))
                                == 0 then
                                return nil
                            end

                            return v1
                        end

                        if FFlagExpChatMessagesStoreUseProxy then
                            v3 = u57(u28[userId])
                            u28[userId] = v3

                            return
                        end

                        u23(function(a1) -- Line: 384; upvalues: u57 (val), userId (val), Dictionary (upval)
                            local v1 = u57(a1[userId])

                            if v1 == nil then
                                return Dictionary.removeKey(a1, userId)
                            end

                            return Dictionary.join(
                                a1,
                                {[userId] = v1}
                            )
                        end)
                    end

                    return
                end

                if FFlagExpChatRenderHistoricalMessages then
                    v1 = u23_2
                    v2 = u32(false)
                    local isVisibleInChatWindow = false

                    if v1.isHistorical == true then
                        isVisibleInChatWindow = v1.isVisibleInChatWindow

                        if isVisibleInChatWindow then
                            isVisibleInChatWindow = false
                            v3 = #v2

                            if u1.messageLimit <= v3 then
                                v4 = v2[1]
                                v5 = if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18
                                v6 = v5 and v5[v4]
                                v3 = false

                                if v6 ~= nil then
                                    v3 = v6.isHistorical == true
                                end

                                isVisibleInChatWindow = not v3
                            end
                        end
                    end

                    if isVisibleInChatWindow then
                        return
                    end
                end

                local userId_3 = u23_2.userId
                local partOrModel = u23_2.partOrModel

                if not userId_3 and partOrModel then
                    userId_3 = u63(false)[partOrModel]

                    if not userId_3 then
                        userId_3 = HttpService:GenerateGUID(false)
                        u60(function(a1) -- Line: 681; upvalues: Dictionary (upval), userId_3 (ref), partOrModel (val)
                            return Dictionary.join(
                                a1,
                                {[userId_3] = partOrModel}
                            )
                        end)

                        u64(function(a1) -- Line: 688; upvalues: Dictionary (upval), partOrModel (val), userId_3 (ref)
                            return Dictionary.join(
                                a1,
                                {[partOrModel] = userId_3}
                            )
                        end)
                    end
                end

                local u153 = if userId_3 == u23_2.userId then
                    u23_2
                else
                    Dictionary.join(
                        u23_2,
                        {userId = userId_3}
                    )
                local channelNameOverride = nil

                if not GetFFlagTextChatEnableUniverseChatTabs() then
                    if u153.textChannel then
                        channelNameOverride = if u153.textChannel.Name == "RBXSystem" then
                            "RBXGeneral"
                        else
                            if not GetFFlagTextChatEnableUniverseChatTabs() then
                                u153.textChannel.Name
                            else
                                if u67(false) then u153.textChannel.Name else "RBXGeneral"
                    end
                elseif u153.channelNameOverride then
                    channelNameOverride = u153.channelNameOverride
                elseif u153.textChannel then
                    channelNameOverride = if u153.textChannel.Name == "RBXSystem" then
                        "RBXGeneral"
                    else
                        if not GetFFlagTextChatEnableUniverseChatTabs() then
                            u153.textChannel.Name
                        else
                            if u67(false) then u153.textChannel.Name else "RBXGeneral"
                end

                if u153.isVisibleInChatWindow then
                    v4 = u32(false)
                    v5 = channelNameOverride and u36(false)[channelNameOverride] or {}
                    v6 = #v4

                    if u1.messageLimit <= v6 then
                        local u191 = v4[1]
                        local u206 = v7

                        if u206 then
                            u206 = v7[u191]
                        end

                        if u206 then
                            if not FFlagExpChatMessagesStoreKeepInByMessageId then
                                if not FFlagExpChatMessagesStoreUseProxy then
                                    u13(function(a1) -- Line: 300; upvalues: Dictionary (upval), u191 (val)
                                        return Dictionary.removeKey(a1, u191)
                                    end)
                                else
                                    u18[u191] = nil
                                end
                            end

                            if u206.userId then
                                local userId_4 = u206.userId

                                local function u219(a1)
                                    -- Line: 735
                                    -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), List (upval)
                                    -- upvalues: u191 (val), u59 (upval), u206 (val), u64 (upval), Dictionary (upval)
                                    -- upvalues: u60 (upval)
                                    if not a1 then
                                        return nil
                                    end

                                    local v1 = if not FFlagExpChatMessagesStoreMemoryCleanup then
                                        List.filter(
                                            a1,
                                            function(a1) -- Line: 745; upvalues: u191 (upval)
                                                return a1.messageId ~= u191
                                            end
                                        )
                                    else
                                        List.filter(
                                            a1,
                                            function(a1) -- Line: 741; upvalues: u191 (upval)
                                                return a1 ~= u191
                                            end
                                        )

                                    if #v1 ~= 0 then
                                        return v1
                                    end

                                    local v2 = u59(false)

                                    if v2[u206.userId] then
                                        local u26 = v2[u206.userId]
                                        u64(function(a1) -- Line: 756; upvalues: Dictionary (upval), u26 (val)
                                            return Dictionary.removeKey(a1, u26)
                                        end)

                                        u60(function(a1) -- Line: 760; upvalues: Dictionary (upval), u206 (upval)
                                            return Dictionary.removeKey(a1, u206.userId)
                                        end)
                                    end

                                    return nil
                                end

                                if not FFlagExpChatMessagesStoreUseProxy then
                                    u23(function(a1)
                                        -- Line: 384
                                        -- upvalues: u219 (val), userId_4 (val), Dictionary (upval)
                                        local v1 = u219(a1[userId_4])

                                        if v1 == nil then
                                            return Dictionary.removeKey(a1, userId_4)
                                        end

                                        return Dictionary.join(
                                            a1,
                                            {[userId_4] = v1}
                                        )
                                    end)
                                else
                                    local v9 = u219(u28[userId_4])
                                    u28[userId_4] = v9
                                end
                            end

                            u33(function(a1) -- Line: 772; upvalues: List (upval)
                                return List.removeIndex(a1, 1)
                            end)

                            if FFlagExpChatMessagesStoreMemoryCleanup then
                                u89[u191] = nil
                            end
                        end
                    end

                    if channelNameOverride then
                        v6 = #v5

                        if u1.messageLimit <= v6 then
                            local u250 = v5[1]

                            if u250 then
                                u37(function(a1)
                                    -- Line: 786
                                    -- upvalues: channelNameOverride (ref), List (upval), Dictionary (upval)
                                    return Dictionary.join(
                                        a1,
                                        {
                                            [channelNameOverride] = List.removeIndex(
                                                a1[channelNameOverride] or {},
                                                1
                                            ),
                                        }
                                    )
                                end)

                                if v7 and v7[u250] then
                                    if not FFlagExpChatMessagesStoreUseProxy then
                                        u13(function(a1) -- Line: 300; upvalues: Dictionary (upval), u250 (val)
                                            return Dictionary.removeKey(a1, u250)
                                        end)
                                    else
                                        u18[u250] = nil
                                    end
                                end

                                if FFlagExpChatMessagesStoreMemoryCleanup then
                                    u89[u250] = nil
                                end
                            end
                        end
                    end
                end

                writeByMessageId(u153.messageId, u153)

                if u153.userId then
                    local userId_5 = u153.userId

                    local function u282(a1)
                        -- Line: 808
                        -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), u153 (val), List (upval)
                        local v1 = a1 or {}
                        local v2 = false

                        if not FFlagExpChatMessagesStoreMemoryCleanup then
                            for i, v in ipairs(v1) do
                                if v.messageId == u153.messageId then
                                    v2 = true
                                    break
                                end
                            end
                        else
                            for i2, i3 in ipairs(v1) do
                                if i3 == u153.messageId then
                                    if false then
                                        return List.append(v1, if not FFlagExpChatMessagesStoreMemoryCleanup then u153 else u153.messageId)
                                    end

                                    return v1
                                end
                            end
                        end

                        if not v2 then
                            return List.append(v1, if not FFlagExpChatMessagesStoreMemoryCleanup then u153 else u153.messageId)
                        end

                        return v1
                    end

                    if not FFlagExpChatMessagesStoreUseProxy then
                        u23(function(a1) -- Line: 384; upvalues: u282 (val), userId_5 (val), Dictionary (upval)
                            local v1 = u282(a1[userId_5])

                            if v1 == nil then
                                return Dictionary.removeKey(a1, userId_5)
                            end

                            return Dictionary.join(
                                a1,
                                {[userId_5] = v1}
                            )
                        end)
                    else
                        v6 = u282(u28[userId_5])
                        u28[userId_5] = v6
                    end
                end

                local u292 = false

                if u153.isVisibleInChatWindow then
                    u33(function(a1)
                        -- Line: 842
                        -- upvalues: insertWindowMessageIdInOrder (upval), u153 (val), u292 (ref)
                        -- upvalues: FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval)
                        local v1 = insertWindowMessageIdInOrder(a1, u153.messageId, u153.isHistorical)
                        u292 = u292 or v1[#v1] ~= u153.messageId

                        if not FFlagExpChatMessageHistoryExperiment then
                            return v1
                        end

                        local v2 = capHistoricalPrefix(v1, u153)
                        u292 = u292 or #v2 < #v1

                        return v2
                    end)

                    if channelNameOverride then
                        u37(function(a1)
                            -- Line: 856
                            -- upvalues: channelNameOverride (ref), insertWindowMessageIdInOrder (upval), u153 (val)
                            -- upvalues: u292 (ref), FFlagExpChatMessageHistoryExperiment (upval)
                            -- upvalues: capHistoricalPrefix (upval), Dictionary (upval)
                            local v1 = a1[channelNameOverride] or {}
                            local v2 = insertWindowMessageIdInOrder(v1, u153.messageId, u153.isHistorical)
                            u292 = u292 or v2[#v2] ~= u153.messageId

                            if FFlagExpChatMessageHistoryExperiment then
                                v2 = capHistoricalPrefix(v2, u153)
                            end

                            return Dictionary.join(
                                a1,
                                {[channelNameOverride] = v2}
                            )
                        end)
                    end

                    if FFlagExpChatEnableV2ChatWindow then
                        v5 = u83(false)
                        v6 = true

                        if v5 ~= nil then
                            v6 = channelNameOverride == v5
                        end

                        if v6 then
                            local messageId_3 = u153.messageId

                            if u292 then
                                if not u87 then
                                    repopulateMessageComponents()
                                else
                                    u88 = true
                                end
                            elseif not u88 then
                                updateNextMessageComponent(messageId_3)
                            elseif not u87 then
                                repopulateMessageComponents()
                            else
                                u88 = true
                            end
                        end
                    end
                end
            end

            if FFlagExpChatMessagesStoreBatch then
                SignalsExperimental.batch(v4)
                return
            end

            v4()
        end,
        handleHiddenMessagesCleared = function()
            -- Line: 1410
            -- upvalues: FFlagExpChatClearHiddenMessagesPostAgeCheck (upval), forEachByMessageId (val)
            -- upvalues: Dictionary (upval), FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u12 (val), u33 (val)
            -- upvalues: List (upval), u37 (val)
            if not FFlagExpChatClearHiddenMessagesPostAgeCheck then
                return
            end

            forEachByMessageId(function(a1, a2) -- Line: 1417; upvalues: Dictionary (upval)
                if a2 and a2.isHiddenMessage then
                    return Dictionary.join(
                        a2,
                        {isVisibleInChatWindow = false}
                    )
                end

                return nil
            end)

            local function isNotHidden(a1)
                -- Line: 1424
                -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (upval), u12 (upval)
                -- types: a1: string
                local v1 = (if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18)[a1]
                return v1 and not v1.isHiddenMessage
            end

            u33(function(a1) -- Line: 1430; upvalues: List (upval), isNotHidden (val)
                return List.filter(a1, isNotHidden)
            end)

            u37(function(a1) -- Line: 1435; upvalues: Dictionary (upval), List (upval), isNotHidden (val)
                return Dictionary.map(
                    a1,
                    function(a1) -- Line: 1436; upvalues: List (upval), isNotHidden (upval)
                        return List.filter(a1, isNotHidden)
                    end
                )
            end)
        end,
        addSystemMessage = function(a1, a2, a3, a4, a5, a6)
            -- Line: 1003
            -- upvalues: sanitizeForRichText (upval), GetFFlagExpChatSyntheticSystemMessageRichText (upval)
            -- upvalues: generateRichSystemMessageTextFormat (upval), FFlagExpChatDictation (upval), HttpService (upval)
            -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (val), u12 (val)
            -- upvalues: isBorderlessBubbleChatEnabled (upval), getServerTimeNowMillis (upval)
            -- upvalues: FFlagExpChatEvictFloodcheckedFromWindowOrder (upval), u33 (val), List (upval)
            -- upvalues: resolveChannelNameForMapOrder (val), u37 (val), Dictionary (upval), u13 (val)
            -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), u28 (val), u23 (val)
            -- upvalues: FFlagExpChatRenderHistoricalMessages (upval), writeByMessageId (val), keepHistoricalFlag (val)
            -- upvalues: u32 (val), u1 (val), u63 (val), u60 (val), u64 (val)
            -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval), u67 (val), u36 (val)
            -- upvalues: FFlagExpChatMessagesStoreKeepInByMessageId (upval), u59 (val), u89 (val)
            -- upvalues: insertWindowMessageIdInOrder (val), FFlagExpChatMessageHistoryExperiment (upval)
            -- upvalues: capHistoricalPrefix (val), FFlagExpChatEnableV2ChatWindow (upval), u83 (val), u88 (ref)
            -- upvalues: updateNextMessageComponent (ref), u87 (ref), repopulateMessageComponents (ref)
            -- upvalues: FFlagExpChatMessagesStoreBatch (upval), SignalsExperimental (upval)
            -- types: a1: string, a2: string, a3: string?, a4: function?, a5: boolean?, a6: userdata?
            local v1 = sanitizeForRichText(a1)
            local u28_2 = {
                prefixText = "",
                useTranslation = false,
                isVisibleInChatWindow = true,
                isVisibleInBubbleChat = false,
                shouldOverrideBubbleChatSettings = false,
                text = if not GetFFlagExpChatSyntheticSystemMessageRichText() then
                    v1
                else
                    generateRichSystemMessageTextFormat(v1, if not FFlagExpChatDictation then nil else a5, a4),
                messageId = HttpService:GenerateGUID(false),
            }
            u28_2.timestamp = DateTime.fromUnixTimestampMillis(workspace:GetServerTimeNow() * 1000)
            u28_2.status = Enum.TextChatMessageStatus.Success
            u28_2.textChannel = a6
            u28_2.channelNameOverride = if a6 == nil then a2 else nil
            u28_2.metadata = a3

            local function v2()
                -- Line: 567
                -- upvalues: FFlagExpChatMessagesStoreUseProxy (upval), u18 (upval), u12 (upval)
                -- upvalues: isBorderlessBubbleChatEnabled (upval), u28_2 (val), getServerTimeNowMillis (upval)
                -- upvalues: FFlagExpChatEvictFloodcheckedFromWindowOrder (upval), u33 (upval), List (upval)
                -- upvalues: resolveChannelNameForMapOrder (upval), u37 (upval), Dictionary (upval), u13 (upval)
                -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), u28 (upval), u23 (upval)
                -- upvalues: FFlagExpChatRenderHistoricalMessages (upval), writeByMessageId (upval)
                -- upvalues: keepHistoricalFlag (upval), u32 (upval), u1 (upval), u63 (upval), HttpService (upval)
                -- upvalues: u60 (upval), u64 (upval), GetFFlagTextChatEnableUniverseChatTabs (upval), u67 (upval)
                -- upvalues: u36 (upval), FFlagExpChatMessagesStoreKeepInByMessageId (upval), u59 (upval), u89 (upval)
                -- upvalues: insertWindowMessageIdInOrder (upval), FFlagExpChatMessageHistoryExperiment (upval)
                -- upvalues: capHistoricalPrefix (upval), FFlagExpChatEnableV2ChatWindow (upval), u83 (upval)
                -- upvalues: u88 (upval), updateNextMessageComponent (upval), u87 (upval)
                -- upvalues: repopulateMessageComponents (upval)
                local v1, v2, v3, v4, v5, v6
                local v7 = if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18

                if isBorderlessBubbleChatEnabled() then
                    local v8 = v7 and v7[u28_2.messageId]
                    v1 = u28_2
                    local bubbleChatReceivedAtMillis = v8 and v8.bubbleChatReceivedAtMillis
                        or getServerTimeNowMillis()
                    v1.bubbleChatReceivedAtMillis = bubbleChatReceivedAtMillis
                end

                if v7 and v7[u28_2.messageId] then
                    local u85, userId_2

                    if not FFlagExpChatEvictFloodcheckedFromWindowOrder then
                        if not FFlagExpChatRenderHistoricalMessages then
                            writeByMessageId(u28_2.messageId, u28_2)
                        else
                            writeByMessageId(u28_2.messageId, keepHistoricalFlag(u28_2))
                        end

                        if not FFlagExpChatMessagesStoreMemoryCleanup and u28_2.userId then
                            userId_2 = u28_2.userId

                            function u85(a1) -- Line: 642; upvalues: u28_2 (upval), List (upval)
                                if not a1 then
                                    return nil
                                end

                                local v1 = nil

                                for i, v in ipairs(a1) do
                                    if v.messageId == u28_2.messageId then
                                        v1 = i
                                        break
                                    end
                                end

                                if v1 then
                                    return List.set(a1, v1, u28_2)
                                end

                                return a1
                            end

                            if FFlagExpChatMessagesStoreUseProxy then
                                v2 = u85(u28[userId_2])
                                u28[userId_2] = v2

                                return
                            end

                            u23(function(a1) -- Line: 384; upvalues: u85 (val), userId_2 (val), Dictionary (upval)
                                local v1 = u85(a1[userId_2])

                                if v1 == nil then
                                    return Dictionary.removeKey(a1, userId_2)
                                end

                                return Dictionary.join(
                                    a1,
                                    {[userId_2] = v1}
                                )
                            end)
                        end

                        return
                    end

                    if u28_2.status ~= Enum.TextChatMessageStatus.Floodchecked
                        and u28_2.status ~= Enum.TextChatMessageStatus.MessageTooLong then
                        if not FFlagExpChatRenderHistoricalMessages then
                            writeByMessageId(u28_2.messageId, u28_2)
                        else
                            writeByMessageId(u28_2.messageId, keepHistoricalFlag(u28_2))
                        end

                        if not FFlagExpChatMessagesStoreMemoryCleanup and u28_2.userId then
                            userId_2 = u28_2.userId

                            function u85(a1) -- Line: 642; upvalues: u28_2 (upval), List (upval)
                                if not a1 then
                                    return nil
                                end

                                local v1 = nil

                                for i, v in ipairs(a1) do
                                    if v.messageId == u28_2.messageId then
                                        v1 = i
                                        break
                                    end
                                end

                                if v1 then
                                    return List.set(a1, v1, u28_2)
                                end

                                return a1
                            end

                            if FFlagExpChatMessagesStoreUseProxy then
                                v2 = u85(u28[userId_2])
                                u28[userId_2] = v2

                                return
                            end

                            u23(function(a1) -- Line: 384; upvalues: u85 (val), userId_2 (val), Dictionary (upval)
                                local v1 = u85(a1[userId_2])

                                if v1 == nil then
                                    return Dictionary.removeKey(a1, userId_2)
                                end

                                return Dictionary.join(
                                    a1,
                                    {[userId_2] = v1}
                                )
                            end)
                        end

                        return
                    end

                    u33(function(a1) -- Line: 584; upvalues: List (upval), u28_2 (upval)
                        return List.filter(
                            a1,
                            function(a1) -- Line: 585; upvalues: u28_2 (upval)
                                return a1 ~= u28_2.messageId
                            end
                        )
                    end)

                    local u41 = resolveChannelNameForMapOrder(u28_2, u28_2.channelNameOverride)

                    if u41 then
                        u37(function(a1)
                            -- Line: 592
                            -- upvalues: u41 (val), List (upval), u28_2 (upval), Dictionary (upval)
                            local v1 = a1[u41]

                            if not v1 then
                                return a1
                            end

                            return Dictionary.join(
                                a1,
                                {
                                    [u41] = List.filter(
                                        v1,
                                        function(a1) -- Line: 597; upvalues: u28_2 (upval)
                                            return a1 ~= u28_2.messageId
                                        end
                                    ),
                                }
                            )
                        end)
                    end

                    local messageId = u28_2.messageId

                    if not FFlagExpChatMessagesStoreUseProxy then
                        u13(function(a1) -- Line: 300; upvalues: Dictionary (upval), messageId (val)
                            return Dictionary.removeKey(a1, messageId)
                        end)
                    else
                        u18[messageId] = nil
                    end

                    if u28_2.userId then
                        local userId = u28_2.userId

                        local function u57(a1)
                            -- Line: 609
                            -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), List (upval), u28_2 (upval)
                            local v1

                            if not a1 then
                                return nil
                            end

                            if #(if not FFlagExpChatMessagesStoreMemoryCleanup then
                                List.filter(
                                    a1,
                                    function(a1) -- Line: 619; upvalues: u28_2 (upval)
                                        return a1.messageId ~= u28_2.messageId
                                    end
                                )
                            else
                                List.filter(
                                    a1,
                                    function(a1) -- Line: 615; upvalues: u28_2 (upval)
                                        return a1 ~= u28_2.messageId
                                    end
                                ))
                                == 0 then
                                return nil
                            end

                            return v1
                        end

                        if FFlagExpChatMessagesStoreUseProxy then
                            v3 = u57(u28[userId])
                            u28[userId] = v3

                            return
                        end

                        u23(function(a1) -- Line: 384; upvalues: u57 (val), userId (val), Dictionary (upval)
                            local v1 = u57(a1[userId])

                            if v1 == nil then
                                return Dictionary.removeKey(a1, userId)
                            end

                            return Dictionary.join(
                                a1,
                                {[userId] = v1}
                            )
                        end)
                    end

                    return
                end

                if FFlagExpChatRenderHistoricalMessages then
                    v1 = u28_2
                    v2 = u32(false)
                    local isVisibleInChatWindow = false

                    if v1.isHistorical == true then
                        isVisibleInChatWindow = v1.isVisibleInChatWindow

                        if isVisibleInChatWindow then
                            isVisibleInChatWindow = false
                            v3 = #v2

                            if u1.messageLimit <= v3 then
                                v4 = v2[1]
                                v5 = if not FFlagExpChatMessagesStoreUseProxy then u12(false) else u18
                                v6 = v5 and v5[v4]
                                v3 = false

                                if v6 ~= nil then
                                    v3 = v6.isHistorical == true
                                end

                                isVisibleInChatWindow = not v3
                            end
                        end
                    end

                    if isVisibleInChatWindow then
                        return
                    end
                end

                local userId_3 = u28_2.userId
                local partOrModel = u28_2.partOrModel

                if not userId_3 and partOrModel then
                    userId_3 = u63(false)[partOrModel]

                    if not userId_3 then
                        userId_3 = HttpService:GenerateGUID(false)
                        u60(function(a1) -- Line: 681; upvalues: Dictionary (upval), userId_3 (ref), partOrModel (val)
                            return Dictionary.join(
                                a1,
                                {[userId_3] = partOrModel}
                            )
                        end)

                        u64(function(a1) -- Line: 688; upvalues: Dictionary (upval), partOrModel (val), userId_3 (ref)
                            return Dictionary.join(
                                a1,
                                {[partOrModel] = userId_3}
                            )
                        end)
                    end
                end

                local u153 = if userId_3 == u28_2.userId then
                    u28_2
                else
                    Dictionary.join(
                        u28_2,
                        {userId = userId_3}
                    )
                local channelNameOverride = nil

                if not GetFFlagTextChatEnableUniverseChatTabs() then
                    if u153.textChannel then
                        channelNameOverride = if u153.textChannel.Name == "RBXSystem" then
                            "RBXGeneral"
                        else
                            if not GetFFlagTextChatEnableUniverseChatTabs() then
                                u153.textChannel.Name
                            else
                                if u67(false) then u153.textChannel.Name else "RBXGeneral"
                    end
                elseif u153.channelNameOverride then
                    channelNameOverride = u153.channelNameOverride
                elseif u153.textChannel then
                    channelNameOverride = if u153.textChannel.Name == "RBXSystem" then
                        "RBXGeneral"
                    else
                        if not GetFFlagTextChatEnableUniverseChatTabs() then
                            u153.textChannel.Name
                        else
                            if u67(false) then u153.textChannel.Name else "RBXGeneral"
                end

                if u153.isVisibleInChatWindow then
                    v4 = u32(false)
                    v5 = channelNameOverride and u36(false)[channelNameOverride] or {}
                    v6 = #v4

                    if u1.messageLimit <= v6 then
                        local u191 = v4[1]
                        local u206 = v7

                        if u206 then
                            u206 = v7[u191]
                        end

                        if u206 then
                            if not FFlagExpChatMessagesStoreKeepInByMessageId then
                                if not FFlagExpChatMessagesStoreUseProxy then
                                    u13(function(a1) -- Line: 300; upvalues: Dictionary (upval), u191 (val)
                                        return Dictionary.removeKey(a1, u191)
                                    end)
                                else
                                    u18[u191] = nil
                                end
                            end

                            if u206.userId then
                                local userId_4 = u206.userId

                                local function u219(a1)
                                    -- Line: 735
                                    -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), List (upval)
                                    -- upvalues: u191 (val), u59 (upval), u206 (val), u64 (upval), Dictionary (upval)
                                    -- upvalues: u60 (upval)
                                    if not a1 then
                                        return nil
                                    end

                                    local v1 = if not FFlagExpChatMessagesStoreMemoryCleanup then
                                        List.filter(
                                            a1,
                                            function(a1) -- Line: 745; upvalues: u191 (upval)
                                                return a1.messageId ~= u191
                                            end
                                        )
                                    else
                                        List.filter(
                                            a1,
                                            function(a1) -- Line: 741; upvalues: u191 (upval)
                                                return a1 ~= u191
                                            end
                                        )

                                    if #v1 ~= 0 then
                                        return v1
                                    end

                                    local v2 = u59(false)

                                    if v2[u206.userId] then
                                        local u26 = v2[u206.userId]
                                        u64(function(a1) -- Line: 756; upvalues: Dictionary (upval), u26 (val)
                                            return Dictionary.removeKey(a1, u26)
                                        end)

                                        u60(function(a1) -- Line: 760; upvalues: Dictionary (upval), u206 (upval)
                                            return Dictionary.removeKey(a1, u206.userId)
                                        end)
                                    end

                                    return nil
                                end

                                if not FFlagExpChatMessagesStoreUseProxy then
                                    u23(function(a1)
                                        -- Line: 384
                                        -- upvalues: u219 (val), userId_4 (val), Dictionary (upval)
                                        local v1 = u219(a1[userId_4])

                                        if v1 == nil then
                                            return Dictionary.removeKey(a1, userId_4)
                                        end

                                        return Dictionary.join(
                                            a1,
                                            {[userId_4] = v1}
                                        )
                                    end)
                                else
                                    local v9 = u219(u28[userId_4])
                                    u28[userId_4] = v9
                                end
                            end

                            u33(function(a1) -- Line: 772; upvalues: List (upval)
                                return List.removeIndex(a1, 1)
                            end)

                            if FFlagExpChatMessagesStoreMemoryCleanup then
                                u89[u191] = nil
                            end
                        end
                    end

                    if channelNameOverride then
                        v6 = #v5

                        if u1.messageLimit <= v6 then
                            local u250 = v5[1]

                            if u250 then
                                u37(function(a1)
                                    -- Line: 786
                                    -- upvalues: channelNameOverride (ref), List (upval), Dictionary (upval)
                                    return Dictionary.join(
                                        a1,
                                        {
                                            [channelNameOverride] = List.removeIndex(
                                                a1[channelNameOverride] or {},
                                                1
                                            ),
                                        }
                                    )
                                end)

                                if v7 and v7[u250] then
                                    if not FFlagExpChatMessagesStoreUseProxy then
                                        u13(function(a1) -- Line: 300; upvalues: Dictionary (upval), u250 (val)
                                            return Dictionary.removeKey(a1, u250)
                                        end)
                                    else
                                        u18[u250] = nil
                                    end
                                end

                                if FFlagExpChatMessagesStoreMemoryCleanup then
                                    u89[u250] = nil
                                end
                            end
                        end
                    end
                end

                writeByMessageId(u153.messageId, u153)

                if u153.userId then
                    local userId_5 = u153.userId

                    local function u282(a1)
                        -- Line: 808
                        -- upvalues: FFlagExpChatMessagesStoreMemoryCleanup (upval), u153 (val), List (upval)
                        local v1 = a1 or {}
                        local v2 = false

                        if not FFlagExpChatMessagesStoreMemoryCleanup then
                            for i, v in ipairs(v1) do
                                if v.messageId == u153.messageId then
                                    v2 = true
                                    break
                                end
                            end
                        else
                            for i2, i3 in ipairs(v1) do
                                if i3 == u153.messageId then
                                    if false then
                                        return List.append(v1, if not FFlagExpChatMessagesStoreMemoryCleanup then u153 else u153.messageId)
                                    end

                                    return v1
                                end
                            end
                        end

                        if not v2 then
                            return List.append(v1, if not FFlagExpChatMessagesStoreMemoryCleanup then u153 else u153.messageId)
                        end

                        return v1
                    end

                    if not FFlagExpChatMessagesStoreUseProxy then
                        u23(function(a1) -- Line: 384; upvalues: u282 (val), userId_5 (val), Dictionary (upval)
                            local v1 = u282(a1[userId_5])

                            if v1 == nil then
                                return Dictionary.removeKey(a1, userId_5)
                            end

                            return Dictionary.join(
                                a1,
                                {[userId_5] = v1}
                            )
                        end)
                    else
                        v6 = u282(u28[userId_5])
                        u28[userId_5] = v6
                    end
                end

                local u292 = false

                if u153.isVisibleInChatWindow then
                    u33(function(a1)
                        -- Line: 842
                        -- upvalues: insertWindowMessageIdInOrder (upval), u153 (val), u292 (ref)
                        -- upvalues: FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval)
                        local v1 = insertWindowMessageIdInOrder(a1, u153.messageId, u153.isHistorical)
                        u292 = u292 or v1[#v1] ~= u153.messageId

                        if not FFlagExpChatMessageHistoryExperiment then
                            return v1
                        end

                        local v2 = capHistoricalPrefix(v1, u153)
                        u292 = u292 or #v2 < #v1

                        return v2
                    end)

                    if channelNameOverride then
                        u37(function(a1)
                            -- Line: 856
                            -- upvalues: channelNameOverride (ref), insertWindowMessageIdInOrder (upval), u153 (val)
                            -- upvalues: u292 (ref), FFlagExpChatMessageHistoryExperiment (upval)
                            -- upvalues: capHistoricalPrefix (upval), Dictionary (upval)
                            local v1 = a1[channelNameOverride] or {}
                            local v2 = insertWindowMessageIdInOrder(v1, u153.messageId, u153.isHistorical)
                            u292 = u292 or v2[#v2] ~= u153.messageId

                            if FFlagExpChatMessageHistoryExperiment then
                                v2 = capHistoricalPrefix(v2, u153)
                            end

                            return Dictionary.join(
                                a1,
                                {[channelNameOverride] = v2}
                            )
                        end)
                    end

                    if FFlagExpChatEnableV2ChatWindow then
                        v5 = u83(false)
                        v6 = true

                        if v5 ~= nil then
                            v6 = channelNameOverride == v5
                        end

                        if v6 then
                            local messageId_3 = u153.messageId

                            if u292 then
                                if not u87 then
                                    repopulateMessageComponents()
                                else
                                    u88 = true
                                end
                            elseif not u88 then
                                updateNextMessageComponent(messageId_3)
                            elseif not u87 then
                                repopulateMessageComponents()
                            else
                                u88 = true
                            end
                        end
                    end
                end
            end

            if FFlagExpChatMessagesStoreBatch then
                SignalsExperimental.batch(v2)
                return
            end

            v2()
        end,
        getChannelTabsConfigurationEnabled = u67,
        setChannelTabsConfigurationEnabled = v2,
    }
end