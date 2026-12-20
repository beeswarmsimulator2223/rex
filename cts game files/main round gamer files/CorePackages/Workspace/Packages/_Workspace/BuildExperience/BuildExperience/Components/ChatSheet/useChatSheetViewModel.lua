-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.ChatSheet.useChatSheetViewModel
-- Decompile time: 31.42 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(BuildExperience.Components.ModelPicker.ModelPickerTypes)

local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildChatPasteAsAttachment = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachTextFiles = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildChatAttachPhotos = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local useBuildModelSelection = require(BuildExperience.Chat.useBuildModelSelection)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local chatTypes = require(BuildExperience.Chat.chatTypes)
local getRemainingImageAttachments = require(BuildExperience.Chat.getRemainingImageAttachments)
local useChatPlaytestFooter = require(BuildExperience.Chat.useChatPlaytestFooter)
local useBuildPromptDraft = require(BuildExperience.Chat.useBuildPromptDraft)
local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceDeveloperProductContext = require(BuildExperience.Flags.FFlagBuildExperienceDeveloperProductContext)
local useChatSessionCore = require(BuildExperience.Chat.useChatSessionCore)
local useDictationTelemetryGranularity = require(BuildExperience.Components.Chat.useDictationTelemetryGranularity)

require(BuildExperience.Components.Chat.createComposerDictationTelemetry)

local FFlagBuildExperienceComposerDictation = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local Responsive = require(Parent.Responsive)

require(BuildExperience.Components.BuildPillMenu.BuildPillMenuPortal)

local GetAssistantBuildStore = require(BuildExperience.Stores.GetAssistantBuildStore)
local GetCreatorAgentResumeStore = require(BuildExperience.Stores.GetCreatorAgentResumeStore)
local GetPlayButtonStore = require(BuildExperience.Stores.GetPlayButtonStore)
local getCurrentExperienceProject = require(BuildExperience.utils.getCurrentExperienceProject)

require(script.Parent.ChatSheetView)

local SharedFlags = require(Parent.SharedFlags)
local FFlagBuildExperienceAnalytics = SharedFlags.FFlagBuildExperienceAnalytics
local FFlagBuildExperienceInstanceSelection = SharedFlags.FFlagBuildExperienceInstanceSelection
local FFlagBuildExperienceInGameCaptureToChat = SharedFlags.FFlagBuildExperienceInGameCaptureToChat
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceInGameShellComposer = SharedFlags.FFlagBuildExperienceInGameShellComposer
local useGamePermissions = require(BuildExperience.useGamePermissions)
local FFlagBuildExperiencePromptQueue = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)
local usePromptQueue = if not FFlagBuildExperiencePromptQueue then
    nil
else
    require(BuildExperience.PromptQueue.usePromptQueue)

require(BuildExperience.PromptQueue.PromptQueueUiTypes)

local getPromptQueueViewKey = require(BuildExperience.PromptQueue.getPromptQueueViewKey)
local useKeepComposerFocusOnSend = require(BuildExperience.PromptQueue.useKeepComposerFocusOnSend)
local FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt = require(BuildExperience.Flags.FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt)
local getIsBottomSheet = require(BuildExperience.utils.getIsBottomSheet)
local FFlagBuildExperienceFTUXLandingCard = require(BuildExperience.Flags.FFlagBuildExperienceFTUXLandingCard)
local useIsNewBuildUser = require(BuildExperience.utils.useIsNewBuildUser)
local useChatSheetFundingRecovery = require(BuildExperience.Components.ChatSheet.useChatSheetFundingRecovery)

local function noop() -- Line: 83
end

local function getAttachmentSurface() -- Line: 86
    if game.PlaceId == 0 then
        return "app_shell_sheet"
    end

    return "in_game_sheet"
end

return function(a1)
    -- Line: 90
    -- upvalues: noop (val), GetAssistantBuildStore (val), SignalsReact (val)
    -- upvalues: FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt (val), getIsBottomSheet (val), React (val)
    -- upvalues: GetCreatorAgentResumeStore (val), getCurrentExperienceProject (val)
    -- upvalues: FFlagBuildCheckGamePermissions (val), useGamePermissions (val), Responsive (val)
    -- upvalues: useChatSessionCore (val), FFlagBuildExperiencePromptQueue (val), usePromptQueue (val)
    -- upvalues: FFlagBuildExperienceInGameShellComposer (val), useKeepComposerFocusOnSend (val)
    -- upvalues: getPromptQueueViewKey (val), FFlagBuildExperienceModelPicker (val), useBuildModelSelection (val)
    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (val), useBuildPromptDraft (val)
    -- upvalues: FFlagBuildExperienceDeveloperProductContext (val), FFlagBuildChatAttachmentTelemetry (val)
    -- upvalues: useChatPlaytestFooter (val), FFlagBuildExperienceInstanceSelection (val), GetPlayButtonStore (val)
    -- upvalues: chatTypes (val), FFlagBuildExperienceInGameCaptureToChat (val), getRemainingImageAttachments (val)
    -- upvalues: FFlagBuildExperienceAnalytics (val), useChatSheetFundingRecovery (val)
    -- upvalues: FFlagBuildExperienceFTUXLandingCard (val), useIsNewBuildUser (val)
    -- upvalues: FFlagBuildExperienceComposerDictation (val), useDictationTelemetryGranularity (val)
    -- upvalues: FFlagBuildChatPasteAsAttachment (val), FFlagBuildChatAttachTextFiles (val)
    -- upvalues: FFlagBuildChatAttachPhotos (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    local onClose = a1.onClose

    if not onClose then
        onClose = noop
    end

    local isOpen = if a1.isOpen ~= nil then a1.isOpen else true
    local u12 = SignalsReact.useSignalState((GetAssistantBuildStore()).getIsDisabled)
    local v11 = if not FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt then
        nil
    else
        SignalsReact.useSignalState(getIsBottomSheet)
    local v12 = nil
    local v13 = nil

    if FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt then
        local v14
        v14, v10 = React.useState({isOpen = false, showsOnlyComposer = false})
        v12 = v14
        v13 = v10
    end

    local u30 = GetCreatorAgentResumeStore()
    v10 = getCurrentExperienceProject()
    local universeId = a1.universeId

    if not universeId then
        universeId = v10.universeId
    end

    local placeId = a1.placeId or v10.placeId
    local v15 = nil
    local v16 = false
    local v17 = false

    if FFlagBuildCheckGamePermissions then
        v1, v2 = useGamePermissions({universeId = universeId})
        v15 = v1
        v16 = not v1.canEditOnBuild
        v17 = v2
    end

    v1 = a1.autoFocusComposer == true
    v2 = Responsive.usePreferredInput() == Responsive.Input.Pointer
    local u104 = useChatSessionCore({
        universeId = universeId,
        placeId = placeId,
        sessionId = a1.sessionId,
        autoFocusComposer = v1 or v2,
        focusComposerWhen = isOpen,
        hydrateHistoryWhen = isOpen,
        sendMessageWhen = not v16,
        onComposerTextChanged = a1.onComposerTextChanged,
        enablesPromptQueue = if not FFlagBuildExperiencePromptQueue then nil else true,
    })
    local u150 = nil

    if FFlagBuildExperiencePromptQueue then
        u150 = usePromptQueue(
            u104,
            {
                universeId = universeId,
                isVisible = isOpen or FFlagBuildExperienceInGameShellComposer,
            }
        )
        v4 = {enabled = u150 ~= nil, isOpen = isOpen, textBoxRef = u104.textBoxRef}
        local onSend = if u150 == nil then u104.sendMessage else u150.onSend
        v4.onSend = onSend
        v4.onQueue = if u150 == nil then nil else u150.onQueue
        v3, v4 = useKeepComposerFocusOnSend(v4)

        if u150 ~= nil then
            v5 = table.clone(u150)
            v5.onSend = v3
            v5.onQueue = v4
            u150 = v5
        end
    end

    if FFlagBuildExperienceInGameShellComposer and FFlagBuildExperiencePromptQueue then
        local onPromptQueueChanged = a1.onPromptQueueChanged
        v4 = getPromptQueueViewKey(u150)
        local u167 = React.useRef(u150)
        u167.current = u150
        local u172 = React.useCallback(
            function(a1) -- Line: 165; upvalues: u167 (val); types: a1: string
                local current = u167.current

                if current ~= nil and current.onEdit ~= nil then
                    current.onEdit(a1)
                end
            end,
            {}
        )

        React.useEffect(
            function() -- Line: 173; upvalues: onPromptQueueChanged (val), u150 (ref), u172 (val)
                if onPromptQueueChanged ~= nil then
                    local v1 = nil

                    if u150 ~= nil then
                        local v2 = #u150.items

                        if v2 > 0 or u150.isDispatching == true then
                            v1 = u150

                            if u150.onEdit ~= nil then
                                v2 = table.clone(u150)
                                v2.onEdit = u172
                                v1 = v2
                            end
                        end
                    end

                    onPromptQueueChanged(v1)
                end
            end,
            {
                v4,
                onPromptQueueChanged,
                u172,
                if u150 == nil then nil else u150.onRemove,
                if u150 == nil then nil else u150.onEdit ~= nil,
                if u150 == nil then nil else u150.onSteer,
                if u150 == nil then nil else u150.onMove,
                if u150 == nil then nil else u150.isEditDisabled,
            }
        )
    end

    if FFlagBuildExperienceInGameShellComposer then
        local u266 = #u104.composerImages + #u104.composerResourceAttachments
        local onComposerAttachmentCountChanged = a1.onComposerAttachmentCountChanged
        v6 = {u266, onComposerAttachmentCountChanged}

        React.useEffect(
            function() -- Line: 202; upvalues: onComposerAttachmentCountChanged (val), u266 (val)
                if onComposerAttachmentCountChanged ~= nil then
                    onComposerAttachmentCountChanged(u266)
                end
            end,
            v6
        )
    end

    v3 = nil

    if FFlagBuildExperienceModelPicker then
        v3 = useBuildModelSelection(universeId, a1.modelSelectionDraftId, a1.modelPicker, u104.modelSessionModels, u104.hasPreparedModelSession, u104.internalTesting)
    end

    if FFlagBuildExperienceMonetizationNativeUI then
        useBuildPromptDraft(universeId, a1.sessionId, u104.setPrefilledComposerText, u104.sendMessage, isOpen and not u12, if not FFlagBuildExperienceDeveloperProductContext then nil else u104, if not FFlagBuildChatAttachmentTelemetry then nil else if game.PlaceId ~= 0 then "in_game_sheet" else "app_shell_sheet")
    end

    v4 = useChatPlaytestFooter(u104, "ChatSheetPlaytestCta")

    if FFlagBuildExperienceInstanceSelection then
        local u394 = GetPlayButtonStore()
        local u398 = SignalsReact.useSignalState(u394.getPendingResourceAttachment)
        local useEffect_3 = React.useEffect
        v8 = {
            u398,
            u104.addComposerResourceAttachment,
            u104.findComposerResourceAttachmentIndexByUri,
        }

        useEffect_3(
            function()
                -- Line: 238
                -- upvalues: u398 (val), chatTypes (upval), u104 (val), FFlagBuildChatAttachmentTelemetry (upval)
                -- upvalues: u394 (val)
                if u398 == nil then
                    return
                end

                if u104.findComposerResourceAttachmentIndexByUri((chatTypes.getResourceAttachmentUri(u398)))
                    == nil then
                    if not FFlagBuildChatAttachmentTelemetry then
                        u104.addComposerResourceAttachment(u398)
                    else
                        u104.addComposerResourceAttachment(u398, if game.PlaceId ~= 0 then "in_game_sheet" else "app_shell_sheet")
                    end
                end

                u394.setPendingResourceAttachment(nil)
            end,
            v8
        )
    end

    if FFlagBuildExperienceInGameCaptureToChat then
        local u411 = React.useRef(nil)
        local useEffect_4 = React.useEffect
        v7 = {
            a1.captureToAttach,
            a1.onCaptureAttached,
            u104.composerImages,
            u104.setComposerImages,
        }

        useEffect_4(
            function()
                -- Line: 265
                -- upvalues: a1 (val), u411 (val), u104 (val), getRemainingImageAttachments (upval)
                -- upvalues: FFlagBuildChatAttachmentTelemetry (upval)
                if a1.captureToAttach ~= nil and u411.current ~= a1.captureToAttach then
                    u411.current = a1.captureToAttach
                    local v1 = table.clone(u104.composerImages)

                    if getRemainingImageAttachments(v1) == 0 then
                        table.remove(v1, 1)
                    end

                    table.insert(
                        v1,
                        {capture = a1.captureToAttach}
                    )

                    if not FFlagBuildChatAttachmentTelemetry then
                        u104.setComposerImages(v1)
                    else
                        u104.setComposerImages(v1, if game.PlaceId ~= 0 then "in_game_sheet" else "app_shell_sheet")
                    end

                    if a1.onCaptureAttached ~= nil then
                        a1.onCaptureAttached()
                    end
                end
            end,
            v7
        )
    end

    v5 = noop

    if FFlagBuildExperienceAnalytics then
        local u432, u433 = React.useState(nil)
        local useCallback_2 = React.useCallback
        v9 = {u104.setComposerText}
        v5 = useCallback_2(
            function(a1) -- Line: 302; upvalues: u104 (val), u433 (val); types: a1: string
                u104.setComposerText(a1)
                u433(a1)
            end,
            v9
        )
        local useEffect_5 = React.useEffect
        v9 = {u432, u104.sendMessage, u104.setComposerText}

        useEffect_5(
            function() -- Line: 308; upvalues: u432 (val), u104 (val), u433 (val)
                if u432 == nil then
                    return
                end

                u104.setComposerText(u432)

                if u104.sendMessage() then
                    u433(nil)
                end
            end,
            v9
        )
    end

    v7 = {isOpen, u12, onClose}
    React.useEffect(
        function() -- Line: 324; upvalues: isOpen (val), u12 (val), onClose (val)
            if isOpen and u12 then
                onClose()
            end
        end,
        v7
    )

    local useEffect_7 = React.useEffect
    v7 = {u30, isOpen, universeId, a1.sessionId}

    useEffect_7(
        function() -- Line: 330; upvalues: isOpen (val), u30 (val), universeId (val), a1 (val)
            if not isOpen then
                u30.setActiveTarget(nil)
                return
            end

            u30.setActiveTarget({universeId = universeId, sessionId = a1.sessionId})

            return function() -- Line: 339; upvalues: u30 (upval)
                u30.setActiveTarget(nil)
            end
        end,
        v7
    )

    local showsOnlyComposer_2 = false

    if FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt then
        if not isOpen then
            showsOnlyComposer_2 = v12.showsOnlyComposer
        else
            local showsOnlyComposer

            if not v12.isOpen then
                showsOnlyComposer = v11

                if showsOnlyComposer then
                    showsOnlyComposer = false

                    if #u104.messages == 0 then
                        showsOnlyComposer = not u104.canStopAssistantResponse
                    end
                end
            else
                showsOnlyComposer = v12.showsOnlyComposer

                if showsOnlyComposer then
                    showsOnlyComposer = v11

                    if showsOnlyComposer then
                        showsOnlyComposer = false

                        if #u104.messages == 0 then
                            showsOnlyComposer = not u104.canStopAssistantResponse
                        end
                    end
                end
            end

            showsOnlyComposer_2 = showsOnlyComposer
        end

        if isOpen ~= v12.isOpen or showsOnlyComposer_2 ~= v12.showsOnlyComposer then
            v13({isOpen = isOpen, showsOnlyComposer = showsOnlyComposer_2})
        end
    end

    v6 = if not FFlagBuildExperienceModelPicker then
        nil
    else
        useChatSheetFundingRecovery(u104, v3, universeId, placeId, a1.sessionId, isOpen)
    v7 = if not FFlagBuildExperienceFTUXLandingCard then nil else useIsNewBuildUser()
    v8 = if FFlagBuildExperienceComposerDictation then
        useDictationTelemetryGranularity(universeId, placeId, u104.currentSessionId or a1.sessionId)
    else
        if not FFlagBuildChatAttachmentTelemetry then
            nil
        else
            useDictationTelemetryGranularity(universeId, placeId, u104.currentSessionId or a1.sessionId)
    v9 = {}
    v9.dictationSurface = if FFlagBuildExperienceComposerDictation then
        if game.PlaceId ~= 0 then "in_game_sheet" else "app_shell_sheet"
    else
        if not FFlagBuildChatAttachmentTelemetry then
            nil
        else
            if game.PlaceId ~= 0 then "in_game_sheet" else "app_shell_sheet"
    v9.getDictationTelemetryGranularity = v8
    v9.isOpen = isOpen
    v9.creatorCreditRecovery = v6
    v9.onClose = onClose
    v9.snapPoints = a1.snapPoints
    v9.defaultSnapPointIndex = a1.defaultSnapPointIndex
    v9.showsOnlyComposer = if not FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt then
        nil
    else
        showsOnlyComposer_2
    v9.messages = u104.messages
    v9.localToolActions = u104.localToolActions
    v9.answerForm = u104.answerForm
    v9.onSubmitAnswerText = u104.submitAnswerText
    v9.clockBinding = u104.clockBinding
    v9.onPlaytest = v4.onPlaytest
    v9.isPlaytestLoading = v4.isPlaytestLoading
    v9.isHistoryLoading = u104.isHistoryLoading or v17
    v9.isNewBuildUser = v7
    v9.scrollingFrameRef = u104.setScrollingFrame
    v9.anchorScrollToInstance = u104.anchorScrollToInstance
    v9.modelPicker = v3
    v9.composerText = u104.composerText
    v9.composerErrorText = u104.composerErrorText
    v9.onComposerChanged = u104.setComposerText
    v9.composerImages = u104.composerImages
    v9.onComposerImagesChanged = u104.setComposerImages
    v9.onRetryComposerImage = u104.retryComposerImage
    v9.composerResourceAttachments = u104.composerResourceAttachments
    v9.onAddComposerPastedText = if not FFlagBuildChatPasteAsAttachment then
        nil
    else
        u104.addComposerPastedText
    v9.onAddComposerPickedTextFiles = if not FFlagBuildChatAttachTextFiles then
        nil
    else
        u104.addComposerPickedTextFiles
    v9.onAddComposerPickedImages = if not FFlagBuildChatAttachPhotos then
        nil
    else
        u104.addComposerPickedImages
    v9.onRemoveComposerResourceAttachment = u104.removeComposerResourceAttachmentAtIndex
    v9.isComposerSendBlocked = u104.isComposerSendBlocked
    v9.textBoxRef = u104.textBoxRef
    v9.isAssistantResponding = u104.isAssistantResponding
    v9.canStopAssistantResponse = u104.canStopAssistantResponse
    v9.canSendWhileResponding = u104.canSendWhileResponding
    v9.isChatReadOnly = v16
    v9.chatPermissions = v15
    local onSend_2 = if u150 == nil then u104.sendMessage else u150.onSend
    v9.onSend = onSend_2
    v9.onStop = u104.stopAssistantResponse
    v9.promptQueue = u150
    v9.onOpenChat = v5
    v9.topBarPillMenuTarget = a1.topBarPillMenuTarget
    v9.onComposerSelectionActivated = a1.onComposerSelectionActivated
    v9.onComposerCaptureActivated = a1.onComposerCaptureActivated

    return v9
end