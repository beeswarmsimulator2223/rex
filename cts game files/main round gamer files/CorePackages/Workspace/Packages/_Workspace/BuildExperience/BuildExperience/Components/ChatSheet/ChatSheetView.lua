-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.ChatSheet.ChatSheetView
-- Decompile time: 17.81 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(BuildExperience.Components.ModelPicker.ModelPickerTypes)

local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildChatPasteAsAttachment = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachPhotos = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FFlagBuildChatAttachTextFiles = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildExperienceLibrary = require(Parent.SharedFlags).FFlagBuildExperienceLibrary
local Foundation = require(Parent.Foundation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)

require(Parent.ReactFocusNavigation)

local ReactUtils = require(Parent.ReactUtils)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local BuildEmptyState = require(BuildExperience.Components.BuildEmptyState.BuildEmptyState)
local BuildPillMenuPortal = require(BuildExperience.Components.BuildPillMenu.BuildPillMenuPortal)
local BuyMoreRobuxCard = require(BuildExperience.Components.Chat.BuyMoreRobuxCard)

require(script.Parent.useChatSheetFundingRecovery)

local BuildPillMenuPageHost = require(BuildExperience.Components.BuildPillMenu.BuildPillMenuPageHost)
local ChatActions = require(BuildExperience.Components.Chat.ChatActions)

require(BuildExperience.Components.Chat.createComposerDictationTelemetry)

local ChatCardEmphasisProvider = require(BuildExperience.Components.Chat.ChatCardEmphasis.ChatCardEmphasisProvider)
local ChatMessageList = require(BuildExperience.Components.Chat.ChatMessageList)
local ChatPermissionsContext = require(BuildExperience.Chat.ChatPermissionsContext)
local ChatScrollAnchorContext = require(BuildExperience.Chat.ChatScrollAnchorContext)

require(BuildExperience.Chat.chatTypes)
require(BuildExperience.PromptQueue.PromptQueueUiTypes)

local chatConstants = require(BuildExperience.Chat.chatConstants)
local FFlagBuildExperienceFTUXLandingCard = require(BuildExperience.Flags.FFlagBuildExperienceFTUXLandingCard)
local AnswerFormContainer = require(BuildExperience.Components.AnswerForm.AnswerFormContainer)

require(BuildExperience.Chat.useChatSessionCore)

local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local ChatSessionTelemetryGranularityContext = if not FFlagBuildChatAttachmentTelemetry then
    nil
else
    require(BuildExperience.Chat.ChatSessionTelemetryGranularityContext)
local FFlagBuildExperienceInGameShell = require(Parent.SharedFlags).FFlagBuildExperienceInGameShell
local FFlagBuildExperienceInGameShellComposer = require(Parent.SharedFlags).FFlagBuildExperienceInGameShellComposer
local FFlagBuildExperienceChatAccordionScrollAnchor = require(BuildExperience.Flags.FFlagBuildExperienceChatAccordionScrollAnchor)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt = require(BuildExperience.Flags.FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt)

require(BuildExperience.useGamePermissions)

local Sheet = Foundation.Sheet
local useScrollPerformanceTracker = require(BuildExperience.Telemetry.useScrollPerformanceTracker)
local DialogSize = Foundation.Enums.DialogSize
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local View = Foundation.View
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useTokens = Foundation.Hooks.useTokens
local u189 = {}
u189[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u189[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

local function getSnapPoints(a1) -- Line: 130; types: a1: table
    if a1.showsOnlyComposer then
        return nil
    end

    return a1.snapPoints
end

local function getIsContentReversed(a1) -- Line: 135; types: a1: table
    return not a1.showsOnlyComposer
end

local function ChatSheetContent(a1)
    -- Line: 141
    -- upvalues: React (val), FFlagBuildExperienceLibrary (val), useScrollPerformanceTracker (val)
    -- upvalues: FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt (val)
    -- types: a1: table
    local v1
    local u4 = React.useRef(nil)
    local u13 = nil
    local u14 = nil

    if FFlagBuildExperienceLibrary then
        local v2
        v1, v2 = React.useState(nil)
        u13 = v1
        u14 = v2
    end

    useScrollPerformanceTracker("LuaApp_Build_Chat_Scroll", u4)

    local useCallback = React.useCallback
    local v3 = {a1.setScrollingFrame, u14}
    v1 = useCallback(
        function(a1_2) -- Line: 157; upvalues: u4 (val), u14 (ref), a1 (val); types: a1_2: userdata?
            u4.current = a1_2

            if u14 ~= nil then
                u14(a1_2)
            end

            a1.setScrollingFrame(a1_2)
        end,
        v3
    )

    if FFlagBuildExperienceLibrary then
        local useEffect = React.useEffect
        local v4 = {a1.onFramesChanged, a1.sheet, u13}

        useEffect(
            function() -- Line: 166; upvalues: a1 (val), u13 (ref)
                if a1.onFramesChanged ~= nil then
                    a1.onFramesChanged(a1.sheet, u13)
                end
            end,
            v4
        )
    end

    return (React.createElement(
        a1.sheetComponent.Content,
        {
            isReversed = if not FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt then true else a1.isReversed,
            scrollingFrameRef = v1,
        },
        a1.children
    ))
end

return function(a1)
    -- Line: 179
    -- upvalues: Sheet (val), useLocalization (val), LocalizationStrings (val), useTokens (val), React (val)
    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), u189 (val), ReactUtils (val)
    -- upvalues: ChatMessageList (val), BuildEmptyState (val), FFlagBuildExperienceFTUXLandingCard (val)
    -- upvalues: FFlagBuildExperienceModelPicker (val), BuyMoreRobuxCard (val), AnswerFormContainer (val)
    -- upvalues: chatConstants (val), FFlagBuildExperienceChatAccordionScrollAnchor (val), ChatScrollAnchorContext (val)
    -- upvalues: FFlagBuildCheckGamePermissions (val), ChatPermissionsContext (val), View (val)
    -- upvalues: FFlagBuildExperienceLibrary (val), ChatActions (val), FFlagBuildChatPasteAsAttachment (val)
    -- upvalues: FFlagBuildChatAttachTextFiles (val), FFlagBuildChatAttachPhotos (val)
    -- upvalues: FFlagBuildExperienceInGameShellComposer (val), FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt (val)
    -- upvalues: DialogSize (val), ChatSheetContent (val), BuildPillMenuPageHost (val)
    -- upvalues: FFlagBuildExperienceInGameShell (val), BuildPillMenuPortal (val)
    -- upvalues: FFlagBuildChatAttachmentTelemetry (val), ChatSessionTelemetryGranularityContext (val)
    -- upvalues: ChatCardEmphasisProvider (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = a1.answerForm ~= nil
    local sheetComponent = a1.sheetComponent or Sheet
    local v5 = useLocalization({composerPlaceholder = LocalizationStrings.CHAT_COMPOSER_PLACEHOLDER})
    local v6 = useTokens()
    local v7, v8 = React.useState(nil)
    local v9 = v8

    if FFlagBuildExperienceMonetizationNativeUI then
        local onClose = a1.onClose
        v2 = {onClose}
        v9 = ReactUtils.useComposedRef(
            v8,
            (useFocusRoot({
                isAutoFocusRoot = true,
                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                eventMap = u189,
                eventHandlers = React.useMemo(
                    function()
                        -- Line: 191
                        -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onClose (val)
                        local v1 = {}
                        v1[FocusNavigationEventNameEnum.NavigateBack] = {
                            handler = InputHandlers.onRelease(function(a1) -- Line: 194; upvalues: onClose (upval)
                                onClose()
                                a1:cancel()
                            end),
                        }

                        return v1
                    end,
                    v2
                ),
                isFocusable = a1.isOpen,
            }))
        )
    end

    local v10 = {
        messages = a1.messages,
        clockBinding = a1.clockBinding,
        localToolActions = a1.localToolActions,
    }

    if v4 then
        v1 = nil
    else
        v1 = React.createElement(
            BuildEmptyState,
            if not FFlagBuildExperienceFTUXLandingCard then nil else {isNewBuildUser = a1.isNewBuildUser}
        )
    end

    v10.emptyState = v1
    v10.isHistoryLoading = a1.isHistoryLoading
    v10.onPlaytest = a1.onPlaytest
    v10.isPlaytestLoading = a1.isPlaytestLoading
    local v11 = ChatMessageList(v10)
    local creatorCreditRecovery = if not FFlagBuildExperienceModelPicker then
        nil
    else
        a1.creatorCreditRecovery
    v1 = nil

    if creatorCreditRecovery ~= nil and creatorCreditRecovery.card.showBuyMoreRobuxCard then
        local card = creatorCreditRecovery.card
        v1 = React.createElement(
            BuyMoreRobuxCard,
            {
                LayoutOrder = 1,
                title = card.buyMoreRobuxCardTitle,
                description = card.buyMoreRobuxCardDescription,
                primaryActionText = card.buyMoreRobuxCardPrimaryActionText,
                onPrimaryAction = card.onBuyMoreRobuxCardPrimaryAction,
                secondaryActionText = card.buyMoreRobuxCardSecondaryActionText,
                onSecondaryAction = card.onBuyMoreRobuxCardSecondaryAction,
            }
        )
    end

    if v4 then
        v11.AnswerForm = React.createElement(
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
        v11 = {
            ScrollAnchor = React.createElement(
                ChatScrollAnchorContext.Provider,
                {value = a1.anchorScrollToInstance},
                v11
            ),
        }
    end

    if FFlagBuildCheckGamePermissions then
        v11 = {
            Permissions = React.createElement(
                ChatPermissionsContext.Provider,
                {value = a1.chatPermissions},
                v11
            ),
        }
    end

    local createElement_6 = React.createElement
    local v12 = {
        testId = "ChatSheet.MessageList",
        layout = {
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0, v6.Size.Size_800),
        },
    }
    v12.padding = if not FFlagBuildExperienceLibrary or a1.reservesHandleSpace ~= true then
        nil
    else
        {top = UDim.new(0, v6.Size.Size_600)}
    local v13 = {}
    local v14 = false

    if #a1.messages == 0 then
        v14 = not v4
    end

    v13["size-full"] = v14
    v14 = true

    if not (#a1.messages > 0) then
        v14 = v4
    end

    v13["size-full-0 auto-y"] = v14
    v12.tag = v13
    v2 = createElement_6(View, v12, v11)
    local v15 = React.createElement(
        ChatActions,
        {
            LayoutOrder = if v1 == nil then nil else 2,
            modelPicker = if not FFlagBuildExperienceModelPicker then nil else a1.modelPicker,
            composerText = a1.composerText,
            composerErrorText = a1.composerErrorText,
            onComposerChanged = a1.onComposerChanged,
            images = a1.composerImages,
            onImagesChanged = a1.onComposerImagesChanged,
            onRetryImage = a1.onRetryComposerImage,
            isSendBlocked = a1.isComposerSendBlocked,
            tracksExternalText = a1.tracksExternalComposerText,
            resourceAttachments = a1.composerResourceAttachments,
            onAddPastedText = if not FFlagBuildChatPasteAsAttachment then nil else a1.onAddComposerPastedText,
            onAddPickedTextFiles = if not FFlagBuildChatAttachTextFiles then nil else a1.onAddComposerPickedTextFiles,
            onAddPickedImages = if not FFlagBuildChatAttachPhotos then nil else a1.onAddComposerPickedImages,
            onRemoveResourceAttachment = a1.onRemoveComposerResourceAttachment,
            onActivateResourceAttachment = a1.onActivateComposerResourceAttachment,
            placeholder = v5.composerPlaceholder,
            textBoxRef = a1.textBoxRef,
            isAssistantResponding = a1.isAssistantResponding,
            canStopAssistantResponse = a1.canStopAssistantResponse,
            canSendWhileResponding = a1.canSendWhileResponding,
            allowsTypingWhileResponding = a1.allowsComposerTypingWhileResponding,
            isReadOnly = a1.isChatReadOnly,
            dictationSurface = a1.dictationSurface,
            getDictationTelemetryGranularity = a1.getDictationTelemetryGranularity,
            onSelectionActivated = if not FFlagBuildExperienceInGameShellComposer then nil else a1.onComposerSelectionActivated,
            onCaptureActivated = if not FFlagBuildExperienceInGameShellComposer then nil else a1.onComposerCaptureActivated,
            onSend = a1.onSend,
            onStop = a1.onStop,
            promptQueue = a1.promptQueue,
        }
    )
    local createElement_8 = React.createElement
    local Root = sheetComponent.Root
    v14 = {ref = v9, isOpen = a1.isOpen}
    v14.snapPoints = if not FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt then
        a1.snapPoints
    else
        if not a1.showsOnlyComposer then a1.snapPoints else nil
    v14.defaultSnapPointIndex = a1.defaultSnapPointIndex
    v14.onSnapPointChanged = a1.onSnapPointChanged
    v14.size = DialogSize.Large
    v14.onClose = a1.onClose
    local v16 = {}
    local createElement_9 = React.createElement
    local v17 = {
        setScrollingFrame = a1.scrollingFrameRef,
        sheetComponent = sheetComponent,
        sheet = v7,
        onFramesChanged = a1.onFramesChanged,
    }
    v17.key = if not FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt then
        nil
    else
        if not a1.showsOnlyComposer then nil else "ComposerOnlyContent"
    v17.isReversed = if not FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt then
        nil
    else
        not a1.showsOnlyComposer
    v16.Content = createElement_9(
        ChatSheetContent,
        v17,
        {
            MessageList = if not FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt then
                v2
            else
                if not a1.showsOnlyComposer then v2 else nil,
        }
    )

    if v4 then
        v3 = nil
    else
        v3 = React.createElement(
            sheetComponent.Actions,
            nil,
            {
                Footer = if v1 == nil then
                    v15
                else
                    React.createElement(
                        View,
                        {tag = "col gap-medium size-full-0 auto-y"},
                        {FundingRecovery = v1, Composer = v15}
                    ),
            }
        )
    end

    v16.Actions = v3
    v16.CreatorCreditPage = if creatorCreditRecovery == nil then
        nil
    else
        if creatorCreditRecovery.page == nil then
            nil
        else
            React.createElement(BuildPillMenuPageHost, creatorCreditRecovery.page)
    v16.TopBarPillMenu = if FFlagBuildExperienceInGameShell or a1.topBarPillMenuTarget == nil then
        nil
    else
        React.createElement(
            BuildPillMenuPortal,
            {
                testId = "build-pill-menu",
                sheet = v7,
                target = a1.topBarPillMenuTarget,
                onOpenChat = a1.onOpenChat,
            }
        )
    v12 = createElement_8(Root, v14, v16)

    if FFlagBuildChatAttachmentTelemetry and a1.getDictationTelemetryGranularity ~= nil then
        v12 = React.createElement(
            ChatSessionTelemetryGranularityContext.Provider,
            {value = a1.getDictationTelemetryGranularity},
            v12
        )
    end

    return React.createElement(ChatCardEmphasisProvider, nil, v12)
end