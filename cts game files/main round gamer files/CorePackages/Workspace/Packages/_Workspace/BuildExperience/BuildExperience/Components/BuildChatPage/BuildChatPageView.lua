-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildChatPage.BuildChatPageView
-- Decompile time: 52.67 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(BuildExperience.Components.ModelPicker.ModelPickerTypes)

local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperienceCompactEmptyState = require(BuildExperience.Flags.FFlagBuildExperienceCompactEmptyState)
local FFlagBuildExperienceComposerDictation = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local FFlagBuildExperienceFTUXChipSendGuidance = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipSendGuidance)
local FFlagBuildExperienceFTUXChipComposerPlaceholder = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipComposerPlaceholder)
local FFlagBuildEnableFTUXChips = require(BuildExperience.Flags.FFlagBuildEnableFTUXChips)
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildAdUpsell = require(BuildExperience.Flags.FFlagBuildAdUpsell)
local FFlagBuildAdUpsellPinned = require(BuildExperience.Flags.FFlagBuildAdUpsellPinned)
local FFlagBuildExperienceFTUXLandingCard = require(BuildExperience.Flags.FFlagBuildExperienceFTUXLandingCard)
local FFlagBuildChatPasteAsAttachment = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachPhotos = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FFlagBuildChatAttachTextFiles = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildAdsManagerUniverseUrl = require(BuildExperience.Flags.FFlagBuildAdsManagerUniverseUrl)
local FFlagBuildAgentAdCampaignCard = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local FFlagBuildChatHideNewGameHeader = require(BuildExperience.Flags.FFlagBuildChatHideNewGameHeader)
local chatConstants = require(BuildExperience.Chat.chatConstants)
local ChatPermissionsContext = require(BuildExperience.Chat.ChatPermissionsContext)
local ChatScrollAnchorContext = require(BuildExperience.Chat.ChatScrollAnchorContext)

require(BuildExperience.Chat.chatTypes)
require(BuildExperience.PromptQueue.PromptQueueUiTypes)

local ChatCardEmphasisPositionProvider = require(BuildExperience.Components.Chat.ChatCardEmphasis.ChatCardEmphasisPositionProvider)
local BuildEmptyState = require(BuildExperience.Components.BuildEmptyState.BuildEmptyState)
local BuildChatCarousel = require(BuildExperience.Components.BuildChatCarousel.BuildChatCarousel)

require(BuildExperience.Components.BuildChatCarousel.BuildChatCarouselTypes)

local FFlagBuildChatCardCarousel = require(BuildExperience.Flags.FFlagBuildChatCardCarousel)
local u140 = CreatorAgentChat.experimentOverride.isEnabled()
local AgentSpecDebugSheet = if not u140 then
    nil
else
    require(BuildExperience.Components.AgentSpecDebug.AgentSpecDebugSheet)
local BuildOverflowMenuButton = require(BuildExperience.Components.BuildPillMenu.BuildOverflowMenuButton)
local PlayButton = require(BuildExperience.Components.PlayButton.PlayButton)
local BuyMoreRobuxCard = require(BuildExperience.Components.Chat.BuyMoreRobuxCard)
local ChatActions = require(BuildExperience.Components.Chat.ChatActions)
local ChatMessageList = require(BuildExperience.Components.Chat.ChatMessageList)
local AnswerFormContainer = require(BuildExperience.Components.AnswerForm.AnswerFormContainer)
local PushNotificationsUpsellCard = require(BuildExperience.Components.Chat.PushNotificationsUpsellCard)
local AdUpsellMilestoneContainer = if not FFlagBuildAdUpsell then
    nil
else
    require(BuildExperience.Components.Ads.AdUpsellMilestone.AdUpsellMilestoneContainer)
local CreateAdCampaignSheetContainer = if not FFlagBuildAdUpsell then
    nil
else
    require(BuildExperience.Components.Ads.CreateAdCampaignSheet.CreateAdCampaignSheetContainer)
local AdCampaignCreatedToast = if not FFlagBuildAdUpsell then
    nil
else
    require(BuildExperience.Components.Ads.AdCampaignCreatedToast)
local ChatSessionTelemetryGranularityContext = if not FFlagBuildChatAttachmentTelemetry then
    nil
else
    require(BuildExperience.Chat.ChatSessionTelemetryGranularityContext)

require(BuildExperience.Stores.GetBuildOverflowMenuStore)
require(BuildExperience.Stores.GetBuildOverflowMenuStore.createBuildOverflowMenuStore)

local FFlagBuildExperienceLibrary = require(Parent.SharedFlags).FFlagBuildExperienceLibrary
local FFlagBuildAdsFundedNotCreatedError = require(Parent.SharedFlags).FFlagBuildAdsFundedNotCreatedError

require(BuildExperience.Chat.useChatSessionCore)

local FFlagEnableBuildAdPromotion = require(BuildExperience.Flags.FFlagEnableBuildAdPromotion)
local FFlagBuildExperienceSuggestedContentRating = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local FFlagBuildExperienceChatAccordionScrollAnchor = require(BuildExperience.Flags.FFlagBuildExperienceChatAccordionScrollAnchor)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)

require(BuildExperience.useGamePermissions)
require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local useScrollPerformanceTracker = require(BuildExperience.Telemetry.useScrollPerformanceTracker)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local Divider = Foundation.Divider
local IconButton = Foundation.IconButton
local ScrollView = Foundation.ScrollView
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local InputSize = Foundation.Enums.InputSize
local useTokens = Foundation.Hooks.useTokens

local function groupAdUpsellCardsByAnchorIndex(a1) -- Line: 241; types: a1: table
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        if j.anchorIndex ~= nil then
            v1 = v2[j.anchorIndex] or {}
            table.insert(v1, j)

            v2[j.anchorIndex] = v1
        end
    end

    return v2
end

local function renderAdUpsells(a1, a2, a3, a4)
    -- Line: 253
    -- upvalues: FFlagBuildAdUpsell (val), FFlagBuildAdUpsellPinned (val), React (val), Text (val), chatConstants (val)
    -- upvalues: groupAdUpsellCardsByAnchorIndex (val), AdUpsellMilestoneContainer (val)
    -- upvalues: FFlagBuildAgentAdCampaignCard (val), ChatCardEmphasisPositionProvider (val), View (val)
    -- types: a1: table, a2: table, a4: string?
    local v1, v2, v3
    local v4 = table.clone(a2)

    if FFlagBuildAdUpsell and FFlagBuildAdUpsellPinned and a1.adUpsellCongratsAnchorIndex ~= nil then
        v4.AdUpsellCongrats = React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis",
                testId = "AdUpsellCongrats",
                LayoutOrder = a1.adUpsellCongratsAnchorIndex * chatConstants.MESSAGE_LAYOUT_ORDER_STRIDE + 1,
                Text = a4,
            }
        )
    end

    if not FFlagBuildAdUpsell or FFlagBuildAdUpsellPinned then
        v1 = a1
    else
        local id_2, v5, v6, v7, v8, v9, v10, v11
        local v12 = groupAdUpsellCardsByAnchorIndex(a1.adUpsellCards)
        v2 = nil
        v3 = nil
        v1, v10, v11 = a1, a3, a4

        for i, j in v12, v2, v3 do
            v5 = {}
            v6 = {}
            v8 = nil
            v9 = nil

            for k, n in j, v8, v9 do
                table.insert(v6, n.id)

                id_2 = n.id
                v5[id_2] = (React.createElement(
                    AdUpsellMilestoneContainer,
                    {
                        anchorId = n.id,
                        order = n.order,
                        isImpressed = n.isImpressed,
                        congratsText = v11,
                        freePromotionsRemaining = if not FFlagBuildAgentAdCampaignCard then
                            nil
                        else
                            v1.adUpsellFreePromotionsRemaining,
                        isCreatePending = v1.isAdUpsellCreatePending,
                        isCreateDisabled = v1.isAdUpsellCreateDisabled,
                        isPageVisible = v1.isAdUpsellVisible,
                        onCreate = v1.onAdUpsellCreate,
                        onDismiss = v1.onAdUpsellDismiss,
                        onImpression = v1.onAdUpsellImpression,
                        scrollingFrameRef = v10,
                    }
                ))
                v5[n.id] = (React.createElement(
                    ChatCardEmphasisPositionProvider,
                    {
                        messageOrder = i * chatConstants.MESSAGE_LAYOUT_ORDER_STRIDE + 1,
                        segmentOrder = n.order,
                    },
                    v5[n.id]
                ))
            end

            v7 = ("AdUpsellGroup:%*"):format((table.concat(v6, "|")))
            v4[v7] = (React.createElement(
                View,
                {
                    tag = "col gap-medium size-full-0 auto-y",
                    LayoutOrder = i * chatConstants.MESSAGE_LAYOUT_ORDER_STRIDE + 1,
                    testId = ("AdUpsellGroup.%*"):format(i),
                },
                v5
            ))
        end
    end

    local v13 = {}

    if FFlagBuildAdUpsell and FFlagBuildAdUpsellPinned then
        local id_4
        v2 = nil
        v3 = nil

        for m, i5 in v1.adUpsellCards, v2, v3 do
            id_4 = i5.id
            v13[id_4] = (React.createElement(
                AdUpsellMilestoneContainer,
                {
                    anchorId = i5.id,
                    order = i5.order,
                    isImpressed = i5.isImpressed,
                    freePromotionsRemaining = if not FFlagBuildAgentAdCampaignCard then nil else v1.adUpsellFreePromotionsRemaining,
                    isCreatePending = v1.isAdUpsellCreatePending,
                    isCreateDisabled = v1.isAdUpsellCreateDisabled,
                    isPageVisible = v1.isAdUpsellVisible,
                    onCreate = v1.onAdUpsellCreate,
                    onDismiss = v1.onAdUpsellDismiss,
                    onImpression = v1.onAdUpsellImpression,
                }
            ))
        end
    end

    return v4, v13
end

return function(a1)
    -- Line: 327
    -- upvalues: u140 (val), React (val), useLocalization (val), FFlagBuildExperienceFTUXChipComposerPlaceholder (val)
    -- upvalues: FFlagBuildEnableFTUXChips (val), LocalizationStrings (val), FFlagBuildAdUpsell (val), useTokens (val)
    -- upvalues: useScrollPerformanceTracker (val), FFlagBuildChatCardCarousel (val), BuildChatCarousel (val)
    -- upvalues: ChatMessageList (val), BuildEmptyState (val), FFlagBuildExperienceCompactEmptyState (val)
    -- upvalues: FFlagBuildExperienceFTUXLandingCard (val), FFlagBuildAgentAdCampaignCard (val)
    -- upvalues: FFlagBuildChatHideNewGameHeader (val), chatConstants (val), PushNotificationsUpsellCard (val)
    -- upvalues: renderAdUpsells (val), AnswerFormContainer (val), FFlagBuildExperienceChatAccordionScrollAnchor (val)
    -- upvalues: ChatScrollAnchorContext (val), FFlagBuildCheckGamePermissions (val), ChatPermissionsContext (val)
    -- upvalues: View (val), FFlagBuildAdUpsellPinned (val), BuyMoreRobuxCard (val), ChatActions (val)
    -- upvalues: FFlagBuildExperienceModelPicker (val), FFlagBuildExperienceFTUXChipSendGuidance (val)
    -- upvalues: FFlagBuildExperienceComposerDictation (val), FFlagBuildChatAttachmentTelemetry (val)
    -- upvalues: FFlagBuildChatPasteAsAttachment (val), FFlagBuildChatAttachTextFiles (val)
    -- upvalues: FFlagBuildChatAttachPhotos (val), FFlagBuildExperienceLibrary (val), IconButton (val), IconName (val)
    -- upvalues: InputSize (val), ButtonVariant (val), Text (val), PlayButton (val), IconVariant (val)
    -- upvalues: BuildOverflowMenuButton (val), FFlagBuildExperienceSuggestedContentRating (val)
    -- upvalues: FFlagEnableBuildAdPromotion (val), Divider (val), ScrollView (val), AgentSpecDebugSheet (val)
    -- upvalues: CreateAdCampaignSheetContainer (val), FFlagBuildAdsManagerUniverseUrl (val)
    -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (val), FFlagBuildAdsFundedNotCreatedError (val)
    -- upvalues: AdCampaignCreatedToast (val), ChatSessionTelemetryGranularityContext (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6
    local v7 = a1.answerForm ~= nil
    local v8 = false
    local u13 = nil

    if u140 then
        v5, v6 = React.useState(false)
        v8 = v5
        u13 = v6
    end

    v6 = {}
    local CHAT_COMPOSER_PLACEHOLDER_ALT = if not FFlagBuildExperienceFTUXChipComposerPlaceholder
        or not FFlagBuildEnableFTUXChips then
        LocalizationStrings.CHAT_COMPOSER_PLACEHOLDER
    else
        if #a1.promptChips > 0 then
            LocalizationStrings.CHAT_COMPOSER_PLACEHOLDER_ALT
        else
            if not a1.isPromptChipsLoading then
                LocalizationStrings.CHAT_COMPOSER_PLACEHOLDER
            else
                LocalizationStrings.CHAT_COMPOSER_PLACEHOLDER_ALT
    v6.composerPlaceholder = CHAT_COMPOSER_PLACEHOLDER_ALT
    v6.adUpsellCongrats = if not FFlagBuildAdUpsell then
        nil
    else
        if a1.adUpsellFreePromotionsRemaining ~= 1 then
            {
                LocalizationStrings.AD_UPSELL_CONGRATS,
                promotionCount = a1.adUpsellFreePromotionsRemaining,
            }
        else
            LocalizationStrings.AD_UPSELL_CONGRATS_SINGULAR
    v6.adCampaignCreated = if not FFlagBuildAdUpsell then
        nil
    else
        LocalizationStrings.ADS_STATS_CREATE_SUCCESS
    v6.adCampaignCreatedView = if not FFlagBuildAdUpsell then
        nil
    else
        LocalizationStrings.AD_CAMPAIGN_CARD_VIEW
    v5 = useLocalization(v6)
    v6 = useTokens()
    local u70 = React.useRef(nil)

    useScrollPerformanceTracker("LuaApp_Build_Chat_Scroll", u70)

    local useCallback = React.useCallback
    local v9 = {a1.scrollingFrameRef}
    local v10 = useCallback(
        function(a1_2) -- Line: 356; upvalues: u70 (val), a1 (val); types: a1_2: userdata?
            u70.current = a1_2
            a1.scrollingFrameRef(a1_2)
        end,
        v9
    )
    local v11 = nil

    if FFlagBuildChatCardCarousel and a1.chatCarouselCards and a1.onChatCarouselSetComposerText then
        v11 = React.createElement(
            BuildChatCarousel,
            {
                cards = a1.chatCarouselCards,
                setComposerText = a1.onChatCarouselSetComposerText,
                onSelectedIndexChanged = a1.onChatCarouselSelectedIndexChanged,
            }
        )
    end

    local v12 = {
        isPageVisible = a1.isAdUpsellVisible,
        scrollingFrameRef = u70,
        isAgentAdCampaignCreateDisabled = a1.isAgentAdCampaignCreateDisabled,
        messages = a1.messages,
        clockBinding = a1.clockBinding,
        localToolActions = a1.localToolActions,
    }

    if v7 then
        v1 = nil
    elseif v11 == nil then
        v1 = React.createElement(
            BuildEmptyState,
            if FFlagBuildExperienceCompactEmptyState then
                {
                    isNewBuildUser = if not FFlagBuildExperienceFTUXLandingCard then nil else a1.isNewBuildUser,
                    isCompact = a1.isEmptyStateBottomAligned,
                }
            else
                if not FFlagBuildExperienceFTUXLandingCard then
                    nil
                else
                    {isNewBuildUser = a1.isNewBuildUser}
        )
    else
        v1 = v11
    end

    v12.emptyState = v1
    v12.isEmptyStateUnpadded = if not FFlagBuildChatCardCarousel then nil else v11 ~= nil
    v12.isEmptyStateBottomAligned = a1.isEmptyStateBottomAligned
    v12.isHistoryLoading = a1.isHistoryLoading
    v12.onPlaytest = a1.onPlaytest
    v12.onPublish = a1.onPublish
    v12.isPlaytestLoading = a1.isPlaytestLoading
    v12.onAgentAdCampaignOfferSelected = if not FFlagBuildAgentAdCampaignCard then
        nil
    else
        a1.onAgentAdCampaignOfferSelected
    v12.getAgentAdCampaignCardState = if not FFlagBuildAgentAdCampaignCard then
        nil
    else
        a1.getAgentAdCampaignCardState
    v12.onAgentAdCampaignActive = if not FFlagBuildAgentAdCampaignCard then
        nil
    else
        a1.onAgentAdCampaignActive
    v9 = ChatMessageList(v12)
    v12 = false

    for i, j in a1.messages do
        if j.kind == "user_message" then
            v12 = true
            break
        end
    end

    local isNewGameTarget = FFlagBuildChatHideNewGameHeader and a1.isNewGameTarget and not v12
    local MESSAGE_LAYOUT_ORDER_STRIDE = chatConstants.MESSAGE_LAYOUT_ORDER_STRIDE

    if a1.showPushNotificationsUpsell and v12 and a1.isAssistantResponding then
        v9.PushNotificationsUpsell = React.createElement(
            PushNotificationsUpsellCard,
            {
                LayoutOrder = (#a1.messages + 1) * MESSAGE_LAYOUT_ORDER_STRIDE,
                isRequestPending = a1.isPushNotificationsRequestPending,
                shouldOpenSettings = a1.shouldOpenPushNotificationsSettings,
                onNotifyMe = a1.onNotifyMe,
                onOpenSettings = a1.onOpenPushNotificationsSettings,
                onNotNow = a1.onNotNow,
            }
        )
    end

    local v13, v14 = renderAdUpsells(a1, v9, u70, v5.adUpsellCongrats)
    v9 = v13

    if v7 then
        v9.AnswerForm = React.createElement(
            AnswerFormContainer,
            {
                LayoutOrder = (#a1.messages + 2) * chatConstants.MESSAGE_LAYOUT_ORDER_STRIDE,
                state = a1.answerForm,
                actions = a1.localToolActions,
                onSubmitText = a1.onSubmitAnswerText,
                onStop = a1.onStop,
                errorText = a1.composerErrorText,
                isReadOnly = a1.isChatReadOnly,
            }
        )
    end

    if FFlagBuildExperienceChatAccordionScrollAnchor then
        v9 = {
            ScrollAnchor = React.createElement(
                ChatScrollAnchorContext.Provider,
                {value = a1.anchorScrollToInstance},
                v9
            ),
        }
    end

    if FFlagBuildCheckGamePermissions then
        v9 = {
            Permissions = React.createElement(
                ChatPermissionsContext.Provider,
                {value = a1.chatPermissions},
                v9
            ),
        }
    end

    local createElement_7 = React.createElement
    local v15 = {testId = "BuildChatPage.ActionBody"}
    local v16 = {["composition-content-body size-full-0 auto-y"] = true}
    local showBuyMoreRobuxCard = a1.showBuyMoreRobuxCard
        or FFlagBuildAdUpsellPinned and #a1.adUpsellCards > 0
    v16["col gap-medium"] = showBuyMoreRobuxCard
    v15.tag = v16
    v16 = {
        BuyMoreRobux = if not a1.showBuyMoreRobuxCard then
            nil
        else
            React.createElement(
                BuyMoreRobuxCard,
                {
                    LayoutOrder = 1,
                    title = a1.buyMoreRobuxCardTitle,
                    description = a1.buyMoreRobuxCardDescription,
                    primaryActionText = a1.buyMoreRobuxCardPrimaryActionText,
                    onPrimaryAction = a1.onBuyMoreRobuxCardPrimaryAction,
                    secondaryActionText = a1.buyMoreRobuxCardSecondaryActionText,
                    onSecondaryAction = a1.onBuyMoreRobuxCardSecondaryAction,
                }
            ),
    }
    v16.AdUpsells = if not FFlagBuildAdUpsell
        or not FFlagBuildAdUpsellPinned or not (#a1.adUpsellCards > 0) then
        nil
    else
        React.createElement(
            View,
            {
                tag = "col gap-medium size-full-0 auto-y",
                testId = "BuildChatPage.AdUpsells",
                LayoutOrder = if not a1.showBuyMoreRobuxCard then 1 else 2,
            },
            v14
        )

    if v7 then
        v2 = nil
    else
        v2 = React.createElement(
            ChatActions,
            {
                LayoutOrder = if not a1.showBuyMoreRobuxCard then
                    if not FFlagBuildAdUpsellPinned then
                        nil
                    else
                        if not (#a1.adUpsellCards > 0) then nil else 2
                else
                    if not FFlagBuildAdUpsellPinned then
                        2
                    else
                        if not (#a1.adUpsellCards > 0) then 2 else 3,
                modelPicker = if not FFlagBuildExperienceModelPicker then nil else a1.modelPicker,
                composerText = a1.composerText,
                composerErrorText = a1.composerErrorText,
                onComposerChanged = a1.onComposerChanged,
                ftuxGuidanceText = if not FFlagBuildExperienceFTUXChipSendGuidance then nil else a1.ftuxGuidanceText,
                isFtuxSendGated = if not FFlagBuildExperienceFTUXChipSendGuidance then nil else a1.isFtuxSendGated,
                promptChips = a1.promptChips,
                isPromptChipsLoading = a1.isPromptChipsLoading,
                onPromptChipActivated = a1.onPromptChipActivated,
                onPromptChipExhausted = a1.onPromptChipExhausted,
                dictationSurface = if FFlagBuildExperienceComposerDictation then
                    "build_chat_page"
                else
                    if not FFlagBuildChatAttachmentTelemetry then nil else "build_chat_page",
                getDictationTelemetryGranularity = a1.getDictationTelemetryGranularity,
                isDictationSurfaceVisible = a1.isDictationSurfaceVisible,
                images = a1.composerImages,
                onImagesChanged = a1.onComposerImagesChanged,
                onRetryImage = a1.onRetryComposerImage,
                isSendBlocked = a1.isComposerSendBlocked,
                resourceAttachments = a1.composerResourceAttachments,
                onAddPastedText = if not FFlagBuildChatPasteAsAttachment then nil else a1.onAddComposerPastedText,
                onAddPickedTextFiles = if not FFlagBuildChatAttachTextFiles then nil else a1.onAddComposerPickedTextFiles,
                onAddPickedImages = if not FFlagBuildChatAttachPhotos then nil else a1.onAddComposerPickedImages,
                onRemoveResourceAttachment = a1.onRemoveComposerResourceAttachment,
                placeholder = v5.composerPlaceholder,
                textBoxRef = a1.textBoxRef,
                isAssistantResponding = a1.isAssistantResponding,
                canStopAssistantResponse = a1.canStopAssistantResponse,
                canSendWhileResponding = a1.canSendWhileResponding,
                isReadOnly = a1.isChatReadOnly,
                onSend = a1.onSend,
                onStop = a1.onStop,
                promptQueue = a1.promptQueue,
            }
        )
    end

    v16.Footer = v2
    local v17 = createElement_7(View, v15, v16)
    local createElement_11 = React.createElement
    v16 = {
        tag = "col align-x-center size-full bg-surface-0",
        onAbsolutePositionChanged = a1.onPageMetricsChanged,
        onAbsoluteSizeChanged = a1.onPageMetricsChanged,
    }
    v16.padding = {bottom = UDim.new(0, a1.paddingBottom)}
    v2 = {}
    local createElement_12 = React.createElement
    local v18 = {}
    local createElement_13 = React.createElement
    local v19 = {
        Library = if not FFlagBuildExperienceLibrary or isNewGameTarget then
            nil
        else
            React.createElement(
                IconButton,
                {
                    LayoutOrder = 5,
                    isCircular = true,
                    testId = "BuildChatPage.LibraryButton",
                    icon = IconName.SquaresGridPlus,
                    isDisabled = a1.isLibraryDisabled,
                    onActivated = a1.onOpenLibrary,
                    size = InputSize.Large,
                    variant = ButtonVariant.Utility,
                }
            ),
    }
    local createElement_15 = React.createElement
    local v20 = {
        LayoutOrder = 1,
        isCircular = true,
        testId = "BuildChatPage.BackButton",
        icon = IconName.ChevronLargeLeft,
        onActivated = a1.onClose,
        size = InputSize.Large,
    }
    v19.Back = createElement_15(IconButton, v20)

    if not isNewGameTarget then
        local createElement_16 = React.createElement
        v20 = {
            LayoutOrder = 2,
            tag = "fill text-heading-small text-align-x-left text-truncate-split content-emphasis",
        }
        local BUILD_CHAT_PAGE_TITLE = if not a1.isNewGameTarget then
            a1.target.experienceName
        else
            chatConstants.BUILD_CHAT_PAGE_TITLE
        v20.Text = BUILD_CHAT_PAGE_TITLE
        v4 = createElement_16(Text, v20)
    else
        v4 = nil
    end

    v19.Title = v4

    if not isNewGameTarget then
        local createElement_17 = React.createElement
        v20 = {
            LayoutOrder = 3,
            isActive = true,
            activeIcon = IconName.PlaySmall,
            inActiveIcon = IconName.PlaySmall,
        }
        local isNewGameTarget_2 = a1.isNewGameTarget and not a1.hasPublishedTurn
        v20.isDisabled = isNewGameTarget_2
        v20.isUnavailable = a1.isPlaytestDisabled
        v20.onActivated = a1.onPlayActivated
        v20.variant = ButtonVariant.Utility
        v4 = createElement_17(PlayButton, v20)
    else
        v4 = nil
    end

    v19.Play = v4

    if not u140 or isNewGameTarget then
        v4 = nil
    else
        local Filled, createElement_18, v21

        if not FFlagBuildExperienceModelPicker then
            createElement_18 = React.createElement
            v20 = {LayoutOrder = 5, isCircular = true, testId = "BuildChatPage.AgentSpecButton"}
            v21 = {name = IconName.LabBeaker}
            Filled = if a1.agentSpecVersion == nil then
                IconVariant.Regular
            else
                IconVariant.Filled
            v21.variant = Filled
            v20.icon = v21

            function v20.onActivated() -- Line: 607; upvalues: u13 (ref)
                u13(true)
            end

            v20.size = InputSize.Large
            v20.variant = ButtonVariant.Utility
            v4 = createElement_18(IconButton, v20)
        elseif a1.modelPicker ~= nil then
            v4 = nil
        else
            createElement_18 = React.createElement
            v20 = {LayoutOrder = 5, isCircular = true, testId = "BuildChatPage.AgentSpecButton"}
            v21 = {name = IconName.LabBeaker}
            Filled = if a1.agentSpecVersion == nil then
                IconVariant.Regular
            else
                IconVariant.Filled
            v21.variant = Filled
            v20.icon = v21

            function v20.onActivated() -- Line: 607; upvalues: u13 (ref)
                u13(true)
            end

            v20.size = InputSize.Large
            v20.variant = ButtonVariant.Utility
            v4 = createElement_18(IconButton, v20)
        end
    end

    v19.AgentSpec = v4
    v19.Overflow = if not isNewGameTarget then
        React.createElement(
            BuildOverflowMenuButton,
            {
                layoutOrder = 6,
                isDisabled = false,
                icon = IconName.ThreeDotsHorizontal,
                hasPublishedTurn = a1.hasPublishedTurn,
                hasPublishedVersion = a1.hasPublishedVersion,
                hasPublishAttention = if not FFlagBuildExperienceSuggestedContentRating then nil else a1.hasPublishAttention,
                target = {
                    universeId = a1.target.universeId,
                    placeId = a1.target.placeId,
                    sessionId = a1.target.sessionId,
                    isNewGameTarget = a1.isNewGameTarget,
                },
                store = a1.buildOverflowMenuStore,
                onAction = a1.onOverflowMenuAction,
                onOpenCreatorCreditPage = a1.onOpenCreatorCreditPage,
                onOpenGetUsersPage = a1.onOpenGetUsersPage,
                isUniversePublic = if not FFlagEnableBuildAdPromotion then nil else a1.isUniversePublic,
            }
        )
    else
        nil
    v18.HeaderBar = createElement_13(
        View,
        {
            LayoutOrder = 1,
            tag = "composition-content-header row align-y-center gap-small size-full-0 auto-y padding-y-medium",
            testId = "BuildChatPage.HeaderBar",
        },
        v19
    )
    v18.Divider = React.createElement(
        Divider,
        {LayoutOrder = 3, testId = "BuildChatPage.HeaderDivider", Visible = a1.isChatScrollable}
    )
    v2.Header = createElement_12(
        View,
        {LayoutOrder = 1, tag = "col align-x-center size-full-0 auto-y bg-surface-0"},
        v18
    )
    local createElement_21 = React.createElement
    local v22 = {
        LayoutOrder = 2,
        scrollingFrameRef = v10,
        onAbsoluteCanvasSizeChanged = a1.onChatViewportChanged,
        onAbsoluteWindowSizeChanged = a1.onChatViewportChanged,
        tag = {["composition-layout-detail"] = true, ["fill size-full-0"] = true},
        scroll = {
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new(1, 0, 0, 0),
            ScrollingDirection = Enum.ScrollingDirection.Y,
        },
    }
    v18 = {}
    local createElement_22 = React.createElement
    local v23 = {
        testId = "BuildChatPage.MessageBody",
        layout = {
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0, v6.Size.Size_800),
        },
    }
    v19 = {["composition-content-body"] = true}
    local isChatEmpty = a1.isChatEmpty and not v7
    v19["size-full"] = isChatEmpty
    v19["size-full-0 auto-y padding-y-large"] = not a1.isChatEmpty or v7
    v23.tag = v19
    v18.MessageColumn = createElement_22(View, v23, v9)
    v2.Messages = createElement_21(ScrollView, v22, v18)
    v2.AgentSpecSheet = if not u140 or not v8 then
        nil
    else
        React.createElement(
            AgentSpecDebugSheet,
            {
                specVersion = a1.agentSpecVersion,
                onSave = a1.setAgentSpecVersion,
                onClose = function() -- Line: 677; upvalues: u13 (ref)
                    u13(false)
                end,
            }
        )
    v22 = {
        LayoutOrder = 3,
        testId = "BuildChatPage.ActionLayout",
        tag = {["composition-layout-detail"] = true, ["size-full-0 auto-y"] = true},
    }
    v2.Actions = React.createElement(
        View,
        v22,
        {ActionBody = v17}
    )

    if not FFlagBuildAdUpsell or not a1.isAdUpsellVisible then
        v3 = nil
    else
        local createElement_25 = React.createElement
        v22 = {
            waitForCreateResult = true,
            useLocalRunDates = true,
            universeId = if FFlagBuildAdsManagerUniverseUrl then
                a1.target.universeId
            else
                if not FFlagBuildExperienceAdsAndRobuxTelemetry then nil else a1.target.universeId,
            isOpen = a1.isAdCampaignSheetOpen,
            onClose = a1.onAdCampaignSheetClose,
            onCreate = a1.onAdCampaignSheetCreate,
            isCreatePending = a1.isAdUpsellCreatePending,
            hasCreateError = a1.hasAdCampaignCreateError,
            createErrorKind = a1.adCampaignCreateErrorKind,
        }
        v22.attemptedOption = if not FFlagBuildAdsFundedNotCreatedError then
            nil
        else
            a1.adCampaignAttemptedOption
        v22.campaignDurationDays = a1.adCampaignDurationDays
        v22.estimatedPriceRobux = a1.adCampaignEstimatedPriceRobux
        v22.campaignOffers = a1.adCampaignOffers
        v22.runStartTimeMs = a1.adCampaignRunStartTimeMs
        v22.runEndTimeMs = a1.adCampaignRunEndTimeMs
        v3 = createElement_25(CreateAdCampaignSheetContainer, v22)
    end

    v2.AdCampaignSheet = v3
    v2.AgentAdCampaignSheet = if not FFlagBuildAgentAdCampaignCard then
        nil
    else
        React.createElement(
            CreateAdCampaignSheetContainer,
            {
                waitForCreateResult = true,
                useLocalRunDates = true,
                universeId = if FFlagBuildAdsManagerUniverseUrl then
                    a1.target.universeId
                else
                    if not FFlagBuildExperienceAdsAndRobuxTelemetry then nil else a1.target.universeId,
                isOpen = a1.isAgentAdCampaignSheetOpen,
                onClose = a1.onAgentAdCampaignSheetClose,
                onCreate = a1.onAgentAdCampaignSheetCreate,
                isCreatePending = a1.isAgentAdCampaignCreatePending,
                hasCreateError = a1.hasAgentAdCampaignCreateError,
                createErrorKind = a1.agentAdCampaignCreateErrorKind,
                campaignOffers = a1.agentAdCampaignOffers,
                attemptedOption = a1.agentAdCampaignAttemptedOption,
                runStartTimeMs = a1.agentAdCampaignRunStartTimeMs,
            }
        )

    if not FFlagBuildAdUpsell
        or not a1.isAdCampaignCreatedToastVisible
        or not a1.isAdUpsellVisible then
        v3 = nil
    else
        local createElement_27 = React.createElement
        v22 = {
            testId = "AdCampaignCreatedToast",
            actionText = if a1.onOpenGetUsersPage == nil then nil else v5.adCampaignCreatedView,
        }
        local onAdCampaignCreatedToastView = if not FFlagBuildExperienceAdsAndRobuxTelemetry then
            a1.onOpenGetUsersPage
        else
            a1.onAdCampaignCreatedToastView
        v22.onActionActivated = onAdCampaignCreatedToastView
        v22.onClose = a1.onAdCampaignCreatedToastDismiss
        v22.title = v5.adCampaignCreated
        v3 = createElement_27(AdCampaignCreatedToast, v22)
    end

    v2.AdCampaignCreatedToast = v3
    local v24 = createElement_11(View, v16, v2)

    return if not FFlagBuildChatAttachmentTelemetry or a1.getDictationTelemetryGranularity == nil then
        v24
    else
        React.createElement(
            ChatSessionTelemetryGranularityContext.Provider,
            {value = a1.getDictationTelemetryGranularity},
            v24
        )
end