-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.mountClientApp
-- Decompile time: 199.54 ms

local Chat = game:GetService("Chat")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local TextChatService = game:GetService("TextChatService")
local UserInputService = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")
local v1 = script:FindFirstAncestor("ExpChat")
local v2 = v1.Parent
local Promise = require(v2.Promise)
local Roact = require(v2.Roact)
local UIBlox = require(v2.UIBlox)
local ColorMode = require(v2.Foundation).Enums.ColorMode
local Dictionary = require(v2.llama).Dictionary
local v3 = require(v2.ExpChatShared)
local NotificationModalsManager = require(v2.NotificationModalsManager)
local v4 = require(v2.SharedFlags)
local Signals = require(v2.Signals)
local v5 = require(v2.AmpUpsell)
local AmpApiProvider = v5.AmpApiProvider
local AccessResponseEnum = v5.AmpEnums.AccessResponseEnum
local GetAdorneeStore = require(v1.Stores.GetAdorneeStore)
local GetMessagesStore = require(v1.Stores.GetMessagesStore)
local GetChannelTabsStore = require(v1.Stores.GetChannelTabsStore)
local GetTransparencyStore = require(v1.Stores.GetTransparencyStore)
local GetCharacterStore = require(v1.Stores.GetCharacterStore)
local GetChatConfigurationStore = require(v1.Stores.GetChatConfigurationStore)
local GetChatStatusStore = require(v1.Stores.GetChatStatusStore)
local GetChatModerationStore = require(v1.Stores.GetChatModerationStore)
local GetUserChatSettingsStore = require(v1.Stores.GetUserChatSettingsStore)
local GetGlobalMutedUsersStore = require(v1.Stores.GetGlobalMutedUsersStore)
local DictationSafetyReminder = require(v1.ChatInput.UI.ChatInputBar.Dictation.DictationSafetyReminder)
local DictationRateLimit = require(v1.ChatInput.UI.ChatInputBar.Dictation.DictationRateLimit)
local GetPresetChatStore = require(v1.Stores.GetPresetChatStore)
local GetChatTooltipStore = require(v1.Stores.GetChatTooltipStore)
local GetChatWindowStatusStore = require(v1.Stores.GetChatWindowStatusStore)
local initializePresetChat = require(v1.PresetChat.initializePresetChat)
local isMessageForOpenChannel = require(v1.isMessageForOpenChannel)
local FFlagExpChatPresetChatEnabled = v3.Flags.FFlagExpChatPresetChatEnabled
local FFlagExpChatPresetChatLoadTestEnabled = v3.Flags.FFlagExpChatPresetChatLoadTestEnabled
local FFlagExpChatUseUnifiedTooltipStore = v3.Flags.FFlagExpChatUseUnifiedTooltipStore
local getFFlagExpChatProtectedChatInternalAPIs = v4.getFFlagExpChatProtectedChatInternalAPIs
local FFlagExpChatDictationContinuousSafetyReminder = v4.FFlagExpChatDictationContinuousSafetyReminder
local FFlagExpChatDictationStopOnRateLimit = require(v1.Flags.FFlagExpChatDictationStopOnRateLimit)
local FFlagExpChatInitializeWindowFromGameSettings = v4.FFlagExpChatInitializeWindowFromGameSettings
local FFlagExpChatUseProximityStore = v4.FFlagExpChatUseProximityStore
local GetProximityStore = if not FFlagExpChatUseProximityStore then
    nil
else
    require(v1.Stores.GetProximityStore)
local Analytics = v3.Analytics
local countParticipantsInTextChannel = v3.countParticipantsInTextChannel
local App = require(script.Parent.App)
local u184 = v3.Logger:new("ExpChat/" .. script.Name)
local createDispatchBindableEvent = require(script.Parent.createDispatchBindableEvent)
local bindableEventQueue = require(v1.Events.bindableEventQueue)
local createStore = require(script.Parent.createStore)
local GetNameColor = require(script.Parent.GetNameColor)
local reportMessageReceived = require(script.Parent.reportMessageReceived)
local canPlatformEnableChat = require(script.Parent.canPlatformEnableChat)
local watchForErrors = v3.watchForErrors
local Commands = v3.Commands
local Actions = v1.Actions
local MarkChannelUnreadForIncomingMessage = require(Actions.MarkChannelUnreadForIncomingMessage)
local MarkChannelUnreadForSystemMessage = require(Actions.MarkChannelUnreadForSystemMessage)
local TextChannelCreated = v3.Actions.TextChannelCreated
local TextChannelRemoved = v3.Actions.TextChannelRemoved
local PlayerAdded = v3.Actions.PlayerAdded
local PlayerRemoved = v3.Actions.PlayerRemoved
local CharacterAdded = v3.Actions.CharacterAdded
local LocalCharacterLoaded = v3.Actions.LocalCharacterLoaded
local LocalTeamChanged = v3.Actions.LocalTeamChanged
local ClientAppLoaded = v3.Actions.ClientAppLoaded
local LastInputTypeChanged = require(Actions.LastInputTypeChanged)
local ChatTopBarButtonActivated = require(Actions.ChatTopBarButtonActivated)
local CommandAliasChanged = v3.Actions.CommandAliasChanged
local HumanoidDied = require(Actions.HumanoidDied)
local AdorneeAdded = require(Actions.AdorneeAdded)
local LegacyBubbleChatEnabledChanged = require(Actions.LegacyBubbleChatEnabledChanged)
local LegacyBubbleChatSettingsChanged = require(Actions.LegacyBubbleChatSettingsChanged)
local LocalTextChannelParticipantAdded = require(Actions.LocalTextChannelParticipantAdded)
local LocalTextChannelParticipantRemoved = v3.Actions.LocalTextChannelParticipantRemoved
local UniverseChatChannelAdded = require(Actions.UniverseChatChannelAdded)
local UniverseChatChannelSelected = v3.Actions.UniverseChatChannelSelected
local displaySystemMessage = require(v1.displaySystemMessage)
local sanitizeForRichText = require(v1.sanitizeForRichText)
local generateRichSystemMessageTextFormat = require(v1.generateRichSystemMessageTextFormat)
local summaryMessageRichText = require(v1.summaryMessageRichText)
local TextChatMessageChatActionType = require(v1.TextChatMessageChatActionType)
local getExperienceChatVisualConfig = require(v1.getExperienceChatVisualConfig)
local getOtherDisplayNameInWhisperChannel = require(v1.getOtherDisplayNameInWhisperChannel)
local handleChannelWelcomeMessage = require(v1.handleChannelWelcomeMessage)
local isPlayerVerified = require(v1.isPlayerVerified)
local isChatRegionLocked = require(v1.isChatRegionLocked)
local isUserChatEnabled = require(v1.isUserChatEnabled)
local canOnlyChatInRegion = require(v1.canOnlyChatInRegion)
local shouldSendHighFrequencyTelemetry = require(v1.shouldSendHighFrequencyTelemetry)
local shouldShowFOMOUpsell = require(v1.shouldShowFOMOUpsell)
local shouldShowCrossAgeChatActivity = require(v1.shouldShowCrossAgeChatActivity)
local shouldSuppressUnreadForTabMetadata = require(v1.shouldSuppressUnreadForTabMetadata)
local ExpChatPerfTracker = require(v2.ChatUIPrimitives).Telemetry.ExpChatPerfTracker
local connectHistoryReplay = require(v1.connectHistoryReplay)
local createHistoryReplayReporter = require(v1.createHistoryReplayReporter)
local isHistoricalMessage = require(v1.isHistoricalMessage)
local whenFirstTrue = require(v1.whenFirstTrue)
local whenPresetAccessKnown = require(script.helpers.whenPresetAccessKnown)
local prefixWithPresetIcon = require(script.helpers.prefixWithPresetIcon)
local getChannelsWithKeptHistory = require(v1.getChannelsWithKeptHistory)
local FFlagExpChatPerfTrackerTabName = require(v2.ChatUIPrimitives).Flags.FFlagExpChatPerfTrackerTabName
local selectSelectedTabName = require(v1.selectSelectedTabName)
local v6 = v1.Flags
local getEngineFeatureFlagEnableDisplayBubble = require(v6.getEngineFeatureFlagEnableDisplayBubble)
local getFFlagUnreduxLastInputTypeChanged = require(v6.getFFlagUnreduxLastInputTypeChanged)
local getFFlagUseCharacterStore = v3.Flags.getFFlagUseCharacterStore
local GetFFlagExpChatSuppressWelcomeMessageTabUnread = v3.Flags.GetFFlagExpChatSuppressWelcomeMessageTabUnread
local getFFlagExpChatTelemetryEventTrigger = require(v1.Flags.getFFlagExpChatTelemetryEventTrigger)
local FFlagExpChatWindowStatusEventFixes = require(v6.FFlagExpChatWindowStatusEventFixes)
local v7 = game:DefineFastInt("ExpChatMessageResponseThrottlePermyriad", 0)
local u386 = game:DefineFastInt("ExpChatMessageResponseUserSamplePermyriad", 0)
local u392 = game:DefineFastInt("ExpChatHiddenMessagesPromptThresholdLowerBound", 10)
local u398 = game:DefineFastInt("ExpChatHiddenMessagesPromptThresholdUpperBound", 45)
local FFlagExpChatEnableFOMOUpsell = require(v6.FFlagExpChatEnableFOMOUpsell)
local FFlagExpChatClearHiddenMessagesPostAgeCheck = require(v6.FFlagExpChatClearHiddenMessagesPostAgeCheck)
local FFlagEnableInExpChatSummaryOnLua = require(v6.FFlagEnableInExpChatSummaryOnLua)
local FFlagExpChatEnableCrossAgeChatActivity = require(v6.FFlagExpChatEnableCrossAgeChatActivity)
local FFlagExpChatUnreadTabIndicatorV2Window = require(v6.FFlagExpChatUnreadTabIndicatorV2Window)
local u419 = game:DefineFastFlag("ExpChatOnlyWakeTextForSelectedTab", false)
local FFlagExpChatFixOutgoingUniverseChatBubble = require(v6.FFlagExpChatFixOutgoingUniverseChatBubble)
local FFlagExpChatHistoricalMessagesUnibarUnread = v4.FFlagExpChatHistoricalMessagesUnibarUnread
local FFlagExpChatRenderHistoricalMessages = v4.FFlagExpChatRenderHistoricalMessages
local FFlagExpChatReportHistoryReplayed = v4.FFlagExpChatReportHistoryReplayed
local FFlagExpChatUseAdorneeStore = v4.FFlagExpChatUseAdorneeStore
local FFlagExpChatUseChannelTabsStore = v4.FFlagExpChatUseChannelTabsStore
local FFlagExpChatUseChatConfigStore = v4.FFlagExpChatUseChatConfigStore
local FFlagEnableModerateChatRemoteEvent = v4.FFlagEnableModerateChatRemoteEvent
local FFlagLuaSupportMicroGamepadPreferredInput = v4.FFlagLuaSupportMicroGamepadPreferredInput
local FFlagEnableClientSummarySystemMessageOnLua = v4.FFlagEnableClientSummarySystemMessageOnLua
local GetFFlagTextChatEnableUniverseChatTabs = v3.Flags.GetFFlagTextChatEnableUniverseChatTabs
local u440 = game:DefineFastFlag("ExpChatRemoveSpaceFromTeamPrefix", false)
local FFlagAIRephraseSettingEnabled = v4.FFlagAIRephraseSettingEnabled
local FFlagChatSummariesSettingEnabled = v4.FFlagChatSummariesSettingEnabled
local FFlagEnableGlobalChat3pSummaryLuaApps = require(v6.FFlagEnableGlobalChat3pSummaryLuaApps)
local FFlagExpChatEnableGlobalChatSummarySystemMessage = require(v6.FFlagExpChatEnableGlobalChatSummarySystemMessage)
local u454 = game:DefineFastFlag("ExpChatSuppressGlobalSummaryTabUnread", false)
local FFlagExpChatRefactorEnabledMessageLogic = require(v6.FFlagExpChatRefactorEnabledMessageLogic)
local FFlagExpChatMEUpdatedSystemMessage = require(v6.FFlagExpChatMEUpdatedSystemMessage)
local FStringExpChatChatWithTFAmpFeatureName = require(v6.FStringExpChatChatWithTFAmpFeatureName)
local FStringExpChatChatWithTFAmpNameSpace = require(v6.FStringExpChatChatWithTFAmpNameSpace)
local ExpChatNewSystemMessagesExperimentation = require(v2.SocialExperiments).ExpChatNewSystemMessagesExperimentation
local ExpChatGlobalTabDefaultExperimentation = require(v2.SocialExperiments).ExpChatGlobalTabDefaultExperimentation
local isGlobalTabFirst = require(v1.isGlobalTabFirst)
local getGlobalWelcomeMessageKey = require(v1.getGlobalWelcomeMessageKey)
local FFlagExpChatGlobalTabDefault = require(v6.FFlagExpChatGlobalTabDefault)
local FFlagExpChatStickyTabs = v4.FFlagExpChatStickyTabs
local FFlagChatTranslationReadsUserGameSettings = v4.FFlagChatTranslationReadsUserGameSettings
local StickyTabObserver = require(v1.StickyTabs.StickyTabObserver)

function getChatTranslationEnabled()
    -- Line: 179
    -- upvalues: FFlagChatTranslationReadsUserGameSettings (val), TextChatService (val)
    local success, err = pcall(function()
        -- Line: 180
        -- upvalues: FFlagChatTranslationReadsUserGameSettings (upval), TextChatService (upval)
        if FFlagChatTranslationReadsUserGameSettings then
            return UserSettings().GameSettings.ChatTranslationEnabled
        end

        return TextChatService.ChatTranslationEnabled
    end)
    return success and err
end

local u492 = {
    eventName = "MessageResponse",
    description = "When a client receives a text chat message through TextChatService.",
    links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/social/message_response.proto",
    backends = {"EventIngest"},
    throttlingPercentage = v7,
}
u492.lastUpdated = {25, 10, 8}
local v8 = script.helpers
local setUpConfigurationObjects = require(v8.setUpConfigurationObjects)
local setUpClientSettings = require(v8.setUpClientSettings)
local waitForFirst = require(v8.waitForFirst)
local shouldFilterGlobalMessage = require(v8.shouldFilterGlobalMessage)
local hasUserSelectedTab = require(v8.hasUserSelectedTab)
local writeVirtualSystemMessage = require(v8.writeVirtualSystemMessage)
local shouldSkipHistoricalMessage = require(v1.shouldSkipHistoricalMessage)
local context = v3.context
local reportVersionLoaded = require(script.reportVersionLoaded)
local Version = v3.Version
local AtomicBinding = require(v1.AtomicBinding)
local ChatEnabledSystemMessage = require(script.SystemMessages.ChatEnabledSystemMessage)

local function watchPlayersService(a1, a2, a3)
    -- Line: 215
    -- upvalues: u184 (val), isPlayerVerified (val), PlayerAdded (val), Players (val), LocalTeamChanged (val)
    -- upvalues: FFlagExpChatUseAdorneeStore (val), context (val), AdorneeAdded (val), HumanoidDied (val)
    -- upvalues: AtomicBinding (val), waitForFirst (val), LocalCharacterLoaded (val), getFFlagUseCharacterStore (val)
    -- upvalues: CharacterAdded (val), Promise (val), displaySystemMessage (val)
    -- upvalues: FFlagExpChatWindowStatusEventFixes (val), GetChatWindowStatusStore (val), TextChatService (val)
    -- upvalues: PlayerRemoved (val)
    u184:trace("Watching Players service")

    local u8 = {}

    local function onPlayerAdded(a1)
        -- Line: 219
        -- upvalues: u184 (upval), isPlayerVerified (upval), a2 (val), PlayerAdded (upval), Players (upval)
        -- upvalues: LocalTeamChanged (upval), FFlagExpChatUseAdorneeStore (upval), context (upval)
        -- upvalues: AdorneeAdded (upval), HumanoidDied (upval), AtomicBinding (upval), waitForFirst (upval)
        -- upvalues: LocalCharacterLoaded (upval), getFFlagUseCharacterStore (upval), CharacterAdded (upval), u8 (val)
        -- types: a1: userdata
        u184:trace("Player added: {} {}", a1.Name, (tostring(a1.UserId)))
        a2:dispatch((PlayerAdded(a1.UserId, a1.Name, a1.DisplayName, if not isPlayerVerified(a1) then nil else true)))

        if a1 == Players.LocalPlayer then
            u184:trace("Found local player")

            ;(a1:GetPropertyChangedSignal("Team")):Connect(function()
                -- Line: 228
                -- upvalues: a2 (upval), LocalTeamChanged (upval), a1 (val)
                a2:dispatch((LocalTeamChanged(a1.Team)))
            end)
        end

        local function getHumanoidBinding()
            -- Line: 233
            -- upvalues: a1 (val), FFlagExpChatUseAdorneeStore (upval), context (upval), a2 (upval)
            -- upvalues: AdorneeAdded (upval), HumanoidDied (upval), AtomicBinding (upval)
            return (AtomicBinding.new(
                {humanoid = "Humanoid", humanoidRootPart = "HumanoidRootPart"},
                function(a1_2)
                    -- Line: 236
                    -- upvalues: a1 (upval), FFlagExpChatUseAdorneeStore (upval), context (upval), a2 (upval)
                    -- upvalues: AdorneeAdded (upval), HumanoidDied (upval)
                    local root = a1_2.root
                    local humanoid = a1_2.humanoid
                    local humanoidRootPart = a1_2.humanoidRootPart

                    if humanoid:IsA("Humanoid") and humanoidRootPart:IsA("BasePart") then
                        if root and humanoidRootPart and a1.Character == root then
                            if not FFlagExpChatUseAdorneeStore then
                                a2:dispatch((AdorneeAdded(a1.UserId, root, humanoid)))
                            else
                                context.adorneeStore.handleAdorneeAdded(a1.UserId, root, humanoid)
                            end
                        end

                        local u38 = humanoid.Died:Connect(function()
                            -- Line: 250
                            -- upvalues: FFlagExpChatUseAdorneeStore (upval), context (upval), a1 (upval), a2 (upval)
                            -- upvalues: HumanoidDied (upval)
                            if FFlagExpChatUseAdorneeStore then
                                context.adorneeStore.handleHumanoidDied(a1.UserId)
                                return
                            end

                            a2:dispatch((HumanoidDied(a1.UserId)))
                        end)

                        return function() -- Line: 258; upvalues: u38 (val)
                            if u38 then
                                u38:Disconnect()
                            end
                        end
                    end

                    return function() -- Line: 269
                    end
                end
            ))
        end

        local u50 = AtomicBinding.new(
            {humanoid = "Humanoid", humanoidRootPart = "HumanoidRootPart"},
            function(a1_2)
                -- Line: 236
                -- upvalues: a1 (val), FFlagExpChatUseAdorneeStore (upval), context (upval), a2 (upval)
                -- upvalues: AdorneeAdded (upval), HumanoidDied (upval)
                local root = a1_2.root
                local humanoid = a1_2.humanoid
                local humanoidRootPart = a1_2.humanoidRootPart

                if humanoid:IsA("Humanoid") and humanoidRootPart:IsA("BasePart") then
                    if root and humanoidRootPart and a1.Character == root then
                        if not FFlagExpChatUseAdorneeStore then
                            a2:dispatch((AdorneeAdded(a1.UserId, root, humanoid)))
                        else
                            context.adorneeStore.handleAdorneeAdded(a1.UserId, root, humanoid)
                        end
                    end

                    local u38 = humanoid.Died:Connect(function()
                        -- Line: 250
                        -- upvalues: FFlagExpChatUseAdorneeStore (upval), context (upval), a1 (upval), a2 (upval)
                        -- upvalues: HumanoidDied (upval)
                        if FFlagExpChatUseAdorneeStore then
                            context.adorneeStore.handleHumanoidDied(a1.UserId)
                            return
                        end

                        a2:dispatch((HumanoidDied(a1.UserId)))
                    end)

                    return function() -- Line: 258; upvalues: u38 (val)
                        if u38 then
                            u38:Disconnect()
                        end
                    end
                end

                return function() -- Line: 269
                end
            end
        )

        local function onCharacterAdded(a1_2)
            -- Line: 280
            -- upvalues: waitForFirst (upval), a1 (val), u184 (upval), Players (upval), a2 (upval)
            -- upvalues: LocalCharacterLoaded (upval), getFFlagUseCharacterStore (upval), context (upval)
            -- upvalues: CharacterAdded (upval), u50 (val)
            -- types: a1_2: userdata
            if not a1_2.Parent then
                waitForFirst(a1_2.AncestryChanged, a1.CharacterAdded)
            end

            if a1.Character == a1_2 and a1_2.Parent then
                if a1 == Players.LocalPlayer then
                    u184:debug("Local character loaded: {}", a1_2.Name)
                    a2:dispatch((LocalCharacterLoaded(a1_2)))
                end

                if not getFFlagUseCharacterStore() then
                    a2:dispatch((CharacterAdded(a1.UserId, a1_2)))
                else
                    context.characterStore.handleCharacterAdded(a1.UserId, a1_2)
                end

                u50:bindRoot(a1_2)

                return
            end

            u184:debug("Mismatched or unparented character in onCharacterAdded for {}", (tostring(a1.UserId)))
        end

        if a1.Character then
            onCharacterAdded(a1.Character)
        end

        local v1 = a1.CharacterAdded:Connect(onCharacterAdded)
        local v2 = a1.CharacterRemoving:Connect(function(a1) -- Line: 304; upvalues: u50 (val); types: a1: userdata
            u50:unbindRoot(a1)
        end)

        if not u8[a1.UserId] then
            local v3 = {v1, v2}
            u8[a1.UserId] = v3
        end
    end

    for k, v in pairs(Players:GetPlayers()) do
        if v:IsA("Player") then
            onPlayerAdded(v)
        end
    end

    Players.PlayerAdded:Connect(function(a1_2)
        -- Line: 322
        -- upvalues: onPlayerAdded (val), Players (upval), Promise (upval), displaySystemMessage (upval), a1 (val)
        -- upvalues: u184 (upval)
        -- types: a1_2: userdata
        onPlayerAdded(a1_2)

        if Players.LocalPlayer then
            ((Promise.try(function() -- Line: 326; upvalues: a1_2 (val), Players (upval)
                return a1_2:IsFriendsWithAsync(Players.LocalPlayer.UserId)
            end)):andThen(function(a1_3) -- Line: 329; upvalues: displaySystemMessage (upval), a1_2 (val), a1 (upval)
                if a1_3 then
                    displaySystemMessage(
                        "InGame.UnknownNamespace.GameChat.FriendChatNotifier.JoinMessage",
                        {RBX_NAME = a1_2.DisplayName},
                        "Roblox.Notification.Friend.Joined",
                        a1.translator,
                        a1.defaultSystemTextChannel
                    )
                end
            end)):catch(function(a1) -- Line: 340; upvalues: u184 (upval)
                u184:error("Could not fetch friendship status. Error: {}", (tostring(a1)))
            end)
        end
    end)

    Players.PlayerRemoving:Connect(function(a1)
        -- Line: 355
        -- upvalues: u184 (upval), FFlagExpChatWindowStatusEventFixes (upval), Players (upval)
        -- upvalues: GetChatWindowStatusStore (upval), TextChatService (upval), a2 (val), PlayerRemoved (upval)
        -- upvalues: a3 (val), FFlagExpChatUseAdorneeStore (upval), context (upval), getFFlagUseCharacterStore (upval)
        -- upvalues: u8 (val)
        local v1
        u184:trace("Player removed: {} {}", a1.Name, (tostring(a1.UserId)))

        if FFlagExpChatWindowStatusEventFixes and a1 == Players.LocalPlayer then
            local v2
            v1, v2 = GetChatWindowStatusStore(false).flushFinalDuration(os.clock())

            if v2 then
                TextChatService:SendExpChatWindowStatusChange(v1.closedDuration, v1.openDuration, v1.backgroundIdleDuration, v1.textIdleDuration)
            end
        end

        a2:dispatch((PlayerRemoved(a1.UserId)))
        a3.handlePlayerRemoved(a1.UserId)

        if FFlagExpChatUseAdorneeStore then
            context.adorneeStore.handlePlayerRemoved(a1.UserId)
        end

        if getFFlagUseCharacterStore() then
            context.characterStore.handlePlayerRemoved(a1.UserId)
        end

        v1 = u8[a1.UserId]

        if v1 then
            for i, v in ipairs(v1) do
                v:Disconnect()
            end

            u8[a1.UserId] = nil
        end
    end)
end

local u540 = {}

function u540.canUserChatAsync(a1) -- Line: 419; upvalues: Chat (val)
    return Chat:CanUserChatAsync(a1)
end

local function u543(a1)
    -- Line: 424
    -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (val), u184 (val), FFlagEnableInExpChatSummaryOnLua (val)
    -- upvalues: generateRichSystemMessageTextFormat (val), UIBlox (val)
    local v1

    if not getFFlagExpChatProtectedChatInternalAPIs() then
        u184:trace("System OnIncomingMessage started: {} {}", a1.PrefixText, a1.Text)
    else
        u184:trace("System OnIncomingMessage started: PrefixTextInternal: {} TextInternal: {}", a1.PrefixTextInternal, a1.TextInternal)
    end

    local TextChatMessageProperties = Instance.new("TextChatMessageProperties")

    if not FFlagEnableInExpChatSummaryOnLua then
        local format = string.format
        local TextInternal_3 = if not getFFlagExpChatProtectedChatInternalAPIs() then
            a1.Text
        else
            a1.TextInternal
        v1 = format("<font color=\"#%s\">%s</font>", if not string.find(a1.Metadata, "Error") then UIBlox.App.Style.Colors.LightGrey:ToHex() else UIBlox.App.Style.Colors.Red:ToHex(), TextInternal_3)
    else
        v1 = generateRichSystemMessageTextFormat(if not getFFlagExpChatProtectedChatInternalAPIs() then a1.Text else a1.TextInternal, not not string.find(a1.Metadata, "Error"))
    end

    TextChatMessageProperties.Text = v1
    u184:trace("System OnIncomingMessage finished: {} {}", TextChatMessageProperties.PrefixText, TextChatMessageProperties.Text)

    return TextChatMessageProperties
end

return function(a1)
    -- Line: 453
    -- upvalues: u184 (val), Dictionary (val), u540 (val), TextChatService (val), createStore (val)
    -- upvalues: createDispatchBindableEvent (val), bindableEventQueue (val), watchForErrors (val), context (val)
    -- upvalues: FFlagExpChatUseAdorneeStore (val), GetAdorneeStore (val), FFlagExpChatUseProximityStore (val)
    -- upvalues: GetProximityStore (val), GetMessagesStore (val), FFlagExpChatUseChannelTabsStore (val)
    -- upvalues: GetChannelTabsStore (val), GetFFlagExpChatSuppressWelcomeMessageTabUnread (val), u419 (val)
    -- upvalues: isMessageForOpenChannel (val), GetTransparencyStore (val), displaySystemMessage (val)
    -- upvalues: writeVirtualSystemMessage (val), FFlagExpChatUseChatConfigStore (val), GetChatConfigurationStore (val)
    -- upvalues: GetChatStatusStore (val), GetGlobalMutedUsersStore (val), getFFlagUseCharacterStore (val)
    -- upvalues: GetCharacterStore (val), Analytics (val), getFFlagUnreduxLastInputTypeChanged (val)
    -- upvalues: UserInputService (val), LastInputTypeChanged (val), u543 (val), Chat (val)
    -- upvalues: setUpConfigurationObjects (val), setUpClientSettings (val)
    -- upvalues: FFlagExpChatInitializeWindowFromGameSettings (val), ChatTopBarButtonActivated (val), Players (val)
    -- upvalues: FFlagExpChatRenderHistoricalMessages (val), isHistoricalMessage (val)
    -- upvalues: shouldSkipHistoricalMessage (val), getFFlagExpChatProtectedChatInternalAPIs (val)
    -- upvalues: ExpChatPerfTracker (val), FFlagExpChatPerfTrackerTabName (val), selectSelectedTabName (val)
    -- upvalues: reportMessageReceived (val), handleChannelWelcomeMessage (val)
    -- upvalues: FFlagExpChatUnreadTabIndicatorV2Window (val), MarkChannelUnreadForIncomingMessage (val)
    -- upvalues: FFlagExpChatDictationStopOnRateLimit (val), DictationRateLimit (val)
    -- upvalues: shouldSuppressUnreadForTabMetadata (val), MarkChannelUnreadForSystemMessage (val)
    -- upvalues: sanitizeForRichText (val), shouldSendHighFrequencyTelemetry (val), u386 (val), u492 (val)
    -- upvalues: TextChannelCreated (val), GetNameColor (val), u440 (val), getOtherDisplayNameInWhisperChannel (val)
    -- upvalues: FFlagExpChatDictationContinuousSafetyReminder (val), DictationSafetyReminder (val)
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), ExpChatNewSystemMessagesExperimentation (val)
    -- upvalues: summaryMessageRichText (val), FFlagExpChatEnableGlobalChatSummarySystemMessage (val), u454 (val)
    -- upvalues: FFlagEnableInExpChatSummaryOnLua (val), FFlagEnableClientSummarySystemMessageOnLua (val)
    -- upvalues: TextChannelRemoved (val), TextChatMessageChatActionType (val)
    -- upvalues: FFlagEnableGlobalChat3pSummaryLuaApps (val), FFlagAIRephraseSettingEnabled (val)
    -- upvalues: FFlagChatSummariesSettingEnabled (val), RobloxReplicatedStorage (val), GetUserChatSettingsStore (val)
    -- upvalues: getChannelsWithKeptHistory (val), whenFirstTrue (val), FFlagExpChatReportHistoryReplayed (val)
    -- upvalues: createHistoryReplayReporter (val), connectHistoryReplay (val)
    -- upvalues: FFlagExpChatHistoricalMessagesUnibarUnread (val), countParticipantsInTextChannel (val)
    -- upvalues: FFlagExpChatGlobalTabDefault (val), FFlagExpChatFixOutgoingUniverseChatBubble (val)
    -- upvalues: FFlagExpChatStickyTabs (val), StickyTabObserver (val), LocalTextChannelParticipantAdded (val)
    -- upvalues: LocalTextChannelParticipantRemoved (val), FFlagExpChatUseUnifiedTooltipStore (val)
    -- upvalues: GetChatTooltipStore (val), ExpChatGlobalTabDefaultExperimentation (val), UniverseChatChannelAdded (val)
    -- upvalues: isGlobalTabFirst (val), hasUserSelectedTab (val), UniverseChatChannelSelected (val)
    -- upvalues: getGlobalWelcomeMessageKey (val), shouldFilterGlobalMessage (val), HttpService (val)
    -- upvalues: LegacyBubbleChatEnabledChanged (val), LegacyBubbleChatSettingsChanged (val)
    -- upvalues: getEngineFeatureFlagEnableDisplayBubble (val), Commands (val), CommandAliasChanged (val), Promise (val)
    -- upvalues: watchPlayersService (val), UIBlox (val), ColorMode (val), Roact (val), App (val)
    -- upvalues: getFFlagExpChatTelemetryEventTrigger (val), ClientAppLoaded (val), StarterGui (val)
    -- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (val), reportVersionLoaded (val), Version (val)
    -- upvalues: ChatEnabledSystemMessage (val), FFlagExpChatMEUpdatedSystemMessage (val)
    -- upvalues: FFlagExpChatPresetChatEnabled (val), whenPresetAccessKnown (val), GetPresetChatStore (val)
    -- upvalues: prefixWithPresetIcon (val), isChatRegionLocked (val), canPlatformEnableChat (val)
    -- upvalues: FFlagExpChatRefactorEnabledMessageLogic (val), FStringExpChatChatWithTFAmpFeatureName (val)
    -- upvalues: FStringExpChatChatWithTFAmpNameSpace (val), AmpApiProvider (val), AccessResponseEnum (val)
    -- upvalues: canOnlyChatInRegion (val), u392 (val), u398 (val), isUserChatEnabled (val)
    -- upvalues: FFlagExpChatEnableFOMOUpsell (val), shouldShowFOMOUpsell (val)
    -- upvalues: FFlagExpChatEnableCrossAgeChatActivity (val), shouldShowCrossAgeChatActivity (val)
    -- upvalues: FFlagEnableModerateChatRemoteEvent (val), getExperienceChatVisualConfig (val)
    -- upvalues: GetChatModerationStore (val), Signals (val), NotificationModalsManager (val)
    -- upvalues: FFlagExpChatPresetChatLoadTestEnabled (val), initializePresetChat (val)
    -- upvalues: FFlagExpChatClearHiddenMessagesPostAgeCheck (val)
    -- types: a1: table
    local LocalPlayer_3
    u184:trace("mountClientApp started")

    local u837 = Dictionary.join(u540, a1)
    local textChatService = u837.textChatService

    if not textChatService then
        textChatService = TextChatService
    end

    local u393 = createStore()
    createDispatchBindableEvent(u393)
    bindableEventQueue:flush()
    watchForErrors(game:GetService("ScriptContext"), u837.script, false)

    context.translator = u837.translator
    context.store = u393

    if FFlagExpChatUseAdorneeStore then
        context.adorneeStore = GetAdorneeStore(false)
    end

    if FFlagExpChatUseProximityStore then
        context.proximityStore = GetProximityStore(false)
    end

    local u846 = GetMessagesStore(false)
    local u825 = if not FFlagExpChatUseChannelTabsStore then nil else GetChannelTabsStore(false)
    local u857 = u846 ~= nil
    local u57 = {messagesStore = u846, channelTabsStore = u825, store = u393}
    u57.suppressWelcomeMessageTabUnread = GetFFlagExpChatSuppressWelcomeMessageTabUnread()

    function u57.resetTextTransparency(a1)
        -- Line: 487
        -- upvalues: u419 (upval), isMessageForOpenChannel (upval), u393 (val), GetTransparencyStore (upval)
        -- types: a1: string
        if not u419 or isMessageForOpenChannel(u393:getState(), nil, a1) then
            GetTransparencyStore(false).resetTextTransparency()
        end
    end

    local function showWelcomeSystemMessage(a1, a2)
        -- Line: 495
        -- upvalues: u857 (val), displaySystemMessage (upval), u837 (ref), writeVirtualSystemMessage (upval), u57 (val)
        -- types: a1: table, a2: userdata?
        if not u857 then
            displaySystemMessage(a1.key, a1.args, a1.metadata, u837.translator, a2)
            return
        end

        if not a2 then
            return
        end

        local success, err = pcall(function() -- Line: 506; upvalues: u837 (upval), a1 (val)
            return u837.translator:FormatByKey(a1.key, a1.args)
        end)

        if success and type(err) == "string" and err ~= "" then
            writeVirtualSystemMessage(
                u57,
                {
                    text = err,
                    channelName = a2.Name,
                    metadata = a1.metadata,
                    textChannel = a2,
                }
            )
        end
    end

    local function showVirtualChatEnabledSystemMessage(a1, a2, a3)
        -- Line: 519
        -- upvalues: u837 (ref), writeVirtualSystemMessage (upval), u57 (val)
        -- types: a1: string, a3: string
        local defaultSystemTextChannel = u837.defaultSystemTextChannel

        if not defaultSystemTextChannel then
            return
        end

        local success, err = pcall(function() -- Line: 524; upvalues: u837 (upval), a1 (val), a2 (val)
            return u837.translator:FormatByKey(a1, a2)
        end)

        if not success or type(err) ~= "string" or err == "" then
            err = a3
        end

        writeVirtualSystemMessage(
            u57,
            {
                channelName = "RBXGeneral",
                metadata = "Roblox.ChatEnabled.Info",
                text = err,
                textChannel = defaultSystemTextChannel,
            }
        )
    end

    local u79 = if not FFlagExpChatUseChatConfigStore then nil else GetChatConfigurationStore(false)
    local u887 = GetChatStatusStore(false)
    context.messagesStore = u846
    context.globalMutedUsersStore = GetGlobalMutedUsersStore(false)

    if getFFlagUseCharacterStore() then
        context.characterStore = GetCharacterStore(false)
    end

    if u837.analytics then
        Analytics.with(u837.analytics)
    end

    if not getFFlagUnreduxLastInputTypeChanged() then
        UserInputService.LastInputTypeChanged:Connect(function(a1)
            -- Line: 554
            -- upvalues: u393 (val), LastInputTypeChanged (upval)
            u393:dispatch((LastInputTypeChanged(a1)))
        end)
    end

    if not u837.defaultSystemTextChannel then
        (Chat:GetPropertyChangedSignal("IsAutoMigrated")):Once(function()
            -- Line: 562
            -- upvalues: textChatService (val), u837 (ref), u543 (upval)
            local RBXSystem = textChatService:FindFirstChild("RBXSystem", true)

            if RBXSystem and RBXSystem:IsA("TextChannel") then
                u837.defaultSystemTextChannel = RBXSystem
                RBXSystem.OnIncomingMessage = u543
            end
        end)
    else
        u837.defaultSystemTextChannel.OnIncomingMessage = u543
    end

    setUpConfigurationObjects(u393, u837)
    setUpClientSettings(u393)

    if FFlagExpChatInitializeWindowFromGameSettings then
        u393:dispatch((ChatTopBarButtonActivated((UserSettings()).GameSettings.ChatVisible)))
    end

    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer then
        (LocalPlayer:GetPropertyChangedSignal("Team")):Connect(function()
            -- Line: 579
            -- upvalues: LocalPlayer (val), displaySystemMessage (upval), u837 (ref)
            local Team = LocalPlayer.Team

            if Team then
                displaySystemMessage(
                    "InGame.UnknownNamespace.GameChat_TeamChat_NowInTeam",
                    {RBX_NAME = Team.Name},
                    "Roblox.Team.Success.NowInTeam",
                    u837.translator,
                    u837.defaultSystemTextChannel
                )
            end
        end)
    end

    local u167 = {
        [Enum.TextChatMessageStatus.Floodchecked] = {
            key = "CoreScripts.TextChat.MessageStatus.Warning.Floodchecked",
            metadata = "Roblox.MessageStatus.Warning.Floodchecked",
        },
    }
    u167[Enum.TextChatMessageStatus.TextFilterFailed] = {
        key = "CoreScripts.TextChat.MessageStatus.Warning.TextFilterFailed",
        metadata = "Roblox.MessageStatus.Warning.TextFilterFailed",
    }
    u167[Enum.TextChatMessageStatus.InvalidPrivacySettings] = {
        key = "CoreScripts.TextChat.MessageStatus.Warning.InvalidPrivacySettings",
        metadata = "Roblox.MessageStatus.Warning.InvalidPrivacySettings",
    }
    u167[Enum.TextChatMessageStatus.MessageTooLong] = {
        key = "CoreScripts.TextChat.MessageStatus.Warning.MessageTooLong",
        metadata = "Roblox.MessageStatus.Warning.MessageTooLong",
    }
    u167[Enum.TextChatMessageStatus.ModerationTimeout] = {
        key = "CoreScripts.TextChat.MessageStatus.Warning.ModerationTimeout",
        metadata = "Roblox.MessageStatus.Warning.ModerationTimeout",
    }
    u167[Enum.TextChatMessageStatus.Unknown] = {
        key = "CoreScripts.TextChat.MessageStatus.Warning.Unknown",
        metadata = "Roblox.MessageStatus.Warning.Unknown",
    }

    local function processHistoricalMessage(a1, a2, a3)
        -- Line: 625
        -- upvalues: LocalPlayer (val), u846 (val)
        -- types: a1: userdata, a2: string?, a3: boolean?
        local v1 = false

        if LocalPlayer ~= nil then
            v1 = false

            if a1.TextSource ~= nil then
                v1 = a1.TextSource.UserId == LocalPlayer.UserId
            end
        end

        u846.handleIncomingOrOutgoingMessage(a1, v1, a2, a3, true)
    end

    local function _processIncomingMessageCore(a1, a2, a3)
        -- Line: 642
        -- upvalues: FFlagExpChatRenderHistoricalMessages (upval), isHistoricalMessage (upval), LocalPlayer (val)
        -- upvalues: u846 (val), shouldSkipHistoricalMessage (upval), getFFlagExpChatProtectedChatInternalAPIs (upval)
        -- upvalues: u184 (upval), ExpChatPerfTracker (upval), FFlagExpChatPerfTrackerTabName (upval)
        -- upvalues: selectSelectedTabName (upval), u393 (val), reportMessageReceived (upval)
        -- upvalues: handleChannelWelcomeMessage (upval), showWelcomeSystemMessage (val), u419 (upval)
        -- upvalues: isMessageForOpenChannel (upval), GetTransparencyStore (upval)
        -- upvalues: FFlagExpChatUseChannelTabsStore (upval), u825 (val), FFlagExpChatUnreadTabIndicatorV2Window (upval)
        -- upvalues: MarkChannelUnreadForIncomingMessage (upval), u167 (val)
        -- upvalues: FFlagExpChatDictationStopOnRateLimit (upval), DictationRateLimit (upval), u837 (ref)
        -- upvalues: GetFFlagExpChatSuppressWelcomeMessageTabUnread (upval), shouldSuppressUnreadForTabMetadata (upval)
        -- upvalues: MarkChannelUnreadForSystemMessage (upval), textChatService (val), sanitizeForRichText (upval)
        -- upvalues: displaySystemMessage (upval), shouldSendHighFrequencyTelemetry (upval), u386 (upval)
        -- upvalues: Analytics (upval), u492 (upval)
        -- types: a1: userdata, a2: string?, a3: boolean?
        local v1

        if FFlagExpChatRenderHistoricalMessages and isHistoricalMessage(a1) then
            local v2 = false

            if LocalPlayer ~= nil then
                v2 = false

                if a1.TextSource ~= nil then
                    v2 = a1.TextSource.UserId == LocalPlayer.UserId
                end
            end

            u846.handleIncomingOrOutgoingMessage(a1, v2, a2, a3, true)

            return
        end

        if shouldSkipHistoricalMessage(a1) then
            return
        end

        if not getFFlagExpChatProtectedChatInternalAPIs() then
            u184:debug("Incoming MessageReceived Status: {} Text: {}", a1.Status.Name, a1.Text)
        else
            u184:debug("Incoming MessageReceived Status: {} TextInternal: {}", a1.Status.Name, a1.TextInternal)
        end

        if (a1.TextSource and a1.TextSource.UserId or "UNKNOWN_TEXT_SOURCE_USER_ID")
            ~= (LocalPlayer and LocalPlayer.UserId or "UNKNOWN_LOCAL_USER_ID") then
            ExpChatPerfTracker.start(
                ExpChatPerfTracker.Events.MessageReceiveToWindowRenderInterval,
                {messageId = a1.MessageId},
                if not FFlagExpChatPerfTrackerTabName then
                    nil
                else
                    {tabName = selectSelectedTabName(u393:getState())}
            )
        end

        if LocalPlayer then
            reportMessageReceived(LocalPlayer.UserId, a1)
        end

        if LocalPlayer and a1.TextSource and a1.TextSource.UserId ~= LocalPlayer.UserId then
            local v3 = handleChannelWelcomeMessage(a1, LocalPlayer)

            if v3 then
                showWelcomeSystemMessage(v3, a1.TextChannel)
            end
        end

        local TextSource = LocalPlayer
            and a1.TextSource and a1.TextSource.UserId == LocalPlayer.UserId
        local v4 = true

        if u419 then
            v4 = isMessageForOpenChannel(u393:getState(), a1, a2)
        end

        u846.handleIncomingOrOutgoingMessage(a1, TextSource, a2, a3)

        if v4 then
            GetTransparencyStore(false).resetTextTransparency()
        end

        if not FFlagExpChatUseChannelTabsStore then
            if FFlagExpChatUnreadTabIndicatorV2Window then
                u393:dispatch((MarkChannelUnreadForIncomingMessage(a1, TextSource, a2, a3)))
            end
        elseif u825 then
            u825.handleIncomingOrOutgoingMessage(a1, TextSource, a2)
        elseif FFlagExpChatUnreadTabIndicatorV2Window then
            u393:dispatch((MarkChannelUnreadForIncomingMessage(a1, TextSource, a2, a3)))
        end

        local u203 = u167[a1.Status]
        local v5 = nil

        if FFlagExpChatDictationStopOnRateLimit then
            local onIncomingMessage = DictationRateLimit.onIncomingMessage

            if onIncomingMessage(a1, LocalPlayer and LocalPlayer.UserId) then
                v1 = DictationRateLimit.getStoppedMessage(u837.translator)

                if v1 ~= "" then
                    v5 = v1
                end
            end
        end

        if u203 then
            local v6

            if not FFlagExpChatDictationStopOnRateLimit then
                local success_2, err_2 = pcall(function() -- Line: 741; upvalues: u837 (upval), u203 (val)
                    return u837.translator:FormatByKey(u203.key)
                end)
                v1 = success_2
                v6 = err_2
            elseif not v5 then
                local success, err = pcall(function() -- Line: 736; upvalues: u837 (upval), u203 (val)
                    return u837.translator:FormatByKey(u203.key)
                end)
                v1 = success
                v6 = err
            else
                v1 = true
                v6 = v5
            end

            local v7 = v1 and v6 and v6 ~= ""

            if not a2 or not v7 then
                local defaultSystemTextChannel = u837.defaultSystemTextChannel

                if a2 then
                    local v8 = textChatService:FindFirstChild(a2)

                    if v8 and v8:IsA("TextChannel") then
                        defaultSystemTextChannel = v8
                    end
                end

                if not FFlagExpChatDictationStopOnRateLimit or not v5 or not defaultSystemTextChannel then
                    displaySystemMessage(u203.key, nil, u203.metadata, u837.translator, defaultSystemTextChannel)
                else
                    defaultSystemTextChannel:DisplaySystemMessage(sanitizeForRichText(v5), u203.metadata)
                end
            else
                u846.addSystemMessage(v6, a2, if not GetFFlagExpChatSuppressWelcomeMessageTabUnread() then nil else u203.metadata)

                if not FFlagExpChatUseChannelTabsStore or not u825 then
                    if FFlagExpChatUnreadTabIndicatorV2Window then
                        u393:dispatch((MarkChannelUnreadForSystemMessage(v6, a2, if not GetFFlagExpChatSuppressWelcomeMessageTabUnread() then nil else u203.metadata)))
                    end
                elseif not GetFFlagExpChatSuppressWelcomeMessageTabUnread()
                    or not shouldSuppressUnreadForTabMetadata(u203.metadata) then
                    u825.markChannelUnread(a2)
                elseif FFlagExpChatUnreadTabIndicatorV2Window then
                    u393:dispatch((MarkChannelUnreadForSystemMessage(v6, a2, if not GetFFlagExpChatSuppressWelcomeMessageTabUnread() then nil else u203.metadata)))
                end
            end
        end

        if shouldSendHighFrequencyTelemetry(u386) then
            Analytics:TelemetryLogEvent(
                u492,
                {messageStatus = a1.Status.Name},
                {
                    Enum.TelemetryStandardizedField.AddOsInfo,
                    Enum.TelemetryStandardizedField.AddUniverseId,
                    Enum.TelemetryStandardizedField.AddPlaceId,
                }
            )
        end
    end

    local function processIncomingMessage(a1, a2)
        -- Line: 804
        -- upvalues: _processIncomingMessageCore (val)
        -- types: a1: userdata, a2: string?
        _processIncomingMessageCore(a1, a2, nil)
    end

    local function processIncomingMessageWithOptions(a1, a2)
        -- Line: 810
        -- upvalues: _processIncomingMessageCore (val)
        -- types: a1: userdata, a2: table?
        _processIncomingMessageCore(a1, a2 and a2.channelNameOverride, a2 and a2.isUniverseChat)
    end

    local function handleMessageReceived(a1)
        -- Line: 818
        -- upvalues: u393 (val), TextChannelCreated (upval), textChatService (val), GetNameColor (upval)
        -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (upval), u184 (upval), Players (upval), u440 (upval)
        -- upvalues: LocalPlayer (val), getOtherDisplayNameInWhisperChannel (upval), u837 (ref)
        -- upvalues: shouldSkipHistoricalMessage (upval), FFlagExpChatDictationContinuousSafetyReminder (upval)
        -- upvalues: DictationSafetyReminder (upval), GetFFlagTextChatEnableUniverseChatTabs (upval)
        -- upvalues: _processIncomingMessageCore (val), ExpChatPerfTracker (upval)
        -- upvalues: FFlagExpChatPerfTrackerTabName (upval), selectSelectedTabName (upval)
        -- upvalues: reportMessageReceived (upval), handleChannelWelcomeMessage (upval), showWelcomeSystemMessage (val)
        -- upvalues: u846 (val), GetTransparencyStore (upval), FFlagExpChatUseChannelTabsStore (upval), u825 (val)
        -- upvalues: FFlagExpChatUnreadTabIndicatorV2Window (upval), MarkChannelUnreadForIncomingMessage (upval)
        -- upvalues: FFlagExpChatDictationStopOnRateLimit (upval), DictationRateLimit (upval)
        -- upvalues: sanitizeForRichText (upval), displaySystemMessage (upval), shouldSendHighFrequencyTelemetry (upval)
        -- upvalues: u386 (upval), Analytics (upval), u492 (upval)
        -- types: a1: userdata
        u393:dispatch((TextChannelCreated(a1)))

        local Enabled = false
        local ChannelTabsConfiguration = textChatService:FindFirstChildOfClass("ChannelTabsConfiguration")

        if ChannelTabsConfiguration then
            Enabled = ChannelTabsConfiguration.Enabled
        end

        if string.find(a1.Name, "RBXGeneral") then
            function a1.OnIncomingMessage(a1)
                -- Line: 828
                -- upvalues: GetNameColor (upval), getFFlagExpChatProtectedChatInternalAPIs (upval)
                local TextChatMessageProperties = Instance.new("TextChatMessageProperties")

                if a1.TextSource then
                    local v1 = GetNameColor(a1.TextSource.UserId)

                    if not a1.ChatWindowMessageProperties then
                        local PrefixTextInternal = if not getFFlagExpChatProtectedChatInternalAPIs() then
                            a1.PrefixText
                        else
                            a1.PrefixTextInternal
                        TextChatMessageProperties.PrefixText = string.format("<font color=\"#%s\">%s</font>", v1:ToHex(), PrefixTextInternal)
                    end
                end

                return TextChatMessageProperties
            end
        elseif string.find(a1.Name, "^RBXTeam") then
            function a1.OnIncomingMessage(a1)
                -- Line: 845
                -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (upval), u184 (upval), Players (upval)
                -- upvalues: u440 (upval), Enabled (ref)
                local PrefixTextInternal = if not getFFlagExpChatProtectedChatInternalAPIs() then
                    a1.PrefixText
                else
                    a1.PrefixTextInternal

                if not getFFlagExpChatProtectedChatInternalAPIs() then
                    u184:trace("Team OnIncomingMessage started: {} {}", PrefixTextInternal, a1.Text)
                else
                    u184:trace("Team OnIncomingMessage started: PrefixTextInternal: {} TextInternal: {}", PrefixTextInternal, a1.TextInternal)
                end

                local TextChatMessageProperties = Instance.new("TextChatMessageProperties")

                if Players.LocalPlayer then
                    local Color = Players.LocalPlayer.TeamColor.Color
                    local v1 = if not u440 then
                        if not Enabled then "[Team] " else ""
                    else
                        if not Enabled then
                            if not (#(PrefixTextInternal or "") > 0) then "[Team]" else "[Team] "
                        else
                            ""
                    TextChatMessageProperties.PrefixText = string.format("<font color=\"#%s\">%s%s</font>", Color:ToHex(), v1, PrefixTextInternal)
                end

                u184:trace("Team OnIncomingMessage finished: {} {}", TextChatMessageProperties.PrefixText, TextChatMessageProperties.Text)

                return TextChatMessageProperties
            end
        elseif string.find(a1.Name, "^RBXWhisper") and LocalPlayer then
            function a1.OnIncomingMessage(a1_2)
                -- Line: 882
                -- upvalues: getOtherDisplayNameInWhisperChannel (upval), a1 (val), LocalPlayer (upval), Enabled (ref)
                -- upvalues: u837 (upval), GetNameColor (upval), getFFlagExpChatProtectedChatInternalAPIs (upval)
                local TextSource = a1_2.TextSource

                if TextSource then
                    local v1 = getOtherDisplayNameInWhisperChannel(a1, LocalPlayer)

                    if v1 then
                        local v2 = nil

                        if not Enabled then
                            v2 = if TextSource.UserId ~= LocalPlayer.UserId then
                                u837.translator:FormatByKey(
                                    "CoreScripts.TextChat.WhisperChat.PrefixText.Incoming",
                                    {RBX_NAME = v1}
                                )
                            else
                                u837.translator:FormatByKey(
                                    "CoreScripts.TextChat.WhisperChat.PrefixText.Outgoing",
                                    {RBX_NAME = v1}
                                )
                        end

                        local TextChatMessageProperties = Instance.new("TextChatMessageProperties")
                        local v3 = GetNameColor(TextSource.UserId)
                        local format = string.format
                        local v4 = v3:ToHex()
                        local PrefixTextInternal = if not getFFlagExpChatProtectedChatInternalAPIs() then
                            a1_2.PrefixText
                        else
                            a1_2.PrefixTextInternal
                        TextChatMessageProperties.PrefixText = format("%s<font color=\"#%s\">%s</font>", if not v2 then "" else v2 .. " ", v4, PrefixTextInternal)

                        return TextChatMessageProperties
                    end
                end

                return nil
            end
        end

        a1.MessageReceived:Connect(function(a1)
            -- Line: 921
            -- upvalues: shouldSkipHistoricalMessage (upval), FFlagExpChatDictationContinuousSafetyReminder (upval)
            -- upvalues: DictationSafetyReminder (upval), GetFFlagTextChatEnableUniverseChatTabs (upval)
            -- upvalues: _processIncomingMessageCore (upval), getFFlagExpChatProtectedChatInternalAPIs (upval)
            -- upvalues: u184 (upval), LocalPlayer (upval), ExpChatPerfTracker (upval)
            -- upvalues: FFlagExpChatPerfTrackerTabName (upval), selectSelectedTabName (upval), u393 (upval)
            -- upvalues: reportMessageReceived (upval), handleChannelWelcomeMessage (upval)
            -- upvalues: showWelcomeSystemMessage (upval), u846 (upval), GetTransparencyStore (upval)
            -- upvalues: FFlagExpChatUseChannelTabsStore (upval), u825 (upval)
            -- upvalues: FFlagExpChatUnreadTabIndicatorV2Window (upval), MarkChannelUnreadForIncomingMessage (upval)
            -- upvalues: FFlagExpChatDictationStopOnRateLimit (upval), DictationRateLimit (upval), u837 (upval)
            -- upvalues: sanitizeForRichText (upval), displaySystemMessage (upval)
            -- upvalues: shouldSendHighFrequencyTelemetry (upval), u386 (upval), Analytics (upval), u492 (upval)
            if shouldSkipHistoricalMessage(a1) then
                return
            end

            if FFlagExpChatDictationContinuousSafetyReminder then
                DictationSafetyReminder.onIncomingMessage(a1)
            end

            if GetFFlagTextChatEnableUniverseChatTabs() then
                _processIncomingMessageCore(a1, nil, nil)
                return
            end

            if not getFFlagExpChatProtectedChatInternalAPIs() then
                u184:debug("Incoming MessageReceived Status: {} Text: {}", a1.Status.Name, a1.Text)
            else
                u184:debug("Incoming MessageReceived Status: {} TextInternal: {}", a1.Status.Name, a1.TextInternal)
            end

            if (a1.TextSource and a1.TextSource.UserId or "UNKNOWN_TEXT_SOURCE_USER_ID")
                ~= (LocalPlayer and LocalPlayer.UserId or "UNKNOWN_LOCAL_USER_ID") then
                ExpChatPerfTracker.start(
                    ExpChatPerfTracker.Events.MessageReceiveToWindowRenderInterval,
                    {messageId = a1.MessageId},
                    if not FFlagExpChatPerfTrackerTabName then
                        nil
                    else
                        {tabName = selectSelectedTabName(u393:getState())}
                )
            end

            if LocalPlayer then
                reportMessageReceived(LocalPlayer.UserId, a1)
            end

            if LocalPlayer
                and a1.TextSource
                and a1.TextSource.UserId ~= LocalPlayer.UserId then
                local v1 = handleChannelWelcomeMessage(a1, LocalPlayer)

                if v1 then
                    showWelcomeSystemMessage(v1, a1.TextChannel)
                end
            end

            local TextSource = LocalPlayer
                and a1.TextSource and a1.TextSource.UserId == LocalPlayer.UserId
            u846.handleIncomingOrOutgoingMessage(a1, TextSource)
            GetTransparencyStore(false).resetTextTransparency()

            if not FFlagExpChatUseChannelTabsStore then
                if FFlagExpChatUnreadTabIndicatorV2Window then
                    u393:dispatch((MarkChannelUnreadForIncomingMessage(a1, TextSource)))
                end
            elseif u825 then
                u825.handleIncomingOrOutgoingMessage(a1, TextSource)
            elseif FFlagExpChatUnreadTabIndicatorV2Window then
                u393:dispatch((MarkChannelUnreadForIncomingMessage(a1, TextSource)))
            end

            if a1.Status ~= Enum.TextChatMessageStatus.Floodchecked then
                if a1.Status == Enum.TextChatMessageStatus.TextFilterFailed then
                    displaySystemMessage("CoreScripts.TextChat.MessageStatus.Warning.TextFilterFailed", nil, "Roblox.MessageStatus.Warning.TextFilterFailed", u837.translator, u837.defaultSystemTextChannel)
                elseif a1.Status == Enum.TextChatMessageStatus.InvalidPrivacySettings then
                    displaySystemMessage("CoreScripts.TextChat.MessageStatus.Warning.InvalidPrivacySettings", nil, "Roblox.MessageStatus.Warning.InvalidPrivacySettings", u837.translator, u837.defaultSystemTextChannel)
                elseif a1.Status == Enum.TextChatMessageStatus.MessageTooLong then
                    displaySystemMessage("CoreScripts.TextChat.MessageStatus.Warning.MessageTooLong", nil, "Roblox.MessageStatus.Warning.MessageTooLong", u837.translator, u837.defaultSystemTextChannel)
                elseif a1.Status == Enum.TextChatMessageStatus.ModerationTimeout then
                    displaySystemMessage("CoreScripts.TextChat.MessageStatus.Warning.ModerationTimeout", nil, "Roblox.MessageStatus.Warning.ModerationTimeout", u837.translator, u837.defaultSystemTextChannel)
                elseif a1.Status == Enum.TextChatMessageStatus.Unknown then
                    displaySystemMessage("CoreScripts.TextChat.MessageStatus.Warning.Unknown", nil, "Roblox.MessageStatus.Warning.Unknown", u837.translator, u837.defaultSystemTextChannel)
                end
            elseif not FFlagExpChatDictationStopOnRateLimit then
                displaySystemMessage("CoreScripts.TextChat.MessageStatus.Warning.Floodchecked", nil, "Roblox.MessageStatus.Warning.Floodchecked", u837.translator, u837.defaultSystemTextChannel)
            else
                local v2 = nil
                local onIncomingMessage = DictationRateLimit.onIncomingMessage

                if onIncomingMessage(a1, LocalPlayer and LocalPlayer.UserId) then
                    local v3 = DictationRateLimit.getStoppedMessage(u837.translator)

                    if v3 ~= "" then
                        v2 = v3
                    end
                end

                if not v2 or not u837.defaultSystemTextChannel then
                    displaySystemMessage("CoreScripts.TextChat.MessageStatus.Warning.Floodchecked", nil, "Roblox.MessageStatus.Warning.Floodchecked", u837.translator, u837.defaultSystemTextChannel)
                else
                    u837.defaultSystemTextChannel:DisplaySystemMessage(sanitizeForRichText(v2), "Roblox.MessageStatus.Warning.Floodchecked")
                end
            end

            if shouldSendHighFrequencyTelemetry(u386) then
                Analytics:TelemetryLogEvent(
                    u492,
                    {messageStatus = a1.Status.Name},
                    {
                        Enum.TelemetryStandardizedField.AddOsInfo,
                        Enum.TelemetryStandardizedField.AddUniverseId,
                        Enum.TelemetryStandardizedField.AddPlaceId,
                    }
                )
            end
        end)
    end

    local function watchTextChatCommand(a1) -- Line: 1074; upvalues: Analytics (upval); types: a1: userdata
        a1.Triggered:Connect(function() -- Line: 1075; upvalues: Analytics (upval), a1 (val)
            Analytics.FireClientAnalyticsWithEventName(
                "CommandSent",
                {commandName = a1.Name}
            )
        end)
    end

    for k, v in pairs(textChatService:GetDescendants()) do
        if v:IsA("TextChannel") then
            handleMessageReceived(v)
        elseif v:IsA("TextChatCommand") then
            v.Triggered:Connect(function() -- Line: 1075; upvalues: Analytics (upval), v (val)
                Analytics.FireClientAnalyticsWithEventName(
                    "CommandSent",
                    {commandName = v.Name}
                )
            end)
        end
    end

    local u227 = false
    local u228 = false
    local u229 = {}
    local u910 = false

    local function tryLogExposureNewSystemMessages()
        -- Line: 1095
        -- upvalues: ExpChatNewSystemMessagesExperimentation (upval), u910 (ref)
        if ExpChatNewSystemMessagesExperimentation.isExperimentEnabled and not u910 then
            u910 = true
            ExpChatNewSystemMessagesExperimentation.logExposure()
        end
    end

    local function postProcessSummarySystemMessage(a1)
        -- Line: 1104
        -- upvalues: summaryMessageRichText (upval)
        -- types: a1: string
        return summaryMessageRichText.wrapInSummaryMutedStyle((("%* %*"):format(summaryMessageRichText.getSummaryIconPrefix(), a1)))
    end

    local function tryShowSummarySystemMessageOnChannel(a1)
        -- Line: 1110
        -- upvalues: u227 (ref), u229 (val), ExpChatNewSystemMessagesExperimentation (upval), u910 (ref), u857 (val)
        -- upvalues: u837 (ref), writeVirtualSystemMessage (upval), u57 (val), postProcessSummarySystemMessage (val)
        -- upvalues: displaySystemMessage (upval)
        -- types: a1: userdata?
        local v1

        if not a1 or not u227 or u229[a1.Name] or a1.Name ~= "RBXGeneral" then
            return
        end

        u229[a1.Name] = true

        if ExpChatNewSystemMessagesExperimentation.isExperimentEnabled
            and ExpChatNewSystemMessagesExperimentation.isExperimentEnabled
            and not u910 then
            u910 = true
            ExpChatNewSystemMessagesExperimentation.logExposure()
        end

        if not u857 then
            v1 = displaySystemMessage
            local translator = u837.translator
            local v2 = if not ExpChatNewSystemMessagesExperimentation.getNewSystemMessagesEnabled() then
                "Roblox auto-generates summaries of players' messages."
            else
                "Roblox summarizes messages from players of all ages."

            v1(if not ExpChatNewSystemMessagesExperimentation.getNewSystemMessagesEnabled() then "CoreScripts.TextChat.ChatWindow.SummarySystemMessage" else "CoreScripts.TextChat.Description.RobloxSummarizesMessagesFromAllPlayers", nil, "Roblox.Summary.Info", translator, a1, v2, postProcessSummarySystemMessage)

            return
        end

        v1 = ExpChatNewSystemMessagesExperimentation.getNewSystemMessagesEnabled()
        local u23 = if not v1 then
            "CoreScripts.TextChat.ChatWindow.SummarySystemMessage"
        else
            "CoreScripts.TextChat.Description.RobloxSummarizesMessagesFromAllPlayers"
        local v3 = if not v1 then
            "Roblox auto-generates summaries of players' messages."
        else
            "Roblox summarizes messages from players of all ages."
        local success, err = pcall(function() -- Line: 1140; upvalues: u837 (upval), u23 (val)
            return u837.translator:FormatByKey(u23)
        end)

        if not success or type(err) ~= "string" or err == "" then
            err = v3
        end

        writeVirtualSystemMessage(
            u57,
            {
                metadata = "Roblox.Summary.Info",
                text = err,
                channelName = a1.Name,
                postProcessMessage = postProcessSummarySystemMessage,
                textChannel = a1,
            }
        )
    end

    local function tryAddThirdPartySummaryGlobalSystemMessage()
        -- Line: 1170
        -- upvalues: u228 (ref), u227 (ref), FFlagExpChatEnableGlobalChatSummarySystemMessage (upval)
        -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval), textChatService (val), u837 (ref), u454 (upval)
        -- upvalues: u846 (val), postProcessSummarySystemMessage (val)
        if not u228
            and u227
            and FFlagExpChatEnableGlobalChatSummarySystemMessage
            and GetFFlagTextChatEnableUniverseChatTabs()
            and textChatService:HasAllocatedUniverseChatContext("global") then
            local v1 = u837.translator:FormatByKey("CoreScripts.TextChat.ChatWindow.SummarySystemMessage")
            u228 = true

            u846.addSystemMessage(v1, "RBXGlobal", if not u454 then nil else "Roblox.Summary.GlobalChat", postProcessSummarySystemMessage)
        end
    end

    textChatService.DescendantAdded:Connect(function(a1)
        -- Line: 1201
        -- upvalues: handleMessageReceived (val), FFlagEnableInExpChatSummaryOnLua (upval)
        -- upvalues: FFlagEnableClientSummarySystemMessageOnLua (upval), tryShowSummarySystemMessageOnChannel (val)
        -- upvalues: Analytics (upval)
        -- types: a1: userdata
        if not a1:IsA("TextChannel") then
            if a1:IsA("TextChatCommand") then
                a1.Triggered:Connect(function() -- Line: 1075; upvalues: Analytics (upval), a1 (val)
                    Analytics.FireClientAnalyticsWithEventName(
                        "CommandSent",
                        {commandName = a1.Name}
                    )
                end)
            end

            return
        end

        handleMessageReceived(a1)

        if FFlagEnableInExpChatSummaryOnLua and FFlagEnableClientSummarySystemMessageOnLua then
            tryShowSummarySystemMessageOnChannel(a1)
        end
    end)

    textChatService.DescendantRemoving:Connect(function(a1)
        -- Line: 1212
        -- upvalues: u393 (val), TextChannelRemoved (upval), FFlagExpChatUseChannelTabsStore (upval), u825 (val)
        if a1:IsA("TextChannel") then
            u393:dispatch((TextChannelRemoved(a1)))

            if FFlagExpChatUseChannelTabsStore and u825 then
                u825.handleChannelRemoved(a1.Name)
            end
        end
    end)

    if FFlagEnableInExpChatSummaryOnLua then
        textChatService.ChatActionReceived:Connect(function(a1)
            -- Line: 1223
            -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (upval), u184 (upval)
            -- upvalues: TextChatMessageChatActionType (upval), FFlagEnableGlobalChat3pSummaryLuaApps (upval)
            -- upvalues: _processIncomingMessageCore (val)
            if not getFFlagExpChatProtectedChatInternalAPIs() then
                u184:debug("Incoming ChatActionReceived ChatActionType: {}, Text: {}", a1.ChatActionType, a1.Text)
            else
                u184:debug("Incoming ChatActionReceived ChatActionType: {}, TextInternal: {}", a1.ChatActionType, a1.TextInternal)
            end

            if a1.ChatActionType ~= TextChatMessageChatActionType.Summary then
                u184:error("Unknown ChatActionType: {}", a1.ChatActionType)
                return
            end

            if not FFlagEnableGlobalChat3pSummaryLuaApps then
                _processIncomingMessageCore(a1, nil, nil)
                return
            end

            local v1 = if a1.TextChannel ~= nil then
                nil
            else
                {channelNameOverride = "RBXGlobal", isUniverseChat = true}
            _processIncomingMessageCore(a1, v1 and v1.channelNameOverride, v1 and v1.isUniverseChat)
        end)
    end

    if FFlagEnableInExpChatSummaryOnLua or FFlagAIRephraseSettingEnabled or FFlagChatSummariesSettingEnabled then
        coroutine.wrap(function()
            -- Line: 1258
            -- upvalues: RobloxReplicatedStorage (upval), u184 (upval), LocalPlayer (val)
            -- upvalues: FFlagEnableClientSummarySystemMessageOnLua (upval), FFlagChatSummariesSettingEnabled (upval)
            -- upvalues: u227 (ref), textChatService (val), tryShowSummarySystemMessageOnChannel (val)
            -- upvalues: tryAddThirdPartySummaryGlobalSystemMessage (val), FFlagAIRephraseSettingEnabled (upval)
            -- upvalues: GetUserChatSettingsStore (upval)
            local ExpChatFeatureValueChanged = RobloxReplicatedStorage:WaitForChild("ExpChatFeatureValueChanged", 10)

            if ExpChatFeatureValueChanged then
                ExpChatFeatureValueChanged.OnClientEvent:Connect(function(a1, a2, a3)
                    -- Line: 1261
                    -- upvalues: u184 (upval), LocalPlayer (upval), FFlagEnableClientSummarySystemMessageOnLua (upval)
                    -- upvalues: FFlagChatSummariesSettingEnabled (upval), u227 (upval), textChatService (upval)
                    -- upvalues: tryShowSummarySystemMessageOnChannel (upval)
                    -- upvalues: tryAddThirdPartySummaryGlobalSystemMessage (upval)
                    -- upvalues: FFlagAIRephraseSettingEnabled (upval), GetUserChatSettingsStore (upval)
                    -- types: a1: number, a2: string, a3: string
                    u184:debug("Incoming ExpChatFeatureValueChanged userId: {}, featureName: {}, featureValue: {}", a1, a2, a3)

                    if LocalPlayer and a1 == LocalPlayer.UserId then
                        if FFlagEnableClientSummarySystemMessageOnLua
                            and a2 == "EligibleForThirdPartySummary"
                            and not FFlagChatSummariesSettingEnabled then
                            u227 = a3 == "true"

                            if u227 then
                                for i, j in textChatService:GetDescendants() do
                                    if j:IsA("TextChannel") then
                                        tryShowSummarySystemMessageOnChannel(j)
                                    end
                                end

                                tryAddThirdPartySummaryGlobalSystemMessage()
                            end
                        end

                        if FFlagAIRephraseSettingEnabled and a2 == "AIRephraseSettingStatus" then
                            GetUserChatSettingsStore.updateExpChatFeatureValue(a2, a3)
                        end

                        if FFlagChatSummariesSettingEnabled and a2 == "AllowThirdPartySummary" then
                            GetUserChatSettingsStore.updateExpChatFeatureValue(a2, a3)

                            u227 = a3 == "Enabled"

                            if u227 then
                                for k, n in textChatService:GetDescendants() do
                                    if n:IsA("TextChannel") then
                                        tryShowSummarySystemMessageOnChannel(n)
                                    end
                                end

                                tryAddThirdPartySummaryGlobalSystemMessage()
                            end
                        end
                    end
                end)
            end
        end)()
    end

    local function markChannelsUnreadForKeptHistory(a1)
        -- Line: 1306
        -- upvalues: u846 (val), getChannelsWithKeptHistory (upval), FFlagExpChatUseChannelTabsStore (upval), u825 (val)
        -- upvalues: FFlagExpChatUnreadTabIndicatorV2Window (upval), u393 (val)
        -- upvalues: MarkChannelUnreadForIncomingMessage (upval)
        -- types: a1: table
        local getHistoricalWindowMessageCount = u846.getHistoricalWindowMessageCount
        local v1 = getChannelsWithKeptHistory(a1, if not getHistoricalWindowMessageCount then 0 else getHistoricalWindowMessageCount(false))
        local v2 = nil
        local v3 = nil

        for i, j in v1, v2, v3 do
            if not FFlagExpChatUseChannelTabsStore then
                if FFlagExpChatUnreadTabIndicatorV2Window then
                    u393:dispatch((MarkChannelUnreadForIncomingMessage(j, false)))
                end
            elseif u825 then
                u825.markChannelUnread(i)
            elseif FFlagExpChatUnreadTabIndicatorV2Window then
                u393:dispatch((MarkChannelUnreadForIncomingMessage(j, false)))
            end
        end
    end

    if FFlagExpChatRenderHistoricalMessages then
        whenFirstTrue(
            u846.getCanLocalUserChat,
            function()
                -- Line: 1321
                -- upvalues: FFlagExpChatReportHistoryReplayed (upval), createHistoryReplayReporter (upval), u846 (val)
                -- upvalues: connectHistoryReplay (upval), LocalPlayer (val)
                -- upvalues: FFlagExpChatHistoricalMessagesUnibarUnread (upval), markChannelsUnreadForKeptHistory (val)
                local u11 = if not FFlagExpChatReportHistoryReplayed then
                    nil
                else
                    createHistoryReplayReporter({
                        getHistoricalCount = if not u846.getHistoricalWindowMessageCount then
                            nil
                        else
                            function() -- Line: 1325; upvalues: u846 (upval)
                                return u846.getHistoricalWindowMessageCount(false)
                            end,
                    })
                connectHistoryReplay(function(a1)
                    -- Line: 1331
                    -- upvalues: u846 (upval), LocalPlayer (upval), FFlagExpChatHistoricalMessagesUnibarUnread (upval)
                    -- upvalues: markChannelsUnreadForKeptHistory (upval), u11 (val)
                    -- types: a1: table
                    u846.batchWrites(function() -- Line: 1332; upvalues: a1 (val), LocalPlayer (upval), u846 (upval)
                        local v1
                        local v2 = nil
                        local v3 = nil

                        for i, j in a1, v2, v3 do
                            v1 = false

                            if LocalPlayer ~= nil then
                                v1 = false

                                if j.TextSource ~= nil then
                                    v1 = j.TextSource.UserId == LocalPlayer.UserId
                                end
                            end

                            u846.handleIncomingOrOutgoingMessage(j, v1, nil, nil, true)
                        end
                    end)

                    if FFlagExpChatHistoricalMessagesUnibarUnread then
                        markChannelsUnreadForKeptHistory(a1)
                    end

                    if u11 then
                        u11(#a1)
                    end
                end)
            end
        )
    end

    textChatService.SendingMessage:Connect(function(a1)
        -- Line: 1349
        -- upvalues: FFlagExpChatDictationContinuousSafetyReminder (upval), DictationSafetyReminder (upval)
        -- upvalues: ExpChatPerfTracker (upval), FFlagExpChatPerfTrackerTabName (upval), selectSelectedTabName (upval)
        -- upvalues: u393 (val), getFFlagExpChatProtectedChatInternalAPIs (upval), u184 (upval), LocalPlayer (val)
        -- upvalues: handleChannelWelcomeMessage (upval), showWelcomeSystemMessage (val), u846 (val), Analytics (upval)
        -- upvalues: countParticipantsInTextChannel (upval)
        if FFlagExpChatDictationContinuousSafetyReminder then
            DictationSafetyReminder.onOutgoingMessage(a1)
        end

        ExpChatPerfTracker.start(
            ExpChatPerfTracker.Events.MessageSendToWindowRenderInterval,
            {messageId = a1.MessageId},
            if not FFlagExpChatPerfTrackerTabName then
                nil
            else
                {tabName = selectSelectedTabName(u393:getState())}
        )

        if not getFFlagExpChatProtectedChatInternalAPIs() then
            u184:debug("Outgoing SendingMessage Status: {} Text: {}", a1.Status.Name, a1.Text)
        else
            u184:debug("Outgoing SendingMessage Status: {} TextInternal: {}", a1.Status.Name, a1.TextInternal)
        end

        if LocalPlayer then
            local v1 = handleChannelWelcomeMessage(a1, LocalPlayer)

            if v1 and v1.key then
                showWelcomeSystemMessage(v1, a1.TextChannel)
            end
        end

        u846.handleIncomingOrOutgoingMessage(a1, true)

        local TextChannel = a1.TextChannel

        if TextChannel then
            Analytics.FireClientAnalyticsWithEventName(
                "MessageSent",
                {
                    channelName = TextChannel.Name,
                    totalParticipants = countParticipantsInTextChannel(TextChannel),
                }
            )
        end
    end)

    local function connectSendingUniverseChatMessage()
        -- Line: 1388
        -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval), textChatService (val)
        -- upvalues: FFlagExpChatDictationContinuousSafetyReminder (upval), DictationSafetyReminder (upval)
        -- upvalues: ExpChatPerfTracker (upval), FFlagExpChatPerfTrackerTabName (upval), selectSelectedTabName (upval)
        -- upvalues: u393 (val), getFFlagExpChatProtectedChatInternalAPIs (upval), u184 (upval), LocalPlayer (val)
        -- upvalues: handleChannelWelcomeMessage (upval), showWelcomeSystemMessage (val)
        -- upvalues: FFlagExpChatGlobalTabDefault (upval), u846 (val), FFlagExpChatFixOutgoingUniverseChatBubble (upval)
        -- upvalues: FFlagExpChatUseChannelTabsStore (upval), u825 (val), Analytics (upval)
        -- upvalues: countParticipantsInTextChannel (upval)
        if not GetFFlagTextChatEnableUniverseChatTabs() then
            return
        end

        textChatService.SendingUniverseChatMessage:Connect(function(a1)
            -- Line: 1392
            -- upvalues: FFlagExpChatDictationContinuousSafetyReminder (upval), DictationSafetyReminder (upval)
            -- upvalues: ExpChatPerfTracker (upval), FFlagExpChatPerfTrackerTabName (upval)
            -- upvalues: selectSelectedTabName (upval), u393 (upval), getFFlagExpChatProtectedChatInternalAPIs (upval)
            -- upvalues: u184 (upval), LocalPlayer (upval), handleChannelWelcomeMessage (upval)
            -- upvalues: showWelcomeSystemMessage (upval), textChatService (upval), FFlagExpChatGlobalTabDefault (upval)
            -- upvalues: u846 (upval), FFlagExpChatFixOutgoingUniverseChatBubble (upval)
            -- upvalues: FFlagExpChatUseChannelTabsStore (upval), u825 (upval), Analytics (upval)
            -- upvalues: countParticipantsInTextChannel (upval)
            if FFlagExpChatDictationContinuousSafetyReminder then
                DictationSafetyReminder.onOutgoingMessage(a1)
            end

            ExpChatPerfTracker.start(
                ExpChatPerfTracker.Events.MessageSendToWindowRenderInterval,
                {messageId = a1.MessageId},
                if not FFlagExpChatPerfTrackerTabName then
                    nil
                else
                    {tabName = selectSelectedTabName(u393:getState())}
            )

            if not getFFlagExpChatProtectedChatInternalAPIs() then
                u184:debug("Outgoing SendingMessage Status: {} Text: {}", a1.Status.Name, a1.Text)
            else
                u184:debug("Outgoing SendingMessage Status: {} TextInternal: {}", a1.Status.Name, a1.TextInternal)
            end

            if LocalPlayer then
                local v1 = handleChannelWelcomeMessage(a1, LocalPlayer)

                if v1 and v1.key then
                    showWelcomeSystemMessage(v1, a1.TextChannel)
                end
            end

            local ChatInputBarConfiguration = textChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
            local v2 = if ChatInputBarConfiguration and ChatInputBarConfiguration.TargetTextChannel then
                nil
            else
                "RBXGlobal"

            if FFlagExpChatGlobalTabDefault and selectSelectedTabName(u393:getState()) == "RBXGlobal" then
                v2 = "RBXGlobal"
            end

            local v3 = if not FFlagExpChatFixOutgoingUniverseChatBubble then nil else true
            u846.handleIncomingOrOutgoingMessage(a1, true, v2, v3)

            if FFlagExpChatUseChannelTabsStore and u825 then
                u825.handleIncomingOrOutgoingMessage(a1, true, v2)
            end

            local TextChannel = a1.TextChannel

            if TextChannel then
                Analytics.FireClientAnalyticsWithEventName(
                    "MessageSent",
                    {
                        channelName = TextChannel.Name,
                        totalParticipants = countParticipantsInTextChannel(TextChannel),
                    }
                )
            end
        end)
    end

    if GetFFlagTextChatEnableUniverseChatTabs() then
        textChatService.SendingUniverseChatMessage:Connect(function(a1)
            -- Line: 1392
            -- upvalues: FFlagExpChatDictationContinuousSafetyReminder (upval), DictationSafetyReminder (upval)
            -- upvalues: ExpChatPerfTracker (upval), FFlagExpChatPerfTrackerTabName (upval)
            -- upvalues: selectSelectedTabName (upval), u393 (val), getFFlagExpChatProtectedChatInternalAPIs (upval)
            -- upvalues: u184 (upval), LocalPlayer (val), handleChannelWelcomeMessage (upval)
            -- upvalues: showWelcomeSystemMessage (val), textChatService (val), FFlagExpChatGlobalTabDefault (upval)
            -- upvalues: u846 (val), FFlagExpChatFixOutgoingUniverseChatBubble (upval)
            -- upvalues: FFlagExpChatUseChannelTabsStore (upval), u825 (val), Analytics (upval)
            -- upvalues: countParticipantsInTextChannel (upval)
            if FFlagExpChatDictationContinuousSafetyReminder then
                DictationSafetyReminder.onOutgoingMessage(a1)
            end

            ExpChatPerfTracker.start(
                ExpChatPerfTracker.Events.MessageSendToWindowRenderInterval,
                {messageId = a1.MessageId},
                if not FFlagExpChatPerfTrackerTabName then
                    nil
                else
                    {tabName = selectSelectedTabName(u393:getState())}
            )

            if not getFFlagExpChatProtectedChatInternalAPIs() then
                u184:debug("Outgoing SendingMessage Status: {} Text: {}", a1.Status.Name, a1.Text)
            else
                u184:debug("Outgoing SendingMessage Status: {} TextInternal: {}", a1.Status.Name, a1.TextInternal)
            end

            if LocalPlayer then
                local v1 = handleChannelWelcomeMessage(a1, LocalPlayer)

                if v1 and v1.key then
                    showWelcomeSystemMessage(v1, a1.TextChannel)
                end
            end

            local ChatInputBarConfiguration = textChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
            local v2 = if ChatInputBarConfiguration and ChatInputBarConfiguration.TargetTextChannel then
                nil
            else
                "RBXGlobal"

            if FFlagExpChatGlobalTabDefault and selectSelectedTabName(u393:getState()) == "RBXGlobal" then
                v2 = "RBXGlobal"
            end

            u846.handleIncomingOrOutgoingMessage(a1, true, v2, if not FFlagExpChatFixOutgoingUniverseChatBubble then nil else true)

            if FFlagExpChatUseChannelTabsStore and u825 then
                u825.handleIncomingOrOutgoingMessage(a1, true, v2)
            end

            local TextChannel = a1.TextChannel

            if TextChannel then
                Analytics.FireClientAnalyticsWithEventName(
                    "MessageSent",
                    {
                        channelName = TextChannel.Name,
                        totalParticipants = countParticipantsInTextChannel(TextChannel),
                    }
                )
            end
        end)
    end

    if FFlagExpChatStickyTabs then
        StickyTabObserver:start(u393)
    end

    local function isInstanceALocalTextChannelParticipant(a1) -- Line: 1459; upvalues: Players (upval)
        return a1
            and a1:IsA("TextSource")
                and Players.LocalPlayer and Players.LocalPlayer.UserId == a1.UserId
    end

    local function getChannelTabIndex(a1) -- Line: 1466; types: a1: string
        if a1 == "RBXGeneral" then
            return 1
        end

        if a1 == "RBXGlobal" then
            return 2
        end

        return 3
    end

    for k2, i in pairs(textChatService:GetDescendants()) do
        if i.Parent and i.Parent:IsA("TextChannel") then
            LocalPlayer_3 = i
                and i:IsA("TextSource")
                    and Players.LocalPlayer and Players.LocalPlayer.UserId == i.UserId

            if LocalPlayer_3 then
                if not FFlagExpChatUseChannelTabsStore or not u825 then
                    u393:dispatch((LocalTextChannelParticipantAdded(i.Parent)))
                else
                    u825.handleLocalTextChannelParticipantAdded(i.Parent)
                end
            end
        end

        if i:IsA("TextChannel") then
            i.DescendantRemoving:Connect(function(a1)
                -- Line: 1490
                -- upvalues: Players (upval), u393 (val), LocalTextChannelParticipantRemoved (upval), i (val)
                -- upvalues: FFlagExpChatUseChannelTabsStore (upval), u825 (val)
                -- types: a1: userdata
                if a1
                    and a1:IsA("TextSource")
                    and Players.LocalPlayer
                    and Players.LocalPlayer.UserId == a1.UserId then
                    u393:dispatch((LocalTextChannelParticipantRemoved(i)))

                    if FFlagExpChatUseChannelTabsStore and u825 then
                        u825.handleChannelRemoved(i.Name)
                    end
                end
            end)
        end
    end

    textChatService.DescendantAdded:Connect(function(a1)
        -- Line: 1504
        -- upvalues: Players (upval), FFlagExpChatUseChannelTabsStore (upval), u825 (val), u393 (val)
        -- upvalues: LocalTextChannelParticipantAdded (upval), LocalTextChannelParticipantRemoved (upval)
        -- types: a1: userdata
        if a1.Parent and a1.Parent:IsA("TextChannel") then
            local LocalPlayer = a1
                and a1:IsA("TextSource")
                    and Players.LocalPlayer and Players.LocalPlayer.UserId == a1.UserId

            if LocalPlayer then
                if not FFlagExpChatUseChannelTabsStore or not u825 then
                    u393:dispatch((LocalTextChannelParticipantAdded(a1.Parent)))
                else
                    u825.handleLocalTextChannelParticipantAdded(a1.Parent)
                end
            end
        end

        if a1:IsA("TextChannel") then
            a1.DescendantRemoving:Connect(function(a1_2)
                -- Line: 1518
                -- upvalues: Players (upval), u393 (upval), LocalTextChannelParticipantRemoved (upval), a1 (val)
                -- upvalues: FFlagExpChatUseChannelTabsStore (upval), u825 (upval)
                -- types: a1_2: userdata
                if a1_2
                    and a1_2:IsA("TextSource")
                    and Players.LocalPlayer
                    and Players.LocalPlayer.UserId == a1_2.UserId then
                    u393:dispatch((LocalTextChannelParticipantRemoved(a1)))

                    if FFlagExpChatUseChannelTabsStore and u825 then
                        local Name = a1.Name
                        u825.handleChannelRemoved(Name)
                    end
                end
            end)
        end
    end)

    if GetFFlagTextChatEnableUniverseChatTabs() then
        local u353 = {}

        local function handleUniverseChatChannelAllocated(a1)
            -- Line: 1536
            -- upvalues: u353 (val), textChatService (val), FFlagExpChatUseUnifiedTooltipStore (upval)
            -- upvalues: GetChatTooltipStore (upval), FFlagExpChatGlobalTabDefault (upval)
            -- upvalues: ExpChatGlobalTabDefaultExperimentation (upval), FFlagExpChatUseChannelTabsStore (upval)
            -- upvalues: u825 (val), u393 (val), UniverseChatChannelAdded (upval), isGlobalTabFirst (upval)
            -- upvalues: hasUserSelectedTab (upval), UniverseChatChannelSelected (upval), u837 (ref)
            -- upvalues: getGlobalWelcomeMessageKey (upval), GetFFlagExpChatSuppressWelcomeMessageTabUnread (upval)
            -- upvalues: u846 (val), FFlagExpChatUnreadTabIndicatorV2Window (upval)
            -- upvalues: MarkChannelUnreadForSystemMessage (upval), tryAddThirdPartySummaryGlobalSystemMessage (val)
            -- types: a1: string
            if u353[a1] then
                return
            end

            u353[a1] = true
            local ChatWindowConfiguration = textChatService:FindFirstChildOfClass("ChatWindowConfiguration")
            local ChatInputBarConfiguration = textChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
            local v1 = not ChatWindowConfiguration or ChatWindowConfiguration.Enabled ~= false
            local v2 = not ChatInputBarConfiguration or ChatInputBarConfiguration.Enabled ~= false

            if v1 and v2 then
                local v3 = ""

                if a1 == "global" then
                    v3 = "RBXGlobal"

                    if FFlagExpChatUseUnifiedTooltipStore then
                        GetChatTooltipStore(false).setIsGlobalChatAvailable(true)
                    end

                    if FFlagExpChatGlobalTabDefault then
                        ExpChatGlobalTabDefaultExperimentation.logExposure()
                    end
                end

                if not FFlagExpChatUseChannelTabsStore or not u825 then
                    u393:dispatch((UniverseChatChannelAdded(v3, if v3 ~= "RBXGeneral" then if v3 ~= "RBXGlobal" then 3 else 2 else 1)))
                else
                    u825.addChannelTab(
                        {type = "UniverseChat", name = v3},
                        nil
                    )
                end

                if FFlagExpChatGlobalTabDefault
                    and isGlobalTabFirst()
                    and v3 == "RBXGlobal"
                    and not hasUserSelectedTab(u393) then
                    u393:dispatch((UniverseChatChannelSelected(v3)))

                    if FFlagExpChatUseChannelTabsStore and u825 then
                        u825.setTargetChannel(v3, false)
                    end
                end

                if v3 ~= "" then
                    local success, err = pcall(function()
                        -- Line: 1586
                        -- upvalues: FFlagExpChatGlobalTabDefault (upval), u837 (upval)
                        -- upvalues: getGlobalWelcomeMessageKey (upval)
                        if FFlagExpChatGlobalTabDefault then
                            return u837.translator:FormatByKey((getGlobalWelcomeMessageKey()))
                        end

                        return u837.translator:FormatByKey("CoreScripts.TextChat.ChatWindow.ChatEnabled.Global2")
                    end)

                    if success and err and err ~= "" then
                        if not GetFFlagExpChatSuppressWelcomeMessageTabUnread() then
                            u846.addSystemMessage(err, v3)
                        else
                            u846.addSystemMessage(err, v3, "Roblox.Welcome.GlobalChat")
                        end

                        if not FFlagExpChatUseChannelTabsStore or not u825 then
                            if FFlagExpChatUnreadTabIndicatorV2Window then
                                u393:dispatch((MarkChannelUnreadForSystemMessage(err, v3, if not GetFFlagExpChatSuppressWelcomeMessageTabUnread() then nil else "Roblox.Welcome.GlobalChat")))
                            end
                        elseif not GetFFlagExpChatSuppressWelcomeMessageTabUnread() then
                            u825.markChannelUnread(v3)
                        elseif FFlagExpChatUnreadTabIndicatorV2Window then
                            u393:dispatch((MarkChannelUnreadForSystemMessage(err, v3, if not GetFFlagExpChatSuppressWelcomeMessageTabUnread() then nil else "Roblox.Welcome.GlobalChat")))
                        end
                    end
                end

                tryAddThirdPartySummaryGlobalSystemMessage()
            end
        end

        if textChatService:HasAllocatedUniverseChatContext("global") then
            handleUniverseChatChannelAllocated("global")
        end

        textChatService.UniverseChatChannelAllocated:Connect(handleUniverseChatChannelAllocated)

        textChatService.UniverseChatMessageReceived:Connect(function(a1)
            -- Line: 1636
            -- upvalues: FFlagExpChatDictationContinuousSafetyReminder (upval), DictationSafetyReminder (upval)
            -- upvalues: shouldFilterGlobalMessage (upval), GetGlobalMutedUsersStore (upval), LocalPlayer (val)
            -- upvalues: _processIncomingMessageCore (val)
            -- types: a1: userdata
            if FFlagExpChatDictationContinuousSafetyReminder then
                DictationSafetyReminder.onIncomingMessage(a1)
            end

            local v1 = shouldFilterGlobalMessage

            if v1(a1, GetGlobalMutedUsersStore(false), LocalPlayer and LocalPlayer.UserId) then
                return
            end

            v1 = {channelNameOverride = "RBXGlobal", isUniverseChat = true}
            _processIncomingMessageCore(a1, v1 and v1.channelNameOverride, v1 and v1.isUniverseChat)
        end)
    end

    local function runOnBubbleDisplayed(a1, a2, a3)
        -- Line: 1657
        -- upvalues: Players (upval), HttpService (upval), getFFlagExpChatProtectedChatInternalAPIs (upval), u846 (val)
        -- types: a1: userdata, a2: string, a3: userdata?
        local v1 = nil

        if a1:IsA("Model") then
            v1 = Players:GetPlayerFromCharacter(a1)
        end

        local MessageId = HttpService:GenerateGUID(false)
        local BubbleChatMessageProperties = nil
        local TranslationInternal = nil

        if a3 then
            MessageId = a3.MessageId
            BubbleChatMessageProperties = a3.BubbleChatMessageProperties
            TranslationInternal = if not getFFlagExpChatProtectedChatInternalAPIs() then
                a3.Translation
            else
                a3.TranslationInternal
        end

        local v2 = DateTime.fromUnixTimestampMillis(workspace:GetServerTimeNow() * 1000)
        local v3 = {message = a2, translation = TranslationInternal, bubbleChatMessageId = MessageId}
        local v4 = v1 and tostring(v1.UserId) or nil
        v3.bubbleChatMessageUserId = v4
        v3.partOrModel = a1
        v3.timestamp = v2
        v3.bubbleChatMessageProperties = BubbleChatMessageProperties

        u846.handleIncomingBubbleChatMessage(v3)
    end

    Chat.Chatted:Connect(function(a1, a2)
        -- Line: 1688
        -- upvalues: textChatService (val), Chat (upval), runOnBubbleDisplayed (val)
        if textChatService.ChatVersion ~= Enum.ChatVersion.LegacyChatService
            or Chat.BubbleChatEnabled then
            runOnBubbleDisplayed(a1, a2)
        end
    end)

    ;(Chat:GetPropertyChangedSignal("BubbleChatEnabled")):Connect(function()
        -- Line: 1695
        -- upvalues: Chat (upval), u393 (val), LegacyBubbleChatEnabledChanged (upval)
        u393:dispatch((LegacyBubbleChatEnabledChanged("Enabled", Chat.BubbleChatEnabled)))
    end)

    u393:dispatch((LegacyBubbleChatEnabledChanged("Enabled", Chat.BubbleChatEnabled)))

    Chat.BubbleChatSettingsChanged:Connect(function(a1)
        -- Line: 1704
        -- upvalues: u837 (ref), u79 (val), u393 (val), LegacyBubbleChatSettingsChanged (upval)
        if u837.validateLegacyBubbleChatSettings then
            local v1, v2 = u837.validateLegacyBubbleChatSettings(a1)
            assert(v1, "Bad settings object passed to Chat:SetBubbleChatSettings:\n inside consolidated BubbleChat " .. (v2 or ""))

            if u79 then
                u79.setBubbleChatSettings(a1)
                return
            end

            u393:dispatch((LegacyBubbleChatSettingsChanged(a1)))
        end
    end)

    if getEngineFeatureFlagEnableDisplayBubble() then
        textChatService.BubbleDisplayed:Connect(function(a1, a2)
            -- Line: 1722
            -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (upval), runOnBubbleDisplayed (val)
            runOnBubbleDisplayed(a1, a2 and (if not getFFlagExpChatProtectedChatInternalAPIs() then a2.Text else a2.TextInternal), a2)
        end)
    end

    local function findCommandInstance(a1) -- Line: 1733; upvalues: textChatService (val); types: a1: string
        for i, v in ipairs(textChatService:GetDescendants()) do
            if v.Name == a1 and v:IsA("TextChatCommand") then
                return v
            end
        end

        return nil
    end

    local u432 = {}

    local function setupTextChatCommands()
        -- Line: 1744
        -- upvalues: Commands (upval), findCommandInstance (val), u432 (val), u393 (val), context (upval)
        -- upvalues: displaySystemMessage (upval), u837 (ref), CommandAliasChanged (upval)
        for i, v in ipairs(Commands.enabledCommands) do
            if v.clientRun then
                local u16 = findCommandInstance(v.name)

                if u16 and not u432[u16] then
                    u432[u16] = true
                    u16.Triggered:Connect(function(a1, ...)
                        -- Line: 1755
                        -- upvalues: v (val), u393 (upval), context (upval), displaySystemMessage (upval), u837 (upval)
                        local v1 = v.clientRun(u393, a1.UserId, ..., context)

                        if v1 then
                            displaySystemMessage(v1.key, v1.args, v1.metadata, u837.translator, u837.defaultSystemTextChannel)
                        end
                    end)

                    if string.find(u16.Name, "RBXTeamCommand") then
                        for i2, j in {"PrimaryAlias", "SecondaryAlias"} do
                            (u16:GetPropertyChangedSignal(j)):Connect(function()
                                -- Line: 1773
                                -- upvalues: u393 (upval), CommandAliasChanged (upval), u16 (val)
                                u393:dispatch((CommandAliasChanged(u16.Name, u16.PrimaryAlias, u16.SecondaryAlias)))
                            end)
                        end
                    elseif string.find(u16.Name, "RBXWhisperCommand") then
                        for k, n in {"PrimaryAlias", "SecondaryAlias"} do
                            (u16:GetPropertyChangedSignal(n)):Connect(function()
                                -- Line: 1773
                                -- upvalues: u393 (upval), CommandAliasChanged (upval), u16 (val)
                                u393:dispatch((CommandAliasChanged(u16.Name, u16.PrimaryAlias, u16.SecondaryAlias)))
                            end)
                        end
                    end
                end
            end
        end
    end

    setupTextChatCommands()
    ;(Chat:GetPropertyChangedSignal("IsAutoMigrated")):Once(setupTextChatCommands)

    if u837.canUserChatAsync and Players.LocalPlayer then
        ((Promise.try(function() -- Line: 1793; upvalues: u837 (ref), Players (upval)
            return u837.canUserChatAsync(Players.LocalPlayer.UserId)
        end)):andThen(function(a1) -- Line: 1796; upvalues: u846 (val)
            u846.setCanLocalUserChat(a1)
        end)):catch(function() -- Line: 1799; upvalues: u846 (val)
            u846.setCanLocalUserChat(false)
        end)
    end

    watchPlayersService(u837, u393, u846)

    local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
    local v1 = {
        Dark = {
            themeName = ColorMode.Dark,
            fontName = UIBlox.App.Style.Constants.FontName.Gotham,
        },
    }
    local v2 = Roact.createElement(
        AppStyleProvider,
        {style = v1.Dark},
        {
            app = Roact.createElement(
                App,
                {
                    isChatWindowVisible = true,
                    isChatInputBarVisible = true,
                    isChannelBarVisible = false,
                    isDefaultChatEnabled = true,
                    store = u393,
                    translator = u837.translator,
                    gameTranslator = u837.gameTranslator,
                    getIconVoiceIndicator = u837.getIconVoiceIndicator,
                    onClickedVoiceIndicator = u837.onClickedVoiceIndicator,
                    onClickedCameraIndicator = u837.onClickedCameraIndicator,
                    selfViewListenerChanged = u837.selfViewListenerChanged,
                    getPermissions = u837.getPermissions,
                    displayCameraDeniedToast = u837.displayCameraDeniedToast,
                    isCamEnabledForUserAndPlace = u837.isCamEnabledForUserAndPlace,
                    isCameraOnlyUser = u837.isCameraOnlyUser,
                    isVoiceServiceInitialized = u837.isVoiceServiceInitialized,
                    isSpatialUIEnabled = u837.isSpatialUIEnabled,
                    expChatLoadStartTime = if not getFFlagExpChatTelemetryEventTrigger() then nil else os.clock(),
                }
            ),
        }
    )
    local v3 = {}
    local LocalPlayer_2 = Players.LocalPlayer and Players.LocalPlayer.Team
    v3.team = LocalPlayer_2
    v3.isChatCoreGuiEnabled = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat)
    v3.isTouchEnabled = UserInputService.TouchEnabled
    local v4 = true

    if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad then
        v4 = FFlagLuaSupportMicroGamepadPreferredInput
            and UserInputService.PreferredInput == Enum.PreferredInput.MicroGamepad
    end

    v3.isGamepadEnabled = v4
    u393:dispatch((ClientAppLoaded(v3)))
    reportVersionLoaded(Analytics, Version[1])
    u184:trace("Roact.mount to {}", (tostring(u837.parent)))

    local v5 = Roact.mount(v2, u837.parent, "ExperienceChat")
    local u608 = ChatEnabledSystemMessage({
        translator = u837.translator,
        defaultSystemTextChannel = u837.defaultSystemTextChannel,
        displayVirtualSystemMessage = if not u857 then nil else showVirtualChatEnabledSystemMessage,
    })

    local function displayRegionUnavailableMessage() -- Line: 1866; upvalues: displaySystemMessage (upval), u837 (ref)
        displaySystemMessage("CoreScripts.TextChat.ChatWindow.ChatDisabled.RegionUnavailable", nil, "Roblox.ChatDisabled.Info", u837.translator, u837.defaultSystemTextChannel, "You can only view system messages here. Chat is not available in your region.")
    end

    local u613 = FFlagExpChatMEUpdatedSystemMessage

    if u613 then
        u613 = FFlagExpChatPresetChatEnabled

        if u613 then
            u613 = FFlagEnableClientSummarySystemMessageOnLua
        end
    end

    local function displayQuickWordsMessageOr(a1, a2, a3)
        -- Line: 1883
        -- upvalues: whenPresetAccessKnown (upval), GetPresetChatStore (upval), displaySystemMessage (upval), u837 (ref)
        -- upvalues: prefixWithPresetIcon (upval)
        -- types: a1: string, a2: string, a3: function
        whenPresetAccessKnown(
            GetPresetChatStore(false),
            function(a1_2)
                -- Line: 1884
                -- upvalues: displaySystemMessage (upval), a1 (val), u837 (upval), a2 (val)
                -- upvalues: prefixWithPresetIcon (upval), a3 (val)
                if a1_2 then
                    displaySystemMessage(a1, nil, "Roblox.ChatDisabled.Info", u837.translator, u837.defaultSystemTextChannel, a2, prefixWithPresetIcon)
                    return
                end

                a3()
            end
        )
    end

    local function updateChatStatus(a1)
        -- Line: 1901
        -- upvalues: u887 (val), u613 (val), displayRegionUnavailableMessage (val), whenPresetAccessKnown (upval)
        -- upvalues: GetPresetChatStore (upval), displaySystemMessage (upval), u837 (ref), prefixWithPresetIcon (upval)
        -- upvalues: isChatRegionLocked (upval), ExpChatNewSystemMessagesExperimentation (upval), u910 (ref)
        -- upvalues: canPlatformEnableChat (upval), FFlagExpChatRefactorEnabledMessageLogic (upval)
        -- upvalues: FStringExpChatChatWithTFAmpFeatureName (upval), FStringExpChatChatWithTFAmpNameSpace (upval)
        -- upvalues: u184 (upval), AmpApiProvider (upval), LocalPlayer (val), AccessResponseEnum (upval), u857 (val)
        -- upvalues: showVirtualChatEnabledSystemMessage (val), canOnlyChatInRegion (upval), u608 (val)
        local defaultSystemTextChannel_4, translator_4, v1, v2
        u887.setChatStatus(a1)

        if u613 and a1 == "GeoBlocked" then
            local u6 = displayRegionUnavailableMessage
            local v3 = whenPresetAccessKnown
            local v4 = GetPresetChatStore(false)
            local u11 = "CoreScripts.TextChat.Description.UseQuickWordsChatIsntAvailableInYourRegion"
            local u12 = "Use Quick Words to coordinate gameplay. Chat isn’t available in your region."

            v3(
                v4,
                function(a1)
                    -- Line: 1884
                    -- upvalues: displaySystemMessage (upval), u11 (val), u837 (upval), u12 (val)
                    -- upvalues: prefixWithPresetIcon (upval), u6 (val)
                    if a1 then
                        displaySystemMessage(u11, nil, "Roblox.ChatDisabled.Info", u837.translator, u837.defaultSystemTextChannel, u12, prefixWithPresetIcon)
                        return
                    end

                    u6()
                end
            )

            return
        end

        if a1 == "GeoBlocked" then
            displaySystemMessage("CoreScripts.TextChat.ChatWindow.ChatDisabled.RegionUnavailable", nil, "Roblox.ChatDisabled.Info", u837.translator, u837.defaultSystemTextChannel, "You can only view system messages here. Chat is not available in your region.")
            return
        end

        if a1 ~= "Unknown" and isChatRegionLocked() then
            displaySystemMessage("CoreScripts.TextChat.ChatWindow.ChatDisabled.RegionUnavailable", nil, "Roblox.ChatDisabled.Info", u837.translator, u837.defaultSystemTextChannel, "You can only view system messages here. Chat is not available in your region.")
            return
        end

        if a1 == "AgeCheckGateExperiment" then
            displaySystemMessage("CoreScripts.TextChat.ChatWindow.ChatDisabled.CheckAgeInAccountInfo", nil, "Roblox.ChatDisabled.Info", u837.translator, u837.defaultSystemTextChannel, "You can only view system messages here. Unlock chat with an age check at Settings > Account info.")
            return
        end

        if a1 == "SettingsDisabled" then
            if ExpChatNewSystemMessagesExperimentation.isExperimentEnabled
                and ExpChatNewSystemMessagesExperimentation.isExperimentEnabled
                and not u910 then
                u910 = true
                ExpChatNewSystemMessagesExperimentation.logExposure()
            end

            v1 = displaySystemMessage
            local translator = u837.translator
            local defaultSystemTextChannel = u837.defaultSystemTextChannel
            v2 = if not ExpChatNewSystemMessagesExperimentation.getNewSystemMessagesEnabled() then
                "You can only view system messages here. Update your Communication settings to turn on chat."
            else
                "Chat with people of similar age groups and trusted friends."

            v1(if not ExpChatNewSystemMessagesExperimentation.getNewSystemMessagesEnabled() then "CoreScripts.TextChat.ChatWindow.ChatDisabled.SettingOff" else "CoreScripts.TextChat.Description.TurnOnChatInSettings", nil, "Roblox.ChatDisabled.Info", translator, defaultSystemTextChannel, v2)

            return
        end

        if a1 == "SettingsDisabledVpc" then
            if ExpChatNewSystemMessagesExperimentation.isExperimentEnabled
                and ExpChatNewSystemMessagesExperimentation.isExperimentEnabled
                and not u910 then
                u910 = true
                ExpChatNewSystemMessagesExperimentation.logExposure()
            end

            v1 = displaySystemMessage
            local translator_2 = u837.translator
            local defaultSystemTextChannel_2 = u837.defaultSystemTextChannel
            v2 = if not ExpChatNewSystemMessagesExperimentation.getNewSystemMessagesEnabled() then
                "You can only view system messages here. Ask your parent for permission to chat in Communication settings."
            else
                "Ask your parent for permission to chat in Privacy>Communication settings."

            v1(if not ExpChatNewSystemMessagesExperimentation.getNewSystemMessagesEnabled() then "CoreScripts.TextChat.ChatWindow.ChatDisabled.AskForPermission" else "CoreScripts.TextChat.Description.AskYourParentForPermissionToChat", nil, "Roblox.ChatDisabled.Info", translator_2, defaultSystemTextChannel_2, v2)

            return
        end

        if a1 == "AgeCheckVpc" then
            if ExpChatNewSystemMessagesExperimentation.isExperimentEnabled
                and ExpChatNewSystemMessagesExperimentation.isExperimentEnabled
                and not u910 then
                u910 = true
                ExpChatNewSystemMessagesExperimentation.logExposure()
            end

            v1 = displaySystemMessage
            local translator_3 = u837.translator
            local defaultSystemTextChannel_3 = u837.defaultSystemTextChannel
            v2 = if not ExpChatNewSystemMessagesExperimentation.getNewSystemMessagesEnabled() then
                "You can only view system messages here. Ask your parent for permission to age check in Communication settings."
            else
                "Ask your parent for permission to chat in Privacy>Communication settings."

            v1(if not ExpChatNewSystemMessagesExperimentation.getNewSystemMessagesEnabled() then "CoreScripts.TextChat.ChatWindow.ChatDisabled.AskForPermissionToAgeCheck" else "CoreScripts.TextChat.Description.AskYourParentForPermissionToChat", nil, "Roblox.ChatDisabled.Info", translator_3, defaultSystemTextChannel_3, v2)

            return
        end

        if not canPlatformEnableChat() and a1 == "AgeVerificationRequired" then
            if ExpChatNewSystemMessagesExperimentation.isExperimentEnabled
                and ExpChatNewSystemMessagesExperimentation.isExperimentEnabled
                and not u910 then
                u910 = true
                ExpChatNewSystemMessagesExperimentation.logExposure()
            end

            v1 = displaySystemMessage
            translator_4 = u837.translator
            defaultSystemTextChannel_4 = u837.defaultSystemTextChannel
            v2 = if not ExpChatNewSystemMessagesExperimentation.getNewSystemMessagesEnabled() then
                "You can only view system messages here. To chat, get an age check in your Communication settings."
            else
                "Unlock chat with an age check in Privacy>Communication settings."

            v1(if not ExpChatNewSystemMessagesExperimentation.getNewSystemMessagesEnabled() then "CoreScripts.TextChat.ChatWindow.ChatDisabled.CheckAgeInSettings" else "CoreScripts.TextChat.Description.UnlockChatPrivacyCommunications", nil, "Roblox.ChatDisabled.Info", translator_4, defaultSystemTextChannel_4, v2)

            return
        end

        if a1 == "IdVerificationRequired" then
            if ExpChatNewSystemMessagesExperimentation.isExperimentEnabled
                and ExpChatNewSystemMessagesExperimentation.isExperimentEnabled
                and not u910 then
                u910 = true
                ExpChatNewSystemMessagesExperimentation.logExposure()
            end

            v1 = displaySystemMessage
            translator_4 = u837.translator
            defaultSystemTextChannel_4 = u837.defaultSystemTextChannel
            v2 = if not ExpChatNewSystemMessagesExperimentation.getNewSystemMessagesEnabled() then
                "You can only view system messages here. To chat, get an age check in your Communication settings."
            else
                "Unlock chat with an age check in Privacy>Communication settings."

            v1(if not ExpChatNewSystemMessagesExperimentation.getNewSystemMessagesEnabled() then "CoreScripts.TextChat.ChatWindow.ChatDisabled.CheckAgeInSettings" else "CoreScripts.TextChat.Description.UnlockChatPrivacyCommunications", nil, "Roblox.ChatDisabled.Info", translator_4, defaultSystemTextChannel_4, v2)

            return
        end

        if a1 == "AgeVerificationRequired" then
            if ExpChatNewSystemMessagesExperimentation.isExperimentEnabled
                and ExpChatNewSystemMessagesExperimentation.isExperimentEnabled
                and not u910 then
                u910 = true
                ExpChatNewSystemMessagesExperimentation.logExposure()
            end

            v1 = displaySystemMessage
            local translator_5 = u837.translator
            local defaultSystemTextChannel_5 = u837.defaultSystemTextChannel
            v2 = if not ExpChatNewSystemMessagesExperimentation.getNewSystemMessagesEnabled() then
                "You can only view system messages here. Get an age check to chat."
            else
                "Unlock chat with an age check."

            v1(if not ExpChatNewSystemMessagesExperimentation.getNewSystemMessagesEnabled() then "CoreScripts.TextChat.ChatWindow.ChatDisabled.GetAnAgeCheck" else "CoreScripts.TextChat.Description.UnlockChatWithAnAgeCheck", nil, "Roblox.ChatDisabled.Info", translator_5, defaultSystemTextChannel_5, v2)

            return
        end

        if FFlagExpChatRefactorEnabledMessageLogic and a1 == "Enabled" then
            coroutine.wrap(function()
                -- Line: 2021
                -- upvalues: FStringExpChatChatWithTFAmpFeatureName (upval)
                -- upvalues: FStringExpChatChatWithTFAmpNameSpace (upval), u184 (upval), AmpApiProvider (upval)
                -- upvalues: LocalPlayer (upval), AccessResponseEnum (upval), u857 (upval)
                -- upvalues: showVirtualChatEnabledSystemMessage (upval), displaySystemMessage (upval), u837 (upval)
                -- upvalues: canOnlyChatInRegion (upval), u608 (upval)
                if FStringExpChatChatWithTFAmpFeatureName ~= "" and FStringExpChatChatWithTFAmpNameSpace ~= "" then
                    local v1 = {FStringExpChatChatWithTFAmpFeatureName}
                    local v2 = AmpApiProvider.getFeatureAccess(v1, FStringExpChatChatWithTFAmpNameSpace)

                    if LocalPlayer.ChatAvailabilityStatus ~= "Enabled" then
                        return
                    end

                    v1 = nil

                    if v2.featureAccessList
                        and #v2.featureAccessList > 0
                        and v2.featureAccessList[1] then
                        v1 = v2.featureAccessList[1].access == AccessResponseEnum.Granted
                    end

                    if v1 == nil then
                        u184:error("No feature access list found after AMP call")
                        return
                    end

                    if v1 then
                        if u857 then
                            showVirtualChatEnabledSystemMessage("CoreScripts.TextChat.ChatWindow.ChatEnabled.ChatWithTF", nil, "Only your trusted friends can chat with you.")
                            return
                        end

                        displaySystemMessage("CoreScripts.TextChat.ChatWindow.ChatEnabled.ChatWithTF", nil, "Roblox.ChatEnabled.Info", u837.translator, u837.defaultSystemTextChannel, "Only your trusted friends can chat with you.")

                        return
                    end

                    if not canOnlyChatInRegion() then
                        u608()
                        return
                    end

                    if u857 then
                        showVirtualChatEnabledSystemMessage("CoreScripts.TextChat.ChatWindow.ChatEnabled.ChatInRegion", nil, "You can view system messages and chat with users in your region only.")
                        return
                    end

                    displaySystemMessage("CoreScripts.TextChat.ChatWindow.ChatEnabled.ChatInRegion", nil, "Roblox.ChatEnabled.Info", u837.translator, u837.defaultSystemTextChannel, "You can view system messages and chat with users in your region only.")

                    return
                end

                u184:error("AMP feature name or namespace are not set")
            end)()
            return
        end

        if a1 == "EnabledBubble" then
            if u857 then
                showVirtualChatEnabledSystemMessage("CoreScripts.TextChat.ChatWindow.ChatEnabled.ChatInRegion", nil, "You can view system messages and chat with users in your region only.")
                return
            end

            displaySystemMessage("CoreScripts.TextChat.ChatWindow.ChatEnabled.ChatInRegion", nil, "Roblox.ChatEnabled.Info", u837.translator, u837.defaultSystemTextChannel, "You can view system messages and chat with users in your region only.")

            return
        end

        if a1 == "Enabled" and canOnlyChatInRegion() then
            if u857 then
                showVirtualChatEnabledSystemMessage("CoreScripts.TextChat.ChatWindow.ChatEnabled.ChatInRegion", nil, "You can view system messages and chat with users in your region only.")
                return
            end

            displaySystemMessage("CoreScripts.TextChat.ChatWindow.ChatEnabled.ChatInRegion", nil, "Roblox.ChatEnabled.Info", u837.translator, u837.defaultSystemTextChannel, "You can view system messages and chat with users in your region only.")

            return
        end

        if a1 == "Enabled" then
            u608()
            return
        end

        if a1 ~= "AllUsers" and a1 ~= "NoOne" then
            if a1 == "Ineligible" or a1 ~= "Unknown" then
                displaySystemMessage("CoreScripts.TextChat.ChatWindow.ChatDisabled.OnlyViewSystemMessages", nil, "Roblox.ChatDisabled.Info", u837.translator, u837.defaultSystemTextChannel, "You can only view system messages here.")
            end

            return
        end

        if not getChatTranslationEnabled() then
            return
        end

        displaySystemMessage("CoreScripts.TextChat.ChatTranslation.ChatWindow.SystemMessageNew", nil, "Roblox.ChatTranslation.ChatWindow.SystemMessage", u837.translator, u837.defaultSystemTextChannel, "Roblox automatically translates supported languages in chat")
    end

    local u652 = 0
    local u656 = math.random(u392, u398)

    local function handleUserMessageIntentSent(a1)
        -- Line: 2147
        -- upvalues: u184 (upval), u846 (val), isUserChatEnabled (upval), LocalPlayer (val), u652 (ref), u656 (ref)
        -- upvalues: u392 (upval), u398 (upval), displaySystemMessage (upval), u837 (ref), GetTransparencyStore (upval)
        u184:debug("Handling a message from UserMessageIntentSent")
        u846.handleHiddenMessageReceived(a1)

        if not isUserChatEnabled(LocalPlayer.ChatAvailabilityStatus) then
            u652 = u652 + 1

            if u652 == u656 then
                u656 = u656 + math.random(u392, u398)
                displaySystemMessage("CoreScripts.TextChat.ChatWindow.ChatDisabled.DontMissMessages", nil, "Roblox.ChatDisabled.Info", u837.translator, u837.defaultSystemTextChannel, "Don’t miss messages. Unlock chat with an age check.")
            end
        end

        GetTransparencyStore(false).resetTextTransparency()
    end

    local function shouldConnectToUserMessageIntentSent()
        -- Line: 2174
        -- upvalues: FFlagExpChatEnableFOMOUpsell (upval), shouldShowFOMOUpsell (upval)
        -- upvalues: FFlagExpChatEnableCrossAgeChatActivity (upval), shouldShowCrossAgeChatActivity (upval)
        local v1 = FFlagExpChatEnableFOMOUpsell and shouldShowFOMOUpsell()
        local v2 = FFlagExpChatEnableCrossAgeChatActivity and shouldShowCrossAgeChatActivity()

        return v1 or v2
    end

    if LocalPlayer then
        if FFlagEnableModerateChatRemoteEvent then
            local u666 = getExperienceChatVisualConfig()
            local u669 = GetChatModerationStore(false)
            local u670 = false
            u837.moderateChatStoreDisposeEffect = Signals.createEffect(function(a1)
                -- Line: 2188
                -- upvalues: u669 (val), u670 (ref), displaySystemMessage (upval), u837 (ref)
                -- upvalues: NotificationModalsManager (upval), UIBlox (upval), u666 (val)
                local v1 = u669.getIsSettingEnabled(a1)

                if v1 ~= u670 then
                    if not v1 then
                        displaySystemMessage("CoreScripts.TextChat.MessageStatus.Warning.ModerateChatOff", nil, "Roblox.MessageStatus.Warning.ModerateChatOff", u837.translator, u837.defaultSystemTextChannel)

                        NotificationModalsManager.SetUIBloxToast({
                            iconImage = UIBlox.App.ImageSet.Images[u666.icon.off],
                            toastSubtitle = u837.translator:FormatByKey("CoreScripts.TextChat.Toast.ModerateChatOff.Subtitle.FriendsRename"),
                            toastTitle = u837.translator:FormatByKey("CoreScripts.TextChat.Toast.ModerateChatOff.Title"),
                        })
                    else
                        displaySystemMessage("CoreScripts.TextChat.MessageStatus.Warning.ModerateChatOn", nil, "Roblox.MessageStatus.Warning.ModerateChatOn", u837.translator, u837.defaultSystemTextChannel)

                        NotificationModalsManager.SetUIBloxToast({
                            iconImage = UIBlox.App.ImageSet.Images[u666.icon.off],
                            toastSubtitle = u837.translator:FormatByKey("CoreScripts.TextChat.Toast.ModerateChatOn.Subtitle"),
                            toastTitle = u837.translator:FormatByKey("CoreScripts.TextChat.Toast.ModerateChatOn.Title"),
                        })
                    end

                    u670 = v1
                end
            end)
        end

        local ChatAvailabilityStatus = LocalPlayer.ChatAvailabilityStatus
        u184:debug("Local player's initial ChatAvailabilityStatus is {}", ChatAvailabilityStatus)
        updateChatStatus(ChatAvailabilityStatus)

        local u720 = nil
        local v6 = FFlagExpChatEnableFOMOUpsell and shouldShowFOMOUpsell()
        local v7 = FFlagExpChatEnableCrossAgeChatActivity and shouldShowCrossAgeChatActivity()

        if v6 or v7 then
            u184:debug("Connecting to UserMessageIntentSent")

            u720 = textChatService.UserMessageIntentSent:Connect(handleUserMessageIntentSent)
        end

        ;(LocalPlayer:GetPropertyChangedSignal("ChatAvailabilityStatus")):Connect(function()
            -- Line: 2249
            -- upvalues: ChatAvailabilityStatus (ref), LocalPlayer (val), u184 (upval), updateChatStatus (val)
            -- upvalues: FFlagExpChatPresetChatEnabled (upval), FFlagExpChatPresetChatLoadTestEnabled (upval)
            -- upvalues: isUserChatEnabled (upval), initializePresetChat (upval), GetPresetChatStore (upval)
            -- upvalues: FFlagExpChatEnableFOMOUpsell (upval), shouldShowFOMOUpsell (upval)
            -- upvalues: FFlagExpChatEnableCrossAgeChatActivity (upval), shouldShowCrossAgeChatActivity (upval)
            -- upvalues: u720 (ref), textChatService (val), handleUserMessageIntentSent (val)
            -- upvalues: FFlagExpChatClearHiddenMessagesPostAgeCheck (upval), u846 (val), GetTransparencyStore (upval)
            local v1
            ChatAvailabilityStatus = LocalPlayer.ChatAvailabilityStatus

            u184:debug("Local player's ChatAvailabilityStatus has changed to {}", ChatAvailabilityStatus)
            updateChatStatus(ChatAvailabilityStatus)

            if FFlagExpChatPresetChatEnabled then
                if isUserChatEnabled(ChatAvailabilityStatus) then
                    v1 = not FFlagExpChatPresetChatEnabled and FFlagExpChatPresetChatLoadTestEnabled
                    initializePresetChat(GetPresetChatStore(false), v1)
                end
            elseif FFlagExpChatPresetChatLoadTestEnabled and isUserChatEnabled(ChatAvailabilityStatus) then
                v1 = not FFlagExpChatPresetChatEnabled and FFlagExpChatPresetChatLoadTestEnabled
                initializePresetChat(GetPresetChatStore(false), v1)
            end

            local v2 = FFlagExpChatEnableFOMOUpsell and shouldShowFOMOUpsell()
            v1 = FFlagExpChatEnableCrossAgeChatActivity and shouldShowCrossAgeChatActivity()

            if (v2 or v1) and not u720 then
                u184:debug("Connecting to UserMessageIntentSent")

                u720 = textChatService.UserMessageIntentSent:Connect(handleUserMessageIntentSent)
            end

            if FFlagExpChatEnableFOMOUpsell and isUserChatEnabled(ChatAvailabilityStatus) and u720 then
                if not FFlagExpChatEnableCrossAgeChatActivity or not shouldShowCrossAgeChatActivity() then
                    u184:debug("Disconnecting from UserMessageIntentSent")
                    u720:Disconnect()

                    if FFlagExpChatClearHiddenMessagesPostAgeCheck then
                        u846.handleHiddenMessagesCleared()
                        GetTransparencyStore(false).resetTextTransparency()
                    end
                end
            end

            u846.setCanLocalUserChat(isUserChatEnabled(ChatAvailabilityStatus))
        end)
    elseif isChatRegionLocked() then
        displaySystemMessage("CoreScripts.TextChat.ChatWindow.ChatDisabled.RegionUnavailable", nil, "Roblox.ChatDisabled.Info", u837.translator, u837.defaultSystemTextChannel, "You can only view system messages here. Chat is currently unavailable in your region.")
    end

    if FFlagExpChatPresetChatEnabled or FFlagExpChatPresetChatLoadTestEnabled then
        local v8 = not FFlagExpChatPresetChatEnabled and FFlagExpChatPresetChatLoadTestEnabled
        initializePresetChat(GetPresetChatStore(false), v8)
    end

    return {roactInstance = v5}
end