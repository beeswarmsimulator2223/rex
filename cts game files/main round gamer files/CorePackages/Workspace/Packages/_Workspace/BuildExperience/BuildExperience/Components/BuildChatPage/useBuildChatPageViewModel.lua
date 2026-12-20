-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildChatPage.useBuildChatPageViewModel
-- Decompile time: 166.09 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(BuildExperience.Components.ModelPicker.ModelPickerTypes)

local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperienceCompactEmptyState = require(BuildExperience.Flags.FFlagBuildExperienceCompactEmptyState)
local FFlagBuildDisableNewGameComposerAutoFocus = require(BuildExperience.Flags.FFlagBuildDisableNewGameComposerAutoFocus)
local FFlagBuildChatPasteAsAttachment = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachTextFiles = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildChatAttachPhotos = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local useBuildModelSelection = require(BuildExperience.Chat.useBuildModelSelection)
local GetBuildModelSelectionStore = require(BuildExperience.Stores.GetBuildModelSelectionStore)
local GuiService = game:GetService("GuiService")
local MessageBusService = game:GetService("MessageBusService")
local UserInputService = game:GetService("UserInputService")

require(Parent.DataHydration.BuildGameCards)

local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local UniverseConfiguration = require(Parent.DataHydration.UniverseConfiguration)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(BuildExperience.Chat.chatTypes)

local useChatPlaytestFooter = require(BuildExperience.Chat.useChatPlaytestFooter)
local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceDeveloperProductContext = require(BuildExperience.Flags.FFlagBuildExperienceDeveloperProductContext)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local FFlagBuildRequestPromptChipsOnEdit = require(BuildExperience.Flags.FFlagBuildRequestPromptChipsOnEdit)
local FFlagSendTemplateContextWithPrompt = require(BuildExperience.Flags.FFlagSendTemplateContextWithPrompt)
local ftuxChipSelection = require(BuildExperience.Chat.ftuxChipSelection)
local FFlagBuildPublishSheetReturnOnBack = require(BuildExperience.Flags.FFlagBuildPublishSheetReturnOnBack)
local useBuildPromptChipRequests = require(BuildExperience.Chat.useBuildPromptChipRequests)
local FFlagBuildExperienceFTUXLandingCard = require(BuildExperience.Flags.FFlagBuildExperienceFTUXLandingCard)
local useIsNewBuildUser = require(BuildExperience.utils.useIsNewBuildUser)
local useBuildPromptDraft = require(BuildExperience.Chat.useBuildPromptDraft)
local useChatSessionCore = require(BuildExperience.Chat.useChatSessionCore)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

require(BuildExperience.Telemetry.getCreatorCreditUsageImpressionParameters)

local FFlagBuildExperienceChatOpenId = require(BuildExperience.Flags.FFlagBuildExperienceChatOpenId)
local FFlagBuildExperienceComposerDictation = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local useDictationTelemetryGranularity = require(BuildExperience.Components.Chat.useDictationTelemetryGranularity)
local FFlagBuildExperienceClickEventIds = require(BuildExperience.Flags.FFlagBuildExperienceClickEventIds)
local GetBuildPromptChipsStore = require(BuildExperience.Stores.GetBuildPromptChipsStore)
local GetBuildOverflowMenuStore = require(BuildExperience.Stores.GetBuildOverflowMenuStore)
local GetCreatorAgentResumeStore = require(BuildExperience.Stores.GetCreatorAgentResumeStore)
local promptChipsStatus = require(BuildExperience.Stores.GetBuildPromptChipsStore.promptChipsStatus)

require(script.Parent.BuildChatPageView)

local FFlagBuildEnableFTUXChips = require(BuildExperience.Flags.FFlagBuildEnableFTUXChips)
local FFlagBuildExperienceFTUXChipSendGuidance = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipSendGuidance)
local FFlagBuildExperienceFTUXChipConversationIdTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipConversationIdTelemetry)
local FFlagBuildExperienceFTUXChipExhaustedTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipExhaustedTelemetry)
local FFlagBuildFTUXChipInfiniteScroll = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)
local useCreatorCreditChatUpsellViewModel = require(script.Parent.useCreatorCreditChatUpsellViewModel)
local FFlagBuildExperienceLibrary = require(Parent.SharedFlags).FFlagBuildExperienceLibrary
local FFlagBuildExperienceAnalytics = require(Parent.SharedFlags).FFlagBuildExperienceAnalytics
local FFlagBuildExperienceUnreadService = require(BuildExperience.Flags.FFlagBuildExperienceUnreadService)
local FFlagBuildExperienceSuggestedContentRating = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local useSuggestedContentRatingAttention = if not FFlagBuildExperienceSuggestedContentRating then
    nil
else
    require(BuildExperience.Components.SuggestedContentRatingCard.useSuggestedContentRatingAttention)
local FFlagBuildAdsFundedNotCreatedError = require(Parent.SharedFlags).FFlagBuildAdsFundedNotCreatedError
local FFlagBuildAdUpsell = require(BuildExperience.Flags.FFlagBuildAdUpsell)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local FFlagBuildAgentAdCampaignCard = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local useAgentAdCampaignChatViewModel = if not FFlagBuildAgentAdCampaignCard then
    nil
else
    require(script.Parent.useAgentAdCampaignChatViewModel)
local FFlagEnableBuildAdPromotion = require(BuildExperience.Flags.FFlagEnableBuildAdPromotion)
local GetAdUpsellEventStore = if not FFlagBuildAdUpsell then
    nil
else
    require(BuildExperience.Stores.GetAdUpsellEventStore)
local GameConfigurationLabels = if FFlagBuildAdUpsell then
    require(BuildExperience.utils.GameConfigurationLabels)
else
    if not FFlagEnableBuildAdPromotion then
        nil
    else
        require(BuildExperience.utils.GameConfigurationLabels)
local useAdUpsellChatViewModel = if not FFlagBuildAdUpsell then
    nil
else
    require(script.Parent.useAdUpsellChatViewModel)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local useGamePermissions = require(BuildExperience.useGamePermissions)
local FFlagBuildExperiencePlaytestCardPublishCta = require(BuildExperience.Flags.FFlagBuildExperiencePlaytestCardPublishCta)
local FFlagBuildExperienceManageDevProduct = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagBuildInspirationTab = require(BuildExperience.Flags.FFlagBuildInspirationTab)
local FFlagBuildExperiencePromptQueue = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)
local useKeepComposerFocusOnSend = require(BuildExperience.PromptQueue.useKeepComposerFocusOnSend)
local usePromptQueue = if not FFlagBuildExperiencePromptQueue then
    nil
else
    require(BuildExperience.PromptQueue.usePromptQueue)

require(BuildExperience.PromptQueue.PromptQueueUiTypes)

local FFlagBuildChatCardCarousel = require(BuildExperience.Flags.FFlagBuildChatCardCarousel)
local FFlagBuildChatCardCarouselTelemetry = require(BuildExperience.Flags.FFlagBuildChatCardCarouselTelemetry)
local useBuildChatCarouselCards = require(BuildExperience.Components.BuildChatCarousel.useBuildChatCarouselCards)
local EngineFeature = game:GetEngineFeature("BuildAppStorageKey")
local BuildAppStorage = if not EngineFeature then
    nil
else
    require(BuildExperience.Storage.BuildAppStorage)
local default = require(Parent.LinkingProtocol).LinkingProtocol.default
local PermissionsProtocol = require(Parent.PermissionsProtocol).PermissionsProtocol
local useTokens = Foundation.Hooks.useTokens
local MessageId = MessageBusService:GetMessageId("Realtime", "appResume")
local u385 = {allComplete = false, groups = {}}
local u387 = {
    "1 of 4: What type of game do you want to create",
    "2 of 4: Pick a style",
    "3 of 4: Pick a location",
    "4 of 4: What do players do?",
    "Looks fun! Hit send",
}

local function neverGateSend() -- Line: 188
    return false
end

local u394 = {
    adUpsellFreePromotionsRemaining = 0,
    isAdUpsellCreatePending = false,
    isAdCampaignSheetOpen = false,
    hasAdCampaignCreateError = false,
    isAdCampaignCreatedToastVisible = false,
    adUpsellCards = {},
}

function u394.onAdCampaignCreatedToastDismiss() -- Line: 208
end

function u394.onAdUpsellCreate() -- Line: 209
end

function u394.onAdUpsellDismiss() -- Line: 210
end

function u394.onAdUpsellImpression() -- Line: 211
end

function u394.onAdCampaignSheetClose() -- Line: 212
end

function u394.onAdCampaignSheetCreate() -- Line: 213
end

local u402 = {isSheetOpen = false, isCreatePending = false, hasCreateError = false}

function u402.onOfferSelected() -- Line: 223
end

function u402.isCreateDisabled() -- Line: 224
    return true
end

function u402.getCardState() -- Line: 227
    return nil
end

function u402.onSheetClose() -- Line: 230
end

function u402.onSheetCreate() -- Line: 231
end

local function getKeyboardTop() -- Line: 274; upvalues: UserInputService (val), GuiService (val)
    if not UserInputService.OnScreenKeyboardVisible then
        return 0
    end

    return (math.max(0, UserInputService.OnScreenKeyboardPosition.Y - (GuiService:GetGuiInset()).Y))
end

local function useUniverseSummary(a1)
    -- Line: 282
    -- upvalues: UniverseConfiguration (val), React (val), Signals (val), SignalsReact (val)
    -- types: a1: number?
    local u3 = UniverseConfiguration.getUniverseConfigurationStore()
    return SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 284; upvalues: Signals (upval), a1 (val), u3 (val)
                return Signals.createComputed(function(a1_2) -- Line: 285; upvalues: a1 (upval), u3 (upval)
                    if a1 ~= nil and a1 ~= 0 then
                        return u3.getAndFetchSummary(a1).data(a1_2)
                    end

                    return nil
                end)
            end,
            {u3, a1}
        ))
    )
end

local function fetchCachedUniverseSummary(a1) -- Line: 296; upvalues: UniverseConfiguration (val); types: a1: number
    local v1 = UniverseConfiguration.getUniverseConfigurationStore()

    if v1.getSummary(a1).data(false) ~= nil then
        v1.fetchSummary(a1)
    end
end

local function getResolvedSessionId(a1, a2, a3) -- Line: 307; types: a1: table, a2: string?, a3: number?
    local v1

    if a2 ~= nil and a2 ~= "" then
        return a2
    end

    local v2, v3 = a1, a3

    for i = #a1, 1, -1 do
        v1 = v2[i]

        if v1.kind == "assistant_turn" and v1.sessionId ~= nil then
            if v3 ~= nil and v1.universeId ~= v3 then
                continue
            end

            return v1.sessionId
        end
    end

    return nil
end

local function getHydratedExperienceName(a1, a2) -- Line: 328; types: a1: string
    local name = if a2 == nil then nil else a2.name

    if typeof(name) == "string" and name ~= "" then
        return name
    end

    return a1
end

local function hasUserMessage(a1) -- Line: 336; types: a1: table
    for i, j in a1 do
        if j.kind == "user_message" then
            return true
        end
    end

    return false
end

local function usePromptChipViewModel(a1, a2, a3, a4)
    -- Line: 345
    -- upvalues: neverGateSend (val), FFlagBuildEnableFTUXChips (val), FFlagBuildRequestPromptChipsOnEdit (val)
    -- upvalues: GetBuildPromptChipsStore (val), FFlagBuildExperienceFTUXChipConversationIdTelemetry (val), React (val)
    -- upvalues: useBuildPromptChipRequests (val), FFlagBuildExperienceFTUXChipSendGuidance (val)
    -- upvalues: FFlagSendTemplateContextWithPrompt (val), SignalsReact (val), promptChipsStatus (val)
    -- upvalues: FFlagBuildExperienceFTUXChipExhaustedTelemetry (val), FFlagBuildFTUXChipInfiniteScroll (val)
    -- upvalues: u387 (val)
    -- types: a3: boolean
    local v1, v2, v3
    local v4 = {}
    local v5 = false

    local function v6() -- Line: 353
    end

    local onChipExhausted = nil
    local setComposerText = a1.setComposerText
    local setPrefilledComposerText = a1.setPrefilledComposerText
    local v7 = nil
    local v8 = false
    local v9 = neverGateSend

    if not FFlagBuildEnableFTUXChips and not FFlagBuildRequestPromptChipsOnEdit then
        return {
            promptChips = v4,
            isPromptChipsLoading = v5,
            onPromptChipActivated = v6,
            onPromptChipExhausted = onChipExhausted,
            onComposerChanged = setComposerText,
            onPrefilledComposerText = setPrefilledComposerText,
            guidanceText = v7,
            isSendGated = v8,
            isSendGatedNow = v9,
        }
    end

    local v10 = GetBuildPromptChipsStore()
    local isHistoryHydrationComplete = FFlagBuildEnableFTUXChips

    if isHistoryHydrationComplete then
        isHistoryHydrationComplete = not a3

        if isHistoryHydrationComplete then
            isHistoryHydrationComplete = a1.isHistoryHydrationComplete

            if isHistoryHydrationComplete then
                isHistoryHydrationComplete = not a1.isHistoryLoading

                if isHistoryHydrationComplete then
                    isHistoryHydrationComplete = #a1.messages == 0
                end
            end
        end
    end

    local v11 = ("%*:%*:%*"):format(a2.universeId or 0, a2.placeId or 0, a2.sessionId or "new")
    local currentSessionId = if not FFlagBuildExperienceFTUXChipConversationIdTelemetry then
        a2.sessionId
    else
        a1.currentSessionId
    local useMemo = React.useMemo
    local v12 = {a2.universeId or 0, a2.placeId or 0, currentSessionId or ""}
    local u65 = useBuildPromptChipRequests(
        v10,
        {
            isActive = isHistoryHydrationComplete,
            sessionKey = v11,
            shouldRequestInitialChips = isHistoryHydrationComplete,
            telemetryGranularity = useMemo(
                function() -- Line: 386; upvalues: a2 (val), currentSessionId (val)
                    return {
                        universeId = a2.universeId,
                        placeId = a2.placeId,
                        conversationId = currentSessionId,
                    }
                end,
                v12
            ),
        }
    )
    local u69 = React.useRef(nil)
    local v13 = 0

    local function u93(a1) -- Line: 403; types: a1: number
    end

    local v14 = false

    local function u100(a1) -- Line: 405; types: a1: boolean
    end

    local u105 = {current = false}
    local u110 = {current = 0}
    local u115 = {current = false}
    local u85 = {current = 0}
    local u120 = {current = 0}

    if FFlagBuildExperienceFTUXChipSendGuidance or FFlagSendTemplateContextWithPrompt then
        u85 = React.useRef(0)
    end

    if FFlagBuildExperienceFTUXChipSendGuidance then
        v1, v2 = React.useState(0)
        v13 = v1
        u93 = v2
        v1, v2 = React.useState(false)
        v14 = v1
        u100 = v2
        u105 = React.useRef(false)
        u110 = React.useRef(0)
        u115 = React.useRef(false)
        u120 = React.useRef(0)
        v3 = {v11}

        React.useEffect(
            function()
                -- Line: 421
                -- upvalues: u110 (ref), u85 (ref), FFlagSendTemplateContextWithPrompt (upval), u120 (ref), u93 (ref)
                -- upvalues: u100 (ref), u105 (ref), u69 (val)
                u110.current = 0
                u85.current = if not FFlagSendTemplateContextWithPrompt then 0 else u85.current + 1
                u120.current = 0

                u93(0)
                u100(false)

                u105.current = false
                u69.current = nil
            end,
            v3
        )

        local useCallback = React.useCallback
        v3 = {a1.setPrefilledComposerText}
        setPrefilledComposerText = useCallback(
            function(a1_2) -- Line: 432; upvalues: u105 (ref), u100 (ref), a1 (val); types: a1_2: string
                if a1_2 ~= "" then
                    u105.current = true
                    u100(true)
                end

                a1.setPrefilledComposerText(a1_2)
            end,
            v3
        )
    end

    if FFlagBuildEnableFTUXChips then
        local v15
        v1 = SignalsReact.useSignalState(v10.getChips)
        v2 = SignalsReact.useSignalState(v10.getStatus)
        v4 = if not isHistoryHydrationComplete then {} else v1
        v5 = isHistoryHydrationComplete and v2 == promptChipsStatus.PROMPT_CHIPS_STATUS.Loading

        if FFlagSendTemplateContextWithPrompt then
            local useEffect_2 = React.useEffect
            v15 = {v11, isHistoryHydrationComplete, a4, a1.ftuxRetrySelection}

            useEffect_2(
                function() -- Line: 448; upvalues: a4 (val), isHistoryHydrationComplete (val), a1 (val), u85 (ref)
                    local u0 = a4
                    u0.reset()

                    if isHistoryHydrationComplete and a1.ftuxRetrySelection ~= nil then
                        u0.restore(a1.ftuxRetrySelection)
                    end

                    return function() -- Line: 454; upvalues: u0 (val), u85 (upval)
                        u0.reset()

                        local v1 = u85
                        v1.current = v1.current + 1
                    end
                end,
                v15
            )
        end

        local useCallback_2 = React.useCallback
        v15 = {
            a1.composerText,
            a1.setComposerText,
            u65,
            u69,
            u85,
            u120,
            isHistoryHydrationComplete,
            a4,
        }
        v6 = useCallback_2(
            function(a1_2)
                -- Line: 461
                -- upvalues: a1 (val), FFlagBuildExperienceFTUXChipSendGuidance (upval)
                -- upvalues: FFlagSendTemplateContextWithPrompt (upval), u85 (ref), u120 (ref), u65 (val), u69 (val)
                -- upvalues: a4 (val), isHistoryHydrationComplete (val), u110 (ref), u93 (ref)
                local u5 = a1.composerText:getValue()

                if FFlagBuildExperienceFTUXChipSendGuidance or FFlagSendTemplateContextWithPrompt then
                    local v1 = u85
                    v1.current = v1.current + 1
                end

                local current = u85.current
                local current_2 = u120.current

                u65.requestChipsForSelection(
                    u5,
                    a1_2,
                    function(a1_3)
                        -- Line: 468
                        -- upvalues: FFlagBuildExperienceFTUXChipSendGuidance (upval)
                        -- upvalues: FFlagSendTemplateContextWithPrompt (upval), current (val), u85 (upval), a1 (upval)
                        -- upvalues: u5 (val), u69 (upval), a4 (upval), a1_2 (val), current_2 (val), u120 (upval)
                        -- upvalues: isHistoryHydrationComplete (upval), u110 (upval), u93 (upval)
                        local v1

                        if FFlagBuildExperienceFTUXChipSendGuidance then
                            if current == u85.current then
                                v1 = a1.composerText:getValue()

                                if v1 == u5 then
                                    u69.current = a1_3

                                    if FFlagSendTemplateContextWithPrompt then
                                        v1 = a4
                                        v1.addChip(a1_2.id or a1_2.value, u5)
                                        v1.setResolvedPrompt(a1_3, u5)
                                    end

                                    a1.setComposerText(a1_3)

                                    if FFlagBuildExperienceFTUXChipSendGuidance
                                        and current_2 == u120.current
                                        and isHistoryHydrationComplete
                                        and a1_3 ~= u5 then
                                        u110.current = math.min(u110.current + 1, 4)
                                        u93(u110.current)
                                    end
                                end
                            end
                        elseif not FFlagSendTemplateContextWithPrompt or current == u85.current then
                            v1 = a1.composerText:getValue()

                            if v1 == u5 then
                                u69.current = a1_3

                                if FFlagSendTemplateContextWithPrompt then
                                    v1 = a4
                                    v1.addChip(a1_2.id or a1_2.value, u5)
                                    v1.setResolvedPrompt(a1_3, u5)
                                end

                                a1.setComposerText(a1_3)

                                if FFlagBuildExperienceFTUXChipSendGuidance
                                    and current_2 == u120.current
                                    and isHistoryHydrationComplete
                                    and a1_3 ~= u5 then
                                    u110.current = math.min(u110.current + 1, 4)
                                    u93(u110.current)
                                end
                            end
                        end
                    end
                )
            end,
            v15
        )

        if FFlagBuildExperienceFTUXChipExhaustedTelemetry or FFlagBuildFTUXChipInfiniteScroll then
            onChipExhausted = u65.onChipExhausted
        end
    end

    if FFlagBuildExperienceFTUXChipSendGuidance
        and isHistoryHydrationComplete
        and #a1.composerImages == 0
        and #a1.composerResourceAttachments == 0 then
        if #v4 > 0 or v5 then
            v1 = false

            if v13 == 0 then
                v1 = a1.composerText:getValue() ~= ""
            end

            v7 = if v14 then nil else if not v1 then u387[v13 + 1] else nil
            v8 = not v14 and not v1 and v13 < 3
        end
    end

    if FFlagBuildExperienceFTUXChipSendGuidance then
        u115.current = v8
        v9 = React.useCallback(
            function() -- Line: 525; upvalues: u115 (ref), u105 (ref), u110 (ref)
                return u115.current and not u105.current and u110.current < 3
            end,
            {}
        )
    end

    if FFlagBuildRequestPromptChipsOnEdit or FFlagBuildExperienceFTUXChipSendGuidance then
        local useCallback_4 = React.useCallback
        v3 = {a1.setComposerText, u65, u69, isHistoryHydrationComplete}
        setComposerText = useCallback_4(
            function(a1_2)
                -- Line: 532
                -- upvalues: a1 (val), u69 (val), FFlagBuildExperienceFTUXChipSendGuidance (upval), u120 (ref)
                -- upvalues: u105 (ref), u100 (ref), FFlagBuildRequestPromptChipsOnEdit (upval), u65 (val)
                -- types: a1_2: string
                a1.setComposerText(a1_2)

                if u69.current == a1_2 then
                    u69.current = nil
                    return
                end

                u69.current = nil

                if FFlagBuildExperienceFTUXChipSendGuidance then
                    local v1 = u120
                    v1.current = v1.current + 1
                end

                if FFlagBuildExperienceFTUXChipSendGuidance then
                    u105.current = true
                    u100(true)
                end

                if FFlagBuildRequestPromptChipsOnEdit then
                    u65.requestChipsForEdit(a1_2)
                end
            end,
            v3
        )
    end

    return {
        promptChips = v4,
        isPromptChipsLoading = v5,
        onPromptChipActivated = v6,
        onPromptChipExhausted = onChipExhausted,
        onComposerChanged = setComposerText,
        onPrefilledComposerText = setPrefilledComposerText,
        guidanceText = v7,
        isSendGated = v8,
        isSendGatedNow = v9,
    }
end

local function useChatOpen(a1) -- Line: 571; upvalues: React (val), CreatorAgentChat (val)
    local v1 = React.useRef(nil)

    if a1.chatOpenId ~= nil then
        v1.current = a1.chatOpenId
    end

    local current = v1.current

    if current ~= nil then
        CreatorAgentChat.chatOpenTelemetry.open(current, a1.universeId)

        if a1.universeId ~= nil then
            CreatorAgentChat.chatOpenTelemetry.setUniverseId(current, a1.universeId)
        end
    end

    local v2 = {current}
    React.useEffect(
        function() -- Line: 585; upvalues: current (val), CreatorAgentChat (upval)
            if current == nil then
                return nil
            end

            local u2 = current

            return function() -- Line: 590; upvalues: CreatorAgentChat (upval), u2 (val)
                CreatorAgentChat.chatOpenTelemetry.close(u2)
            end
        end,
        v2
    )

    return current
end

local function useChatOpenSessionLink(a1, a2, a3)
    -- Line: 600
    -- upvalues: React (val), CreatorAgentChat (val), sendBuildExperienceEvent (val)
    -- types: a1: string?, a3: string?
    local u6 = React.useRef(nil)
    local sessionId = a3

    if not sessionId then
        sessionId = a2.sessionId
    end

    if a1 ~= nil then
        CreatorAgentChat.chatOpenTelemetry.setSessionId(a1, sessionId)
    end

    local v1 = {a1, sessionId}
    React.useEffect(
        function()
            -- Line: 608
            -- upvalues: a1 (val), sessionId (val), u6 (val), sendBuildExperienceEvent (upval), a2 (val)
            if a1 ~= nil and sessionId ~= nil then
                local current = u6.current

                if current == nil
                    or current.chatOpenId ~= a1
                    or current.sessionId ~= sessionId then
                    u6.current = {chatOpenId = a1, sessionId = sessionId}
                    sendBuildExperienceEvent(
                        "CHAT_SESSION_LINKED",
                        {
                            universeId = a2.universeId,
                            placeId = a2.placeId,
                            conversationId = sessionId,
                            chatOpenId = a1,
                        }
                    )
                end
            end
        end,
        v1
    )
end

local function useAdCampaignCreatedToastView(a1, a2, a3)
    -- Line: 625
    -- upvalues: React (val), sendBuildExperienceEvent (val)
    -- types: a1: number?, a2: string?, a3: function?
    local v1 = {a1, a2, a3}
    local v2 = React.useCallback(
        function() -- Line: 630; upvalues: sendBuildExperienceEvent (upval), a1 (val), a2 (val), a3 (val)
            sendBuildExperienceEvent(
                "AD_CAMPAIGN_VIEW_CLICK",
                {universeId = a1, conversationId = a2},
                {
                    context = "success_toast",
                    isInExperience = if game.GameId ~= 0 then "true" else "false",
                }
            )

            if a3 ~= nil then
                a3()
            end
        end,
        v1
    )

    if a3 ~= nil then
        return v2
    end

    return nil
end

local function useCreatorCreditUpsell(a1, a2, a3, a4, a5, a6)
    -- Line: 642
    -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (val), React (val), useCreatorCreditChatUpsellViewModel (val)
    -- upvalues: FFlagBuildExperienceModelPicker (val)
    -- types: a1: table, a4: table, a5: function?, a6: string?
    local v1, v2, v3
    local currentSessionId = a2.currentSessionId

    if not currentSessionId then
        currentSessionId = a1.target.sessionId
    end

    local u12 = a1.isFocusedForCardTelemetry ~= false

    if not FFlagBuildExperienceAdsAndRobuxTelemetry then
        v2 = nil
    else
        local useMemo = React.useMemo
        local v4 = {
            a1.target.universeId,
            a1.target.placeId,
            currentSessionId,
            a6,
            u12,
        }
        v2 = useMemo(
            function() -- Line: 654; upvalues: a1 (val), currentSessionId (val), a6 (val), u12 (val)
                return {
                    context = "chat_card",
                    granularity = {
                        universeId = a1.target.universeId,
                        placeId = a1.target.placeId,
                        conversationId = currentSessionId,
                        chatOpenId = a6,
                    },
                    isSurfaceVisible = u12,
                }
            end,
            v4
        )
    end

    if not FFlagBuildExperienceAdsAndRobuxTelemetry then
        v3 = nil
    else
        v1 = {a5}
        v3 = React.useCallback(
            function() -- Line: 669; upvalues: a5 (val)
                if a5 ~= nil then
                    a5("chat_card")
                end
            end,
            v1
        )
    end

    v1 = {}
    v1.namedTier = if not FFlagBuildExperienceModelPicker then
        nil
    else
        if not a3 then
            nil
        else
            if a3.selectedId ~= "advanced" then
                nil
            else
                if not a3.internalTesting then
                    "advanced"
                else
                    if a3.internalTesting.isSelected then nil else "advanced"
    v1.onOpenCreatorCreditPage = if v3 == nil then a5 else if a5 == nil then a5 else v3
    v1.outOfCreditsPromptFailureCount = if not FFlagBuildExperienceModelPicker then
        a4.count
    else
        if not a2.fundingFailure then nil else a2.fundingFailure.count
    v1.outOfCreditsPromptFailureReason = if not FFlagBuildExperienceModelPicker then
        a4.reason
    else
        if not a2.fundingFailure then nil else a2.fundingFailure.reason
    v1.isAssistantResponding = a2.isAssistantResponding
    v1.telemetry = v2

    return useCreatorCreditChatUpsellViewModel(v1)
end

local function useChatPromptDraft(a1, a2, a3)
    -- Line: 696
    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (val), useBuildPromptDraft (val)
    -- upvalues: FFlagBuildExperienceDeveloperProductContext (val), FFlagBuildChatAttachmentTelemetry (val)
    -- upvalues: FFlagBuildExperienceManageDevProduct (val), FFlagBuildInspirationTab (val)
    -- types: a1: table, a3: table
    if FFlagBuildExperienceMonetizationNativeUI then
        local v1 = if not FFlagBuildExperienceDeveloperProductContext then nil else a2
        local v2 = if not FFlagBuildChatAttachmentTelemetry then nil else "build_chat_page"

        useBuildPromptDraft(a1.target.universeId, a1.target.sessionId, a3.onPrefilledComposerText, a2.sendMessage, a1.isFocused ~= false, v1, v2)

        return
    end

    if FFlagBuildExperienceManageDevProduct or FFlagBuildInspirationTab then
        useBuildPromptDraft(a1.target.universeId, a1.target.sessionId, a3.onPrefilledComposerText, a2.sendMessage, nil, if not FFlagBuildExperienceDeveloperProductContext then nil else a2, if not FFlagBuildChatAttachmentTelemetry then nil else "build_chat_page")
    end
end

return function(a1)
    -- Line: 725
    -- upvalues: useTokens (val), useUniverseSummary (val), GetBuildOverflowMenuStore (val)
    -- upvalues: GetCreatorAgentResumeStore (val), React (val), FFlagBuildExperienceCompactEmptyState (val)
    -- upvalues: EngineFeature (val), BuildAppStorage (val), UserInputService (val), GuiService (val)
    -- upvalues: PermissionsProtocol (val), MessageBusService (val), MessageId (val), default (val)
    -- upvalues: FFlagBuildCheckGamePermissions (val), useGamePermissions (val), FFlagBuildExperienceChatOpenId (val)
    -- upvalues: useChatOpen (val), FFlagBuildExperienceModelPicker (val), GetBuildModelSelectionStore (val)
    -- upvalues: CreatorAgentChat (val), FFlagBuildAdUpsell (val), GetAdUpsellEventStore (val)
    -- upvalues: FFlagSendTemplateContextWithPrompt (val), ftuxChipSelection (val), useChatSessionCore (val)
    -- upvalues: FFlagBuildDisableNewGameComposerAutoFocus (val), FFlagBuildExperiencePromptQueue (val)
    -- upvalues: usePromptQueue (val), useKeepComposerFocusOnSend (val), useChatOpenSessionLink (val)
    -- upvalues: FFlagBuildExperienceComposerDictation (val), FFlagBuildChatAttachmentTelemetry (val)
    -- upvalues: useDictationTelemetryGranularity (val), FFlagBuildChatCardCarousel (val)
    -- upvalues: FFlagBuildChatCardCarouselTelemetry (val), useBuildChatCarouselCards (val)
    -- upvalues: usePromptChipViewModel (val), FFlagBuildExperienceFTUXChipSendGuidance (val)
    -- upvalues: useBuildModelSelection (val), FFlagBuildExperienceAnalytics (val), useChatPromptDraft (val)
    -- upvalues: useChatPlaytestFooter (val), UniverseConfiguration (val)
    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (val), FFlagBuildExperienceAdsAndRobuxTelemetry (val)
    -- upvalues: FFlagEnableBuildAdPromotion (val), useCreatorCreditUpsell (val), GameConfigurationLabels (val)
    -- upvalues: FFlagBuildExperienceLibrary (val), getResolvedSessionId (val), useAdUpsellChatViewModel (val)
    -- upvalues: u394 (val), useAdCampaignCreatedToastView (val), FFlagBuildAgentAdCampaignCard (val)
    -- upvalues: useAgentAdCampaignChatViewModel (val), u402 (val), FFlagBuildExperienceSuggestedContentRating (val)
    -- upvalues: useSuggestedContentRatingAttention (val), FFlagBuildExperienceUnreadService (val)
    -- upvalues: FFlagBuildPublishSheetReturnOnBack (val), FFlagBuildExperiencePlaytestCardPublishCta (val)
    -- upvalues: FFlagBuildExperienceClickEventIds (val), sendBuildExperienceEvent (val), u385 (val)
    -- upvalues: FFlagBuildExperienceFTUXLandingCard (val), useIsNewBuildUser (val)
    -- upvalues: FFlagBuildAdsFundedNotCreatedError (val), FFlagBuildChatPasteAsAttachment (val)
    -- upvalues: FFlagBuildChatAttachTextFiles (val), FFlagBuildChatAttachPhotos (val)
    -- types: a1: table
    local u1128, u1285, u1367, u1417, u277, u35, u745, u902, u906, useCallback_15, useCallback_16, useCallback_17,
        useEffect_4, useEffect_5, useEffect_6, useEffect_7, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13,
        v14, v15, v16, v17, v18, v19, v20, v21, v22, v23
    local v24 = useTokens()
    local u6 = useUniverseSummary(a1.target.universeId)
    local v25 = GetBuildOverflowMenuStore()
    local u10 = GetCreatorAgentResumeStore()
    local v26, u15 = React.useState(nil)
    local v27, u20 = React.useState(false)
    local v28 = false

    local function u30(a1) -- Line: 733
    end

    if FFlagBuildExperienceCompactEmptyState then
        local v29
        v1, v29 = React.useState(false)
        v28 = v1
        u30 = v29
    end

    v1, u35 = React.useState(nil)
    local v30, u40 = React.useState(function() -- Line: 740; upvalues: EngineFeature (upval), BuildAppStorage (upval)
        return EngineFeature and BuildAppStorage.isPushNotificationsUpsellDismissedPermanently()
    end)
    local u44, u45 = React.useState(false)
    local v31, u50 = React.useState(false)
    local v32, u55 = React.useState(function() -- Line: 746; upvalues: EngineFeature (upval), BuildAppStorage (upval)
        return EngineFeature and BuildAppStorage.wasPushNotificationsUpsellShownToday()
    end)
    local u59, u60 = React.useState(false)
    local u64 = React.useRef(false)
    local useState_3 = React.useState

    if UserInputService.OnScreenKeyboardVisible then
        local GuiInset = GuiService:GetGuiInset()
        v2 = math.max(0, UserInputService.OnScreenKeyboardPosition.Y - GuiInset.Y)
    else
        v2 = 0
    end

    local v33, u86 = useState_3(v2)
    local v34, u91 = React.useState(0)
    local u99 = React.useCallback(
        function() -- Line: 756; upvalues: PermissionsProtocol (upval), u64 (val), u35 (val), u50 (val)
            return (PermissionsProtocol.default:hasPermissions({PermissionsProtocol.Permissions.POST_NOTIFICATIONS})):andThen(
                function(a1)
                    -- Line: 761
                    -- upvalues: u64 (upval), u35 (upval), PermissionsProtocol (upval), u50 (upval)
                    if u64.current then
                        u35(a1.status)

                        if a1.status == PermissionsProtocol.Status.AUTHORIZED then
                            u50(false)
                        end
                    end
                end,
                function() -- Line: 768
                end
            )
        end,
        {}
    )
    local v35 = {u99}

    React.useEffect(
        function() -- Line: 773; upvalues: u64 (val), u99 (val), MessageBusService (upval), MessageId (upval)
            u64.current = true
            u99()

            local u11 = MessageBusService:Subscribe(MessageId, u99, false, true)

            return function() -- Line: 778; upvalues: u64 (upval), u11 (val)
                u64.current = false
                u11:Disconnect()
            end
        end,
        v35
    )

    v35 = {u44}
    local v36 = React.useCallback(
        function()
            -- Line: 784
            -- upvalues: u44 (val), u45 (val), PermissionsProtocol (upval), u64 (val), u35 (val), u50 (val)
            if u44 then
                return
            end

            u45(true)

            ;(PermissionsProtocol.default:requestPermissions({PermissionsProtocol.Permissions.POST_NOTIFICATIONS})):andThen(
                function(a1)
                    -- Line: 794
                    -- upvalues: u64 (upval), u35 (upval), PermissionsProtocol (upval), u50 (upval), u45 (upval)
                    if not u64.current then
                        return
                    end

                    u35(a1.status)

                    if a1.status == PermissionsProtocol.Status.DENIED then
                        u50(true)
                    end

                    u45(false)
                end,
                function() -- Line: 803; upvalues: u64 (upval), u45 (upval)
                    if u64.current then
                        u45(false)
                    end
                end
            )
        end,
        v35
    )
    local v37 = React.useCallback(
        function() -- Line: 810; upvalues: default (upval)
            default:switchToSettingsApp():catch(function() -- Line: 811
            end)
        end,
        {}
    )
    v35 = React.useCallback(
        function() -- Line: 814; upvalues: EngineFeature (upval), BuildAppStorage (upval), u40 (val)
            if EngineFeature then
                BuildAppStorage.markPushNotificationsUpsellDismissedPermanently()
            end

            u40(true)
        end,
        {}
    )
    local u129 = React.useCallback(
        function() -- Line: 821; upvalues: u86 (val), UserInputService (upval), GuiService (upval)
            local v1

            if UserInputService.OnScreenKeyboardVisible then
                local GuiInset = GuiService:GetGuiInset()
                v1 = math.max(0, UserInputService.OnScreenKeyboardPosition.Y - GuiInset.Y)
            else
                v1 = 0
            end

            u86(v1)
        end,
        {}
    )
    local v38 = {u129}

    React.useEffect(
        function() -- Line: 825; upvalues: u129 (val), UserInputService (upval)
            u129()

            local u10 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):Connect(u129)
            local u19 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardSize")):Connect(u129)
            local u28 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardPosition")):Connect(u129)

            return function() -- Line: 833; upvalues: u10 (val), u19 (val), u28 (val)
                u10:Disconnect()
                u19:Disconnect()
                u28:Disconnect()
            end
        end,
        v38
    )

    local v39 = React.useCallback(
        function(a1) -- Line: 840; upvalues: u91 (val); types: a1: userdata
            u91(a1.AbsolutePosition.Y + a1.AbsoluteSize.Y)
        end,
        {}
    )
    local v40 = React.useCallback(
        function(a1)
            -- Line: 847
            -- upvalues: u20 (val), FFlagBuildExperienceCompactEmptyState (upval), u30 (ref)
            -- types: a1: userdata
            local Y = a1.AbsoluteWindowSize.Y
            local v1 = false

            if Y > 0 then
                v1 = Y < a1.AbsoluteCanvasSize.Y
            end

            u20(v1)

            if FFlagBuildExperienceCompactEmptyState then
                local v2 = u30
                v1 = false

                if Y > 0 then
                    v1 = Y < 126
                end

                v2(v1)
            end
        end,
        {}
    )
    v38 = if v33 <= 0 then 0 else if not (v34 <= 0) then math.max(0, v34 - v33) else 0
    local v41 = a1.target.isNewGameTarget == true
    local v42 = nil
    local v43 = false
    local v44 = false
    local v45 = false
    local v46 = false
    local v47 = false

    if FFlagBuildCheckGamePermissions then
        local v48, v49 = useGamePermissions({universeId = a1.target.universeId, isNewGame = v41})
        v42 = v48
        v43 = not v48.canEditOnBuild
        v44 = v49
        v45 = not v48.canEdit
        v46 = not v48.canEdit
        v47 = not v48.canAdvertise
    end

    local u195 = if not FFlagBuildExperienceChatOpenId then nil else useChatOpen(a1.target)
    local useMemo = React.useMemo
    local v50 = {
        a1.target.universeId,
        a1.target.placeId,
        a1.target.sessionId,
        a1.target.experienceName,
        a1.target.isNewGameTarget,
        a1.target.modelSelectionDraftId,
        a1.target.creatorName,
        a1.target.gameIcon,
        u6,
        if not FFlagBuildExperienceChatOpenId then nil else u195,
    }
    local u242 = useMemo(
        function()
            -- Line: 878
            -- upvalues: a1 (val), u6 (val), FFlagBuildExperienceModelPicker (upval)
            -- upvalues: FFlagBuildExperienceChatOpenId (upval), u195 (val)
            local v1 = {
                universeId = a1.target.universeId,
                placeId = a1.target.placeId,
                sessionId = a1.target.sessionId,
            }
            local experienceName = a1.target.experienceName
            local name = if u6 == nil then nil else u6.name
            v1.experienceName = if typeof(name) ~= "string" then
                experienceName
            else
                if name == "" then experienceName else name
            v1.isNewGameTarget = a1.target.isNewGameTarget
            v1.modelSelectionDraftId = if not FFlagBuildExperienceModelPicker then
                nil
            else
                a1.target.modelSelectionDraftId
            v1.creatorName = a1.target.creatorName
            v1.gameIcon = a1.target.gameIcon
            v1.chatOpenId = if not FFlagBuildExperienceChatOpenId then nil else u195

            return v1
        end,
        v50
    )
    local v51 = React.useCallback(
        function(a1_2)
            -- Line: 909
            -- upvalues: FFlagBuildExperienceModelPicker (upval), u242 (val), GetBuildModelSelectionStore (upval)
            -- upvalues: FFlagBuildExperienceChatOpenId (upval), CreatorAgentChat (upval), a1 (val)
            -- types: a1_2: table
            if FFlagBuildExperienceModelPicker and u242.modelSelectionDraftId ~= nil then
                GetBuildModelSelectionStore(false).promoteDraft(u242.modelSelectionDraftId, a1_2.universeId)
            end

            if FFlagBuildExperienceChatOpenId and u242.chatOpenId ~= nil then
                CreatorAgentChat.chatOpenTelemetry.setUniverseId(u242.chatOpenId, a1_2.universeId)
            end

            if a1.onNavigateToResolvedTarget ~= nil then
                a1.onNavigateToResolvedTarget({
                    universeId = a1_2.universeId,
                    placeId = a1_2.placeId,
                    sessionId = a1_2.sessionId,
                    experienceName = u242.experienceName,
                    isNewGameTarget = u242.isNewGameTarget,
                    modelSelectionDraftId = if not FFlagBuildExperienceModelPicker then nil else u242.modelSelectionDraftId,
                    creatorName = u242.creatorName,
                    gameIcon = u242.gameIcon,
                    chatOpenId = if not FFlagBuildExperienceChatOpenId then nil else u242.chatOpenId,
                })
            end
        end,
        if not FFlagBuildExperienceModelPicker then
            {
                a1.onNavigateToResolvedTarget,
                u242.experienceName,
                u242.isNewGameTarget,
                u242.creatorName,
                u242.gameIcon,
                if not FFlagBuildExperienceChatOpenId then nil else u242.chatOpenId,
            }
        else
            {a1.onNavigateToResolvedTarget, u242}
    )
    v50, u277 = React.useState({count = 0})
    local v52 = React.useCallback(
        function(a1, a2) -- Line: 953; upvalues: CreatorAgentChat (upval), u277 (val); types: a1: number?
            if a1 == CreatorAgentChat.ErrorCodes.OutOfCredits then
                u277(function(a1) -- Line: 955; upvalues: a2 (val)
                    return {count = a1.count + 1, reason = a2}
                end)
            end
        end,
        {}
    )
    local u287 = if not FFlagBuildAdUpsell then nil else GetAdUpsellEventStore(false)

    if not FFlagBuildAdUpsell then
        v3 = nil
    else
        local v53 = {u287}
        v3 = React.useCallback(
            function(a1) -- Line: 966; upvalues: u287 (val)
                if u287 ~= nil then
                    u287.reportAssistantTurnCompleted(a1)
                end
            end,
            v53
        )
    end

    local u318 = nil

    if FFlagSendTemplateContextWithPrompt then
        u318 = React.useMemo(
            ftuxChipSelection.create,
            {
                a1.target.universeId or 0,
                a1.target.placeId or 0,
                a1.target.sessionId or "new",
            }
        )
    end

    local u400 = useChatSessionCore({
        universeId = a1.target.universeId,
        placeId = a1.target.placeId,
        sessionId = a1.target.sessionId,
        autoFocusComposer = if not FFlagBuildDisableNewGameComposerAutoFocus then v41 else false,
        createUniverseOnFirstPrompt = v41,
        modelSelectionDraftId = if not FFlagBuildExperienceModelPicker then nil else u242.modelSelectionDraftId,
        onProjectResolved = v51,
        onPromptFailure = if not FFlagBuildExperienceModelPicker then v52 else nil,
        trackAdUpsellTurns = FFlagBuildAdUpsell,
        onAssistantTurnCompleted = v3,
        sendMessageWhen = not v43,
        enablesPromptQueue = if not FFlagBuildExperiencePromptQueue then nil else true,
        ftuxChipSelection = u318,
    })
    local u449 = nil

    if FFlagBuildExperiencePromptQueue then
        u449 = usePromptQueue(
            u400,
            {universeId = a1.target.universeId, isVisible = a1.isFocused ~= false}
        )
        local v54 = {isOpen = true, enabled = u449 ~= nil, textBoxRef = u400.textBoxRef}
        local onSend = if u449 == nil then u400.sendMessage else u449.onSend
        v54.onSend = onSend
        v54.onQueue = if u449 == nil then nil else u449.onQueue
        v4, v54 = useKeepComposerFocusOnSend(v54)

        if u449 ~= nil then
            local v55 = table.clone(u449)
            v55.onSend = v4
            v55.onQueue = v54
            u449 = v55
        end
    end

    if FFlagBuildExperienceChatOpenId then
        useChatOpenSessionLink(u195, a1.target, u400.currentSessionId)
    end

    v4 = #u400.messages == 0
    local universeId_2 = a1.target.universeId
    local placeId_2 = a1.target.placeId
    local sessionId_2 = a1.target.sessionId
    local currentSessionId = u400.currentSessionId
    local v56 = if FFlagBuildExperienceComposerDictation then
        useDictationTelemetryGranularity(universeId_2, placeId_2, currentSessionId or sessionId_2)
    else
        if not FFlagBuildChatAttachmentTelemetry then
            nil
        else
            useDictationTelemetryGranularity(universeId_2, placeId_2, currentSessionId or sessionId_2)
    local cards = nil
    local v57 = nil
    local onSelectedIndexChanged = nil

    if FFlagBuildChatCardCarousel then
        local v58
        local v59 = nil

        if FFlagSendTemplateContextWithPrompt then
            v58 = {u318}
            v59 = React.useCallback(
                function(a1) -- Line: 1050; upvalues: u318 (ref)
                    local v1 = u318

                    if a1 == nil then
                        v1.reset()
                        return
                    end

                    v1.restore({
                        typedText = false,
                        chips = a1.chipsUsedForGeneration,
                        resolvedPrompt = a1.prompt,
                    })
                end,
                v58
            )
        end

        local v60 = v4 and not u400.isHistoryLoading and not v44
        local v61 = nil

        if FFlagBuildChatCardCarouselTelemetry then
            local u566 = React.useRef({})
            u566.current = {
                universeId = universeId_2,
                placeId = placeId_2,
                conversationId = currentSessionId or sessionId_2,
                chatOpenId = u195,
            }
            v61 = React.useCallback(
                function() -- Line: 1080; upvalues: u566 (val)
                    return u566.current
                end,
                {}
            )
        end

        v58 = useBuildChatCarouselCards(nil, v59, a1.isFocusedForCarousel ~= false, v60, v61)
        cards = v58.cards
        onSelectedIndexChanged = v58.onSelectedIndexChanged
    end

    local u652 = usePromptChipViewModel(u400, a1.target, v43, u318)

    if FFlagBuildChatCardCarousel then
        local onPrefilledComposerText = u652.onPrefilledComposerText
        local useCallback_13 = React.useCallback
        local v62 = {u400.setComposerText, onPrefilledComposerText}
        v57 = useCallback_13(
            function(a1) -- Line: 1103; upvalues: u400 (val), onPrefilledComposerText (val); types: a1: string
                if a1 == "" then
                    u400.setComposerText(a1)
                    return
                end

                onPrefilledComposerText(a1)
            end,
            v62
        )
    end

    local promptChips = u652.promptChips
    local isPromptChipsLoading = u652.isPromptChipsLoading
    local onPromptChipActivated = u652.onPromptChipActivated
    local onPromptChipExhausted = u652.onPromptChipExhausted
    local onComposerChanged = u652.onComposerChanged
    local isSendGated = u652.isSendGated
    local sendMessage = u400.sendMessage

    if FFlagBuildExperienceFTUXChipSendGuidance then
        local useCallback_14 = React.useCallback
        local v63 = {u652.isSendGatedNow, u400.sendMessage}
        sendMessage = useCallback_14(
            function() -- Line: 1120; upvalues: u652 (val), u400 (val)
                if u652.isSendGatedNow() then
                    return false
                end

                return u400.sendMessage()
            end,
            v63
        )
    end

    local v64 = nil

    if FFlagBuildExperienceModelPicker then
        v64 = useBuildModelSelection(a1.target.universeId, a1.target.modelSelectionDraftId, a1.modelPicker, u400.modelSessionModels, u400.hasPreparedModelSession, u400.internalTesting)
    end

    if FFlagBuildExperienceAnalytics then
        local u701 = React.useRef(false)
        local useEffect_3 = React.useEffect
        local v65 = {a1.initialPrompt, u400.sendMessage, u400.setComposerText}

        useEffect_3(
            function() -- Line: 1148; upvalues: a1 (val), u701 (val), u400 (val)
                local initialPrompt = a1.initialPrompt

                if not u701.current and initialPrompt ~= nil and initialPrompt ~= "" then
                    u400.setComposerText(initialPrompt)

                    if u400.sendMessage() then
                        u701.current = true
                    end
                end
            end,
            v65
        )
    end

    useChatPromptDraft(a1, u400, u652)

    local v66 = useChatPlaytestFooter(u400, "BuildChatPlaytestCta")
    local subagentTaskState = u400.subagentTaskState
    local v67 = false

    if subagentTaskState ~= nil then
        v67 = #subagentTaskState.groups > 0
    end

    local v68 = nil

    for i, j in u400.messages, nil, v68 do
        if j.kind == "user_message" then
            u745 = true
            u902 = false

            if v1 == PermissionsProtocol.Status.DENIED then
                u902 = not v30

                if u902 then
                    u902 = not v32 or u59
                end
            end

            u906 = React.useRef(false)
            useEffect_4 = React.useEffect
            v5 = {u902, u745, u400.isAssistantResponding, v32, u59}

            useEffect_4(
                function()
                    -- Line: 1173
                    -- upvalues: EngineFeature (upval), u902 (val), u745 (val), u400 (val), u59 (val), u60 (val)
                    -- upvalues: u55 (val), BuildAppStorage (upval)
                    if not EngineFeature then
                        return function() -- Line: 1175
                        end
                    end

                    local isAssistantResponding = u902 and u745 and u400.isAssistantResponding

                    if not isAssistantResponding then
                        if not isAssistantResponding and u59 then
                            u60(false)
                        end
                    elseif not u59 then
                        u60(true)
                        u55(true)
                        BuildAppStorage.markPushNotificationsUpsellShown()
                    elseif not isAssistantResponding and u59 then
                        u60(false)
                    end

                    return function() -- Line: 1189
                    end
                end,
                v5
            )

            useEffect_5 = React.useEffect
            v5 = {a1.target.universeId, u400.isAssistantResponding}

            useEffect_5(
                function()
                    -- Line: 1200
                    -- upvalues: a1 (val), u906 (val), u400 (val), FFlagBuildAdUpsell (upval), u64 (val)
                    -- upvalues: UniverseConfiguration (upval)
                    local universeId = a1.target.universeId
                    local current = u906.current and not u400.isAssistantResponding
                    u906.current = u400.isAssistantResponding

                    if current and universeId ~= nil and universeId ~= 0 then
                        if not FFlagBuildAdUpsell then
                            local v1 = UniverseConfiguration.getUniverseConfigurationStore()

                            if v1.getSummary(universeId).data(false) ~= nil then
                                v1.fetchSummary(universeId)
                            end
                        else
                            task.defer(function()
                                -- Line: 1210
                                -- upvalues: u64 (upval), universeId (val), UniverseConfiguration (upval)
                                if u64.current then
                                    local v1 = UniverseConfiguration.getUniverseConfigurationStore()

                                    if v1.getSummary(universeId).data(false) ~= nil then
                                        v1.fetchSummary(universeId)
                                    end
                                end
                            end)
                        end

                        return function() -- Line: 1218
                        end
                    end

                    return function() -- Line: 1206
                    end
                end,
                v5
            )

            useEffect_6 = React.useEffect

            function v68()
                -- Line: 1222
                -- upvalues: FFlagBuildExperienceMonetizationNativeUI (upval), a1 (val), u10 (val)
                if FFlagBuildExperienceMonetizationNativeUI and a1.isFocused == false then
                    return
                end

                u10.setActiveTarget({
                    universeId = a1.target.universeId,
                    sessionId = a1.target.sessionId,
                })

                return function() -- Line: 1230; upvalues: u10 (upval)
                    u10.setActiveTarget(nil)
                end
            end

            if not FFlagBuildExperienceMonetizationNativeUI then
                v5 = {u10, a1.target.universeId, a1.target.sessionId}
            else
                v5 = {}
                v7 = a1.target.universeId or false
                v8 = a1.target.sessionId or false
                v9 = a1.isFocused ~= false
                v5[1] = u10
                v5[2] = v7
                v5[3] = v8
                v5[4] = v9
            end

            useEffect_6(v68, v5)

            useCallback_15 = React.useCallback
            v5 = {u400.textBoxRef}
            u1128 = useCallback_15(
                function() -- Line: 1246; upvalues: u400 (val)
                    if u400.textBoxRef.current then
                        u400.textBoxRef.current.releaseFocus()
                    end
                end,
                v5
            )
            useCallback_16 = React.useCallback
            v6 = {u1128, a1.onOpenCreatorCreditPage}
            v68 = useCallback_16(
                function(a1_2)
                    -- Line: 1252
                    -- upvalues: u1128 (val), a1 (val), FFlagBuildExperienceAdsAndRobuxTelemetry (upval)
                    u1128()

                    if a1.onOpenCreatorCreditPage ~= nil then
                        if FFlagBuildExperienceAdsAndRobuxTelemetry and a1_2 ~= nil then
                            a1.onOpenCreatorCreditPage(a1_2)
                            return
                        end

                        a1.onOpenCreatorCreditPage()
                    end
                end,
                v6
            )
            v5 = if a1.onOpenCreatorCreditPage == nil then nil else v68
            v6 = nil

            if FFlagEnableBuildAdPromotion then
                useCallback_17 = React.useCallback
                v9 = {u1128, a1.onOpenGetUsersPage}
                v6 = useCallback_17(
                    function() -- Line: 1267; upvalues: u1128 (val), a1 (val)
                        u1128()

                        if a1.onOpenGetUsersPage ~= nil then
                            a1.onOpenGetUsersPage()
                        end
                    end,
                    v9
                )
            end

            v7 = if a1.onOpenGetUsersPage == nil then nil else v6
            v8 = useCreatorCreditUpsell(a1, u400, v64, v50, v5, u195)
            v9 = if FFlagBuildAdUpsell then
                (GameConfigurationLabels.getAudience(u6))
                    == UniverseConfiguration.PrivacyType.Public
            else
                FFlagEnableBuildAdPromotion
                    and (GameConfigurationLabels.getAudience(u6))
                        == UniverseConfiguration.PrivacyType.Public
            u1285 = if FFlagBuildAdUpsell then
                getResolvedSessionId(u400.messages, a1.target.sessionId, a1.target.universeId)
            else
                if not FFlagBuildExperienceLibrary then
                    nil
                else
                    getResolvedSessionId(u400.messages, a1.target.sessionId, a1.target.universeId)
            v10 = if not FFlagBuildAdUpsell then
                u394
            else
                useAdUpsellChatViewModel({
                    messages = u400.messages,
                    isHistoryExhausted = u400.isHistoryExhausted,
                    sessionId = u1285,
                    isPublic = v9,
                    isPageVisible = a1.isFocused ~= false,
                    universeId = a1.target.universeId,
                })
            v11 = if not FFlagBuildExperienceAdsAndRobuxTelemetry then
                nil
            else
                useAdCampaignCreatedToastView(a1.target.universeId, u1285, v7)
            v12 = if not FFlagBuildAgentAdCampaignCard then
                u402
            else
                useAgentAdCampaignChatViewModel({
                    universeId = a1.target.universeId,
                    sessionId = u1285,
                    isPageVisible = a1.isFocused ~= false,
                })
            v13 = if not FFlagBuildExperienceSuggestedContentRating then
                nil
            else
                useSuggestedContentRatingAttention(a1.target.universeId, a1.isFocusedForRatingDots)

            if FFlagBuildExperienceUnreadService then
                u1367 = CreatorAgentChat.getUnreadStore(false)
                useEffect_7 = React.useEffect
                v17 = {}
                v19 = a1.isFocused ~= false
                v17[1] = u1367
                v17[2] = v19
                v17[3] = a1.target.universeId or false

                useEffect_7(
                    function() -- Line: 1321; upvalues: a1 (val), u1367 (val)
                        local universeId = a1.target.universeId

                        if a1.isFocused ~= false and universeId ~= nil and not (universeId <= 0) then
                            return function() -- Line: 1326; upvalues: u1367 (upval), universeId (val)
                                u1367.acknowledge({
                                    kind = "game",
                                    event = "leaveChat",
                                    universeId = tostring(universeId),
                                })
                            end
                        end

                        return nil
                    end,
                    v17
                )
            end

            v14 = React.useCallback
            v16 = {u1128, a1.onClose}
            v14 = v14(
                function() -- Line: 1332; upvalues: u1128 (val), a1 (val)
                    u1128()
                    a1.onClose()
                end,
                v16
            )
            v15 = React.useCallback
            v17 = {
                u1128,
                a1.onOpenConfigurationPage,
                a1.onOpenInvitePicker,
                a1.onOpenInviteManagement,
            }
            u1417 = v15(
                function(a1_2)
                    -- Line: 1338
                    -- upvalues: u1128 (val), a1 (val), FFlagBuildPublishSheetReturnOnBack (upval)
                    if a1_2.type == "openPage" then
                        u1128()

                        if not a1.onOpenConfigurationPage then
                            return
                        end

                        a1.onOpenConfigurationPage(a1_2.page, if not FFlagBuildPublishSheetReturnOnBack then nil else a1_2.onReturn)

                        return
                    end

                    if a1_2.type == "openInvitePicker" then
                        u1128()

                        if not a1.onOpenInvitePicker then
                            return
                        end

                        a1.onOpenInvitePicker()

                        return
                    end

                    if a1_2.type == "openInviteManagement" then
                        u1128()

                        if a1.onOpenInviteManagement then
                            a1.onOpenInviteManagement()
                        end
                    end
                end,
                v17
            )

            if not FFlagBuildExperiencePlaytestCardPublishCta then
                v16 = nil
            else
                v16 = React.useCallback
                v18 = {
                    u1417,
                    u400.playtestPlaceId,
                    u400.currentSessionId,
                    a1.target.universeId,
                    a1.target.sessionId,
                }
                v16 = v16(
                    function()
                        -- Line: 1370
                        -- upvalues: FFlagBuildExperienceClickEventIds (upval), sendBuildExperienceEvent (upval)
                        -- upvalues: a1 (val), u400 (val), u1417 (val)
                        if FFlagBuildExperienceClickEventIds then
                            local v1 = sendBuildExperienceEvent
                            local v2 = {
                                universeId = a1.target.universeId,
                                placeId = u400.playtestPlaceId,
                            }
                            local currentSessionId = u400.currentSessionId or a1.target.sessionId
                            v2.conversationId = currentSessionId

                            v1(
                                "PUBLISH_CLICK",
                                v2,
                                {context = "chat_widget"}
                            )
                        end

                        u1417({type = "openPage", page = "publish"})
                    end,
                    v18
                )
            end

            v17 = React.useCallback
            v19 = {u1128, a1.onOpenLibrary, u1285}
            v17 = v17(
                function() -- Line: 1390; upvalues: u1128 (val), a1 (val), u1285 (val)
                    u1128()

                    if a1.onOpenLibrary ~= nil then
                        a1.onOpenLibrary(u1285)
                    end
                end,
                v19
            )
            v18 = React.useCallback
            v20 = {
                u400.launchPlaytest,
                u400.playtestPlaceId,
                u400.currentSessionId,
                a1.target.universeId,
                a1.target.sessionId,
            }
            v18 = v18(
                function()
                    -- Line: 1398
                    -- upvalues: sendBuildExperienceEvent (upval), a1 (val), u400 (val)
                    -- upvalues: FFlagBuildExperienceClickEventIds (upval)
                    sendBuildExperienceEvent(
                        "PLAYTEST_CLICK",
                        {
                            universeId = a1.target.universeId,
                            placeId = u400.playtestPlaceId,
                            conversationId = if not FFlagBuildExperienceClickEventIds then
                                nil
                            else
                                u400.currentSessionId or a1.target.sessionId,
                        },
                        {context = "app_header"}
                    )

                    if u400.launchPlaytest then
                        u400.launchPlaytest("BuildChatPage")
                    end
                end,
                v20
            )
            v19 = React.useCallback
            v21 = {u1128, a1.onOpenAgentsPage, subagentTaskState}
            v19 = v19(
                function() -- Line: 1419; upvalues: u1128 (val), a1 (val), subagentTaskState (val), u385 (upval)
                    u1128()
                    a1.onOpenAgentsPage(subagentTaskState or u385)
                end,
                v21
            )
            v22 = {u1128}
            v20 = React.useCallback(
                function(a1) -- Line: 1424; upvalues: u1128 (val), u15 (val); types: a1: string
                    u1128()
                    u15(a1)
                end,
                v22
            )
            v21 = if not FFlagBuildExperienceFTUXLandingCard then nil else useIsNewBuildUser()
            v22 = {
                target = u242,
                agentSpecVersion = u400.agentSpecVersion,
                setAgentSpecVersion = u400.setAgentSpecVersion,
                keyboardOverlap = v38,
                onPageMetricsChanged = v39,
                selectedChipGroupName = v26,
                onChipActivated = v20,
                onChipBottomSheetClose = function() -- Line: 1439; upvalues: u15 (val)
                    u15(nil)
                end,
                onClose = v14,
                onOpenLibrary = v17,
            }
            v23 = FFlagBuildExperienceLibrary

            if v23 then
                v23 = true

                if a1.target.universeId ~= nil then
                    v23 = v45
                end
            end

            v22.isLibraryDisabled = v23
            v22.onOverflowMenuAction = u1417
            v22.onPlayActivated = v18
            v22.onOpenAgentsPage = v19
            v22.onOpenCreatorCreditPage = v5
            v22.onOpenGetUsersPage = v7
            v22.onAdCampaignCreatedToastView = v11
            v22.isUniversePublic = v9
            v22.buildOverflowMenuStore = v25
            v22.messages = u400.messages
            v22.localToolActions = u400.localToolActions
            v22.answerForm = u400.answerForm
            v22.onSubmitAnswerText = u400.submitAnswerText
            v22.clockBinding = u400.clockBinding
            v22.onPlaytest = v66.onPlaytest
            v22.onPublish = if a1.onOpenConfigurationPage == nil then nil else v16
            v22.isPlaytestLoading = v66.isPlaytestLoading
            v22.isPlaytestDisabled = v46
            v22.showPushNotificationsUpsell = if not EngineFeature then u902 else u59 and u902
            v22.isPushNotificationsRequestPending = u44
            v22.shouldOpenPushNotificationsSettings = v31
            v22.onNotifyMe = v36
            v22.onOpenPushNotificationsSettings = v37
            v22.onNotNow = v35
            v22.showBuyMoreRobuxCard = v8.showBuyMoreRobuxCard
            v22.buyMoreRobuxCardTitle = v8.buyMoreRobuxCardTitle
            v22.buyMoreRobuxCardDescription = v8.buyMoreRobuxCardDescription
            v22.buyMoreRobuxCardPrimaryActionText = v8.buyMoreRobuxCardPrimaryActionText
            v22.onBuyMoreRobuxCardPrimaryAction = v8.onBuyMoreRobuxCardPrimaryAction
            v22.buyMoreRobuxCardSecondaryActionText = v8.buyMoreRobuxCardSecondaryActionText
            v22.onBuyMoreRobuxCardSecondaryAction = v8.onBuyMoreRobuxCardSecondaryAction
            v22.adUpsellCards = v10.adUpsellCards
            v22.adUpsellCongratsAnchorIndex = v10.adUpsellCongratsAnchorIndex
            v22.adUpsellFreePromotionsRemaining = v10.adUpsellFreePromotionsRemaining
            v22.isAdUpsellCreatePending = v10.isAdUpsellCreatePending
            v22.isAdUpsellCreateDisabled = v47
            v22.isAdCampaignSheetOpen = v10.isAdCampaignSheetOpen
            v22.hasAdCampaignCreateError = v10.hasAdCampaignCreateError
            v22.adCampaignCreateErrorKind = v10.adCampaignCreateErrorKind
            v22.adCampaignAttemptedOption = if not FFlagBuildAdsFundedNotCreatedError then
                nil
            else
                v10.adCampaignAttemptedOption
            v22.adCampaignDurationDays = v10.adCampaignDurationDays
            v22.adCampaignEstimatedPriceRobux = v10.adCampaignEstimatedPriceRobux
            v22.adCampaignOffers = v10.adCampaignOffers
            v22.adCampaignRunStartTimeMs = v10.adCampaignRunStartTimeMs
            v22.adCampaignRunEndTimeMs = v10.adCampaignRunEndTimeMs
            v22.isAdCampaignCreatedToastVisible = v10.isAdCampaignCreatedToastVisible
            v22.onAdCampaignCreatedToastDismiss = v10.onAdCampaignCreatedToastDismiss
            v22.onAdUpsellCreate = v10.onAdUpsellCreate
            v22.onAdUpsellDismiss = v10.onAdUpsellDismiss
            v22.onAdUpsellImpression = v10.onAdUpsellImpression
            v22.onAdCampaignSheetClose = v10.onAdCampaignSheetClose
            v22.onAdCampaignSheetCreate = v10.onAdCampaignSheetCreate
            v22.isAgentAdCampaignSheetOpen = v12.isSheetOpen
            v22.isAgentAdCampaignCreatePending = v12.isCreatePending
            v22.hasAgentAdCampaignCreateError = v12.hasCreateError
            v22.agentAdCampaignCreateErrorKind = v12.createErrorKind
            v22.agentAdCampaignOffers = v12.campaignOffers
            v22.agentAdCampaignRunStartTimeMs = v12.runStartTimeMs
            v22.onAgentAdCampaignOfferSelected = v12.onOfferSelected
            v22.getAgentAdCampaignCardState = v12.getCardState
            v23 = if not v47 then v12.isCreateDisabled else u402.isCreateDisabled
            v22.isAgentAdCampaignCreateDisabled = v23
            v22.agentAdCampaignAttemptedOption = v12.attemptedOption
            v22.onAgentAdCampaignActive = if not v47 then v7 else nil
            v22.onAgentAdCampaignSheetClose = v12.onSheetClose
            v22.onAgentAdCampaignSheetCreate = v12.onSheetCreate
            v22.isAdUpsellVisible = a1.isFocused ~= false
            v22.isChatEmpty = v4
            v22.isEmptyStateBottomAligned = if not FFlagBuildExperienceCompactEmptyState then nil else v28
            v22.chatCarouselCards = cards
            v22.onChatCarouselSetComposerText = v57
            v22.onChatCarouselSelectedIndexChanged = onSelectedIndexChanged
            v22.isHistoryLoading = u400.isHistoryLoading or v44
            v22.isNewBuildUser = v21
            v22.isNewGameTarget = v41
            v22.hasPublishedTurn = u400.hasPublishedTurn
            v23 = false

            if u6 ~= nil then
                v23 = u6.isActive
            end

            v22.hasPublishedVersion = v23
            v22.hasPublishAttention = v13
            v22.hasTaskGroups = v67
            v22.taskState = subagentTaskState
            v22.scrollingFrameRef = u400.setScrollingFrame
            v22.anchorScrollToInstance = u400.anchorScrollToInstance
            v22.onChatViewportChanged = v40
            v22.isChatScrollable = v27
            v22.modelPicker = v64
            v22.composerText = u400.composerText
            v22.composerErrorText = u400.composerErrorText
            v22.onComposerChanged = onComposerChanged
            v22.ftuxGuidanceText = u652.guidanceText
            v22.isFtuxSendGated = if not FFlagBuildExperienceFTUXChipSendGuidance then nil else isSendGated
            v22.promptChips = promptChips
            v22.isPromptChipsLoading = isPromptChipsLoading
            v22.onPromptChipActivated = onPromptChipActivated
            v22.onPromptChipExhausted = onPromptChipExhausted
            v22.getDictationTelemetryGranularity = v56
            v22.isDictationSurfaceVisible = if not FFlagBuildExperienceComposerDictation then
                nil
            else
                a1.isDictationSurfaceVisible ~= false
            v22.composerImages = u400.composerImages
            v22.onComposerImagesChanged = u400.setComposerImages
            v22.onRetryComposerImage = u400.retryComposerImage
            v22.composerResourceAttachments = u400.composerResourceAttachments
            v22.onAddComposerPastedText = if not FFlagBuildChatPasteAsAttachment then
                nil
            else
                u400.addComposerPastedText
            v22.onAddComposerPickedTextFiles = if not FFlagBuildChatAttachTextFiles then
                nil
            else
                u400.addComposerPickedTextFiles
            v22.onAddComposerPickedImages = if not FFlagBuildChatAttachPhotos then
                nil
            else
                u400.addComposerPickedImages
            v22.onRemoveComposerResourceAttachment = u400.removeComposerResourceAttachmentAtIndex
            v22.isComposerSendBlocked = u400.isComposerSendBlocked
            v22.textBoxRef = u400.textBoxRef
            v22.isAssistantResponding = u400.isAssistantResponding
            v22.canStopAssistantResponse = u400.canStopAssistantResponse
            v22.canSendWhileResponding = u400.canSendWhileResponding
            v22.isChatReadOnly = v43
            v22.chatPermissions = v42
            v22.onSend = if u449 == nil then
                sendMessage
            else
                function()
                    -- Line: 1569
                    -- upvalues: FFlagBuildExperienceFTUXChipSendGuidance (upval), u652 (val), u449 (ref)
                    if FFlagBuildExperienceFTUXChipSendGuidance and u652.isSendGatedNow() then
                        return false
                    end

                    return u449.onSend()
                end
            v22.onStop = u400.stopAssistantResponse
            v22.promptQueue = u449
            v22.statusChipGap = v24.Gap.Small
            v22.paddingBottom = v24.Padding.Small + v38

            return v22
        end
    end

    u745 = false
    u902 = false

    if v1 == PermissionsProtocol.Status.DENIED then
        u902 = not v30

        if u902 then
            u902 = not v32 or u59
        end
    end

    u906 = React.useRef(false)
    useEffect_4 = React.useEffect
    v5 = {u902, u745, u400.isAssistantResponding, v32, u59}

    useEffect_4(
        function()
            -- Line: 1173
            -- upvalues: EngineFeature (upval), u902 (val), u745 (val), u400 (val), u59 (val), u60 (val), u55 (val)
            -- upvalues: BuildAppStorage (upval)
            if not EngineFeature then
                return function() -- Line: 1175
                end
            end

            local isAssistantResponding = u902 and u745 and u400.isAssistantResponding

            if not isAssistantResponding then
                if not isAssistantResponding and u59 then
                    u60(false)
                end
            elseif not u59 then
                u60(true)
                u55(true)
                BuildAppStorage.markPushNotificationsUpsellShown()
            elseif not isAssistantResponding and u59 then
                u60(false)
            end

            return function() -- Line: 1189
            end
        end,
        v5
    )

    useEffect_5 = React.useEffect
    v5 = {a1.target.universeId, u400.isAssistantResponding}

    useEffect_5(
        function()
            -- Line: 1200
            -- upvalues: a1 (val), u906 (val), u400 (val), FFlagBuildAdUpsell (upval), u64 (val)
            -- upvalues: UniverseConfiguration (upval)
            local universeId = a1.target.universeId
            local current = u906.current and not u400.isAssistantResponding
            u906.current = u400.isAssistantResponding

            if current and universeId ~= nil and universeId ~= 0 then
                if not FFlagBuildAdUpsell then
                    local v1 = UniverseConfiguration.getUniverseConfigurationStore()

                    if v1.getSummary(universeId).data(false) ~= nil then
                        v1.fetchSummary(universeId)
                    end
                else
                    task.defer(function()
                        -- Line: 1210
                        -- upvalues: u64 (upval), universeId (val), UniverseConfiguration (upval)
                        if u64.current then
                            local v1 = UniverseConfiguration.getUniverseConfigurationStore()

                            if v1.getSummary(universeId).data(false) ~= nil then
                                v1.fetchSummary(universeId)
                            end
                        end
                    end)
                end

                return function() -- Line: 1218
                end
            end

            return function() -- Line: 1206
            end
        end,
        v5
    )

    useEffect_6 = React.useEffect

    function v68() -- Line: 1222; upvalues: FFlagBuildExperienceMonetizationNativeUI (upval), a1 (val), u10 (val)
        if FFlagBuildExperienceMonetizationNativeUI and a1.isFocused == false then
            return
        end

        u10.setActiveTarget({universeId = a1.target.universeId, sessionId = a1.target.sessionId})

        return function() -- Line: 1230; upvalues: u10 (upval)
            u10.setActiveTarget(nil)
        end
    end

    if not FFlagBuildExperienceMonetizationNativeUI then
        v5 = {u10, a1.target.universeId, a1.target.sessionId}
    else
        v5 = {}
        v7 = a1.target.universeId or false
        v8 = a1.target.sessionId or false
        v9 = a1.isFocused ~= false
        v5[1] = u10
        v5[2] = v7
        v5[3] = v8
        v5[4] = v9
    end

    useEffect_6(v68, v5)

    useCallback_15 = React.useCallback
    v5 = {u400.textBoxRef}
    u1128 = useCallback_15(
        function() -- Line: 1246; upvalues: u400 (val)
            if u400.textBoxRef.current then
                u400.textBoxRef.current.releaseFocus()
            end
        end,
        v5
    )
    useCallback_16 = React.useCallback
    v6 = {u1128, a1.onOpenCreatorCreditPage}
    v68 = useCallback_16(
        function(a1_2)
            -- Line: 1252
            -- upvalues: u1128 (val), a1 (val), FFlagBuildExperienceAdsAndRobuxTelemetry (upval)
            u1128()

            if a1.onOpenCreatorCreditPage ~= nil then
                if FFlagBuildExperienceAdsAndRobuxTelemetry and a1_2 ~= nil then
                    a1.onOpenCreatorCreditPage(a1_2)
                    return
                end

                a1.onOpenCreatorCreditPage()
            end
        end,
        v6
    )
    v5 = if a1.onOpenCreatorCreditPage == nil then nil else v68
    v6 = nil

    if FFlagEnableBuildAdPromotion then
        useCallback_17 = React.useCallback
        v9 = {u1128, a1.onOpenGetUsersPage}
        v6 = useCallback_17(
            function() -- Line: 1267; upvalues: u1128 (val), a1 (val)
                u1128()

                if a1.onOpenGetUsersPage ~= nil then
                    a1.onOpenGetUsersPage()
                end
            end,
            v9
        )
    end

    v7 = if a1.onOpenGetUsersPage == nil then nil else v6
    v8 = useCreatorCreditUpsell(a1, u400, v64, v50, v5, u195)
    v9 = if FFlagBuildAdUpsell then
        (GameConfigurationLabels.getAudience(u6)) == UniverseConfiguration.PrivacyType.Public
    else
        FFlagEnableBuildAdPromotion
            and (GameConfigurationLabels.getAudience(u6))
                == UniverseConfiguration.PrivacyType.Public
    u1285 = if FFlagBuildAdUpsell then
        getResolvedSessionId(u400.messages, a1.target.sessionId, a1.target.universeId)
    else
        if not FFlagBuildExperienceLibrary then
            nil
        else
            getResolvedSessionId(u400.messages, a1.target.sessionId, a1.target.universeId)
    v10 = if not FFlagBuildAdUpsell then
        u394
    else
        useAdUpsellChatViewModel({
            messages = u400.messages,
            isHistoryExhausted = u400.isHistoryExhausted,
            sessionId = u1285,
            isPublic = v9,
            isPageVisible = a1.isFocused ~= false,
            universeId = a1.target.universeId,
        })
    v11 = if not FFlagBuildExperienceAdsAndRobuxTelemetry then
        nil
    else
        useAdCampaignCreatedToastView(a1.target.universeId, u1285, v7)
    v12 = if not FFlagBuildAgentAdCampaignCard then
        u402
    else
        useAgentAdCampaignChatViewModel({
            universeId = a1.target.universeId,
            sessionId = u1285,
            isPageVisible = a1.isFocused ~= false,
        })
    v13 = if not FFlagBuildExperienceSuggestedContentRating then
        nil
    else
        useSuggestedContentRatingAttention(a1.target.universeId, a1.isFocusedForRatingDots)

    if FFlagBuildExperienceUnreadService then
        u1367 = CreatorAgentChat.getUnreadStore(false)
        useEffect_7 = React.useEffect
        v17 = {}
        v19 = a1.isFocused ~= false
        v17[1] = u1367
        v17[2] = v19
        v17[3] = a1.target.universeId or false

        useEffect_7(
            function() -- Line: 1321; upvalues: a1 (val), u1367 (val)
                local universeId = a1.target.universeId

                if a1.isFocused ~= false and universeId ~= nil and not (universeId <= 0) then
                    return function() -- Line: 1326; upvalues: u1367 (upval), universeId (val)
                        u1367.acknowledge({kind = "game", event = "leaveChat", universeId = tostring(universeId)})
                    end
                end

                return nil
            end,
            v17
        )
    end

    v14 = React.useCallback
    v16 = {u1128, a1.onClose}
    v14 = v14(
        function() -- Line: 1332; upvalues: u1128 (val), a1 (val)
            u1128()
            a1.onClose()
        end,
        v16
    )
    v15 = React.useCallback
    v17 = {
        u1128,
        a1.onOpenConfigurationPage,
        a1.onOpenInvitePicker,
        a1.onOpenInviteManagement,
    }
    u1417 = v15(
        function(a1_2) -- Line: 1338; upvalues: u1128 (val), a1 (val), FFlagBuildPublishSheetReturnOnBack (upval)
            if a1_2.type == "openPage" then
                u1128()

                if not a1.onOpenConfigurationPage then
                    return
                end

                a1.onOpenConfigurationPage(a1_2.page, if not FFlagBuildPublishSheetReturnOnBack then nil else a1_2.onReturn)

                return
            end

            if a1_2.type == "openInvitePicker" then
                u1128()

                if not a1.onOpenInvitePicker then
                    return
                end

                a1.onOpenInvitePicker()

                return
            end

            if a1_2.type == "openInviteManagement" then
                u1128()

                if a1.onOpenInviteManagement then
                    a1.onOpenInviteManagement()
                end
            end
        end,
        v17
    )

    if not FFlagBuildExperiencePlaytestCardPublishCta then
        v16 = nil
    else
        v16 = React.useCallback
        v18 = {
            u1417,
            u400.playtestPlaceId,
            u400.currentSessionId,
            a1.target.universeId,
            a1.target.sessionId,
        }
        v16 = v16(
            function()
                -- Line: 1370
                -- upvalues: FFlagBuildExperienceClickEventIds (upval), sendBuildExperienceEvent (upval), a1 (val)
                -- upvalues: u400 (val), u1417 (val)
                if FFlagBuildExperienceClickEventIds then
                    local v1 = sendBuildExperienceEvent
                    local v2 = {
                        universeId = a1.target.universeId,
                        placeId = u400.playtestPlaceId,
                    }
                    local currentSessionId = u400.currentSessionId or a1.target.sessionId
                    v2.conversationId = currentSessionId

                    v1(
                        "PUBLISH_CLICK",
                        v2,
                        {context = "chat_widget"}
                    )
                end

                u1417({type = "openPage", page = "publish"})
            end,
            v18
        )
    end

    v17 = React.useCallback
    v19 = {u1128, a1.onOpenLibrary, u1285}
    v17 = v17(
        function() -- Line: 1390; upvalues: u1128 (val), a1 (val), u1285 (val)
            u1128()

            if a1.onOpenLibrary ~= nil then
                a1.onOpenLibrary(u1285)
            end
        end,
        v19
    )
    v18 = React.useCallback
    v20 = {
        u400.launchPlaytest,
        u400.playtestPlaceId,
        u400.currentSessionId,
        a1.target.universeId,
        a1.target.sessionId,
    }
    v18 = v18(
        function()
            -- Line: 1398
            -- upvalues: sendBuildExperienceEvent (upval), a1 (val), u400 (val)
            -- upvalues: FFlagBuildExperienceClickEventIds (upval)
            sendBuildExperienceEvent(
                "PLAYTEST_CLICK",
                {
                    universeId = a1.target.universeId,
                    placeId = u400.playtestPlaceId,
                    conversationId = if not FFlagBuildExperienceClickEventIds then
                        nil
                    else
                        u400.currentSessionId or a1.target.sessionId,
                },
                {context = "app_header"}
            )

            if u400.launchPlaytest then
                u400.launchPlaytest("BuildChatPage")
            end
        end,
        v20
    )
    v19 = React.useCallback
    v21 = {u1128, a1.onOpenAgentsPage, subagentTaskState}
    v19 = v19(
        function() -- Line: 1419; upvalues: u1128 (val), a1 (val), subagentTaskState (val), u385 (upval)
            u1128()
            a1.onOpenAgentsPage(subagentTaskState or u385)
        end,
        v21
    )
    v22 = {u1128}
    v20 = React.useCallback(
        function(a1) -- Line: 1424; upvalues: u1128 (val), u15 (val); types: a1: string
            u1128()
            u15(a1)
        end,
        v22
    )
    v21 = if not FFlagBuildExperienceFTUXLandingCard then nil else useIsNewBuildUser()
    v22 = {
        target = u242,
        agentSpecVersion = u400.agentSpecVersion,
        setAgentSpecVersion = u400.setAgentSpecVersion,
        keyboardOverlap = v38,
        onPageMetricsChanged = v39,
        selectedChipGroupName = v26,
        onChipActivated = v20,
        onChipBottomSheetClose = function() -- Line: 1439; upvalues: u15 (val)
            u15(nil)
        end,
        onClose = v14,
        onOpenLibrary = v17,
    }
    v23 = FFlagBuildExperienceLibrary

    if v23 then
        v23 = true

        if a1.target.universeId ~= nil then
            v23 = v45
        end
    end

    v22.isLibraryDisabled = v23
    v22.onOverflowMenuAction = u1417
    v22.onPlayActivated = v18
    v22.onOpenAgentsPage = v19
    v22.onOpenCreatorCreditPage = v5
    v22.onOpenGetUsersPage = v7
    v22.onAdCampaignCreatedToastView = v11
    v22.isUniversePublic = v9
    v22.buildOverflowMenuStore = v25
    v22.messages = u400.messages
    v22.localToolActions = u400.localToolActions
    v22.answerForm = u400.answerForm
    v22.onSubmitAnswerText = u400.submitAnswerText
    v22.clockBinding = u400.clockBinding
    v22.onPlaytest = v66.onPlaytest
    v22.onPublish = if a1.onOpenConfigurationPage == nil then nil else v16
    v22.isPlaytestLoading = v66.isPlaytestLoading
    v22.isPlaytestDisabled = v46
    v22.showPushNotificationsUpsell = if not EngineFeature then u902 else u59 and u902
    v22.isPushNotificationsRequestPending = u44
    v22.shouldOpenPushNotificationsSettings = v31
    v22.onNotifyMe = v36
    v22.onOpenPushNotificationsSettings = v37
    v22.onNotNow = v35
    v22.showBuyMoreRobuxCard = v8.showBuyMoreRobuxCard
    v22.buyMoreRobuxCardTitle = v8.buyMoreRobuxCardTitle
    v22.buyMoreRobuxCardDescription = v8.buyMoreRobuxCardDescription
    v22.buyMoreRobuxCardPrimaryActionText = v8.buyMoreRobuxCardPrimaryActionText
    v22.onBuyMoreRobuxCardPrimaryAction = v8.onBuyMoreRobuxCardPrimaryAction
    v22.buyMoreRobuxCardSecondaryActionText = v8.buyMoreRobuxCardSecondaryActionText
    v22.onBuyMoreRobuxCardSecondaryAction = v8.onBuyMoreRobuxCardSecondaryAction
    v22.adUpsellCards = v10.adUpsellCards
    v22.adUpsellCongratsAnchorIndex = v10.adUpsellCongratsAnchorIndex
    v22.adUpsellFreePromotionsRemaining = v10.adUpsellFreePromotionsRemaining
    v22.isAdUpsellCreatePending = v10.isAdUpsellCreatePending
    v22.isAdUpsellCreateDisabled = v47
    v22.isAdCampaignSheetOpen = v10.isAdCampaignSheetOpen
    v22.hasAdCampaignCreateError = v10.hasAdCampaignCreateError
    v22.adCampaignCreateErrorKind = v10.adCampaignCreateErrorKind
    v22.adCampaignAttemptedOption = if not FFlagBuildAdsFundedNotCreatedError then
        nil
    else
        v10.adCampaignAttemptedOption
    v22.adCampaignDurationDays = v10.adCampaignDurationDays
    v22.adCampaignEstimatedPriceRobux = v10.adCampaignEstimatedPriceRobux
    v22.adCampaignOffers = v10.adCampaignOffers
    v22.adCampaignRunStartTimeMs = v10.adCampaignRunStartTimeMs
    v22.adCampaignRunEndTimeMs = v10.adCampaignRunEndTimeMs
    v22.isAdCampaignCreatedToastVisible = v10.isAdCampaignCreatedToastVisible
    v22.onAdCampaignCreatedToastDismiss = v10.onAdCampaignCreatedToastDismiss
    v22.onAdUpsellCreate = v10.onAdUpsellCreate
    v22.onAdUpsellDismiss = v10.onAdUpsellDismiss
    v22.onAdUpsellImpression = v10.onAdUpsellImpression
    v22.onAdCampaignSheetClose = v10.onAdCampaignSheetClose
    v22.onAdCampaignSheetCreate = v10.onAdCampaignSheetCreate
    v22.isAgentAdCampaignSheetOpen = v12.isSheetOpen
    v22.isAgentAdCampaignCreatePending = v12.isCreatePending
    v22.hasAgentAdCampaignCreateError = v12.hasCreateError
    v22.agentAdCampaignCreateErrorKind = v12.createErrorKind
    v22.agentAdCampaignOffers = v12.campaignOffers
    v22.agentAdCampaignRunStartTimeMs = v12.runStartTimeMs
    v22.onAgentAdCampaignOfferSelected = v12.onOfferSelected
    v22.getAgentAdCampaignCardState = v12.getCardState
    v23 = if not v47 then v12.isCreateDisabled else u402.isCreateDisabled
    v22.isAgentAdCampaignCreateDisabled = v23
    v22.agentAdCampaignAttemptedOption = v12.attemptedOption
    v22.onAgentAdCampaignActive = if not v47 then v7 else nil
    v22.onAgentAdCampaignSheetClose = v12.onSheetClose
    v22.onAgentAdCampaignSheetCreate = v12.onSheetCreate
    v22.isAdUpsellVisible = a1.isFocused ~= false
    v22.isChatEmpty = v4
    v22.isEmptyStateBottomAligned = if not FFlagBuildExperienceCompactEmptyState then nil else v28
    v22.chatCarouselCards = cards
    v22.onChatCarouselSetComposerText = v57
    v22.onChatCarouselSelectedIndexChanged = onSelectedIndexChanged
    v22.isHistoryLoading = u400.isHistoryLoading or v44
    v22.isNewBuildUser = v21
    v22.isNewGameTarget = v41
    v22.hasPublishedTurn = u400.hasPublishedTurn
    v23 = false

    if u6 ~= nil then
        v23 = u6.isActive
    end

    v22.hasPublishedVersion = v23
    v22.hasPublishAttention = v13
    v22.hasTaskGroups = v67
    v22.taskState = subagentTaskState
    v22.scrollingFrameRef = u400.setScrollingFrame
    v22.anchorScrollToInstance = u400.anchorScrollToInstance
    v22.onChatViewportChanged = v40
    v22.isChatScrollable = v27
    v22.modelPicker = v64
    v22.composerText = u400.composerText
    v22.composerErrorText = u400.composerErrorText
    v22.onComposerChanged = onComposerChanged
    v22.ftuxGuidanceText = u652.guidanceText
    v22.isFtuxSendGated = if not FFlagBuildExperienceFTUXChipSendGuidance then nil else isSendGated
    v22.promptChips = promptChips
    v22.isPromptChipsLoading = isPromptChipsLoading
    v22.onPromptChipActivated = onPromptChipActivated
    v22.onPromptChipExhausted = onPromptChipExhausted
    v22.getDictationTelemetryGranularity = v56
    v22.isDictationSurfaceVisible = if not FFlagBuildExperienceComposerDictation then
        nil
    else
        a1.isDictationSurfaceVisible ~= false
    v22.composerImages = u400.composerImages
    v22.onComposerImagesChanged = u400.setComposerImages
    v22.onRetryComposerImage = u400.retryComposerImage
    v22.composerResourceAttachments = u400.composerResourceAttachments
    v22.onAddComposerPastedText = if not FFlagBuildChatPasteAsAttachment then
        nil
    else
        u400.addComposerPastedText
    v22.onAddComposerPickedTextFiles = if not FFlagBuildChatAttachTextFiles then
        nil
    else
        u400.addComposerPickedTextFiles
    v22.onAddComposerPickedImages = if not FFlagBuildChatAttachPhotos then
        nil
    else
        u400.addComposerPickedImages
    v22.onRemoveComposerResourceAttachment = u400.removeComposerResourceAttachmentAtIndex
    v22.isComposerSendBlocked = u400.isComposerSendBlocked
    v22.textBoxRef = u400.textBoxRef
    v22.isAssistantResponding = u400.isAssistantResponding
    v22.canStopAssistantResponse = u400.canStopAssistantResponse
    v22.canSendWhileResponding = u400.canSendWhileResponding
    v22.isChatReadOnly = v43
    v22.chatPermissions = v42
    v22.onSend = if u449 == nil then
        sendMessage
    else
        function() -- Line: 1569; upvalues: FFlagBuildExperienceFTUXChipSendGuidance (upval), u652 (val), u449 (ref)
            if FFlagBuildExperienceFTUXChipSendGuidance and u652.isSendGatedNow() then
                return false
            end

            return u449.onSend()
        end
    v22.onStop = u400.stopAssistantResponse
    v22.promptQueue = u449
    v22.statusChipGap = v24.Gap.Small
    v22.paddingBottom = v24.Padding.Small + v38

    return v22
end