-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.useLibraryChatSheetViewModel
-- Decompile time: 14.31 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useChatPlaytestFooter = require(BuildExperience.Chat.useChatPlaytestFooter)
local useChatSessionCore = require(BuildExperience.Chat.useChatSessionCore)
local useDictationTelemetryGranularity = require(BuildExperience.Components.Chat.useDictationTelemetryGranularity)
local FFlagBuildExperienceComposerDictation = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local FFlagBuildChatAttachPhotos = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FFlagBuildChatAttachTextFiles = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildLibraryAttachPhotosAndFiles = require(BuildExperience.Flags.FFlagBuildLibraryAttachPhotosAndFiles)

require(BuildExperience.Components.ChatSheet.ChatSheetView)
require(BuildExperience.Components.ChatSheet.useChatSheetViewModel)

local GetAssistantBuildStore = require(BuildExperience.Stores.GetAssistantBuildStore)
local GetCreatorAgentResumeStore = require(BuildExperience.Stores.GetCreatorAgentResumeStore)
local GetLibraryStore = require(BuildExperience.Stores.GetLibraryStore)
local getCurrentExperienceProject = require(BuildExperience.utils.getCurrentExperienceProject)
local useLibraryChatComposer = require(script.Parent.useLibraryChatComposer)
local FFlagBuildExperiencePromptQueue = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)

require(BuildExperience.PromptQueue.PromptQueueUiTypes)

local chatTypes = require(BuildExperience.Chat.chatTypes)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local useGamePermissions = require(BuildExperience.useGamePermissions)
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local useBuildModelSelection = require(BuildExperience.Chat.useBuildModelSelection)

require(BuildExperience.Components.ModelPicker.ModelPickerTypes)

local useChatSheetFundingRecovery = require(BuildExperience.Components.ChatSheet.useChatSheetFundingRecovery)
local usePromptQueue = if not FFlagBuildExperiencePromptQueue then
    nil
else
    require(BuildExperience.PromptQueue.usePromptQueue)

local function noop() -- Line: 38
end

return function(a1)
    -- Line: 40
    -- upvalues: noop (val), SignalsReact (val), GetAssistantBuildStore (val), GetCreatorAgentResumeStore (val)
    -- upvalues: getCurrentExperienceProject (val), FFlagBuildCheckGamePermissions (val), useGamePermissions (val)
    -- upvalues: useChatSessionCore (val), GetLibraryStore (val), FFlagBuildExperiencePromptQueue (val)
    -- upvalues: usePromptQueue (val), useChatPlaytestFooter (val), FFlagBuildExperienceModelPicker (val)
    -- upvalues: useBuildModelSelection (val), useLibraryChatComposer (val), React (val), chatTypes (val)
    -- upvalues: useChatSheetFundingRecovery (val), FFlagBuildExperienceComposerDictation (val)
    -- upvalues: FFlagBuildChatAttachmentTelemetry (val), useDictationTelemetryGranularity (val), Foundation (val)
    -- upvalues: FFlagBuildLibraryAttachPhotosAndFiles (val), FFlagBuildChatAttachTextFiles (val)
    -- upvalues: FFlagBuildChatAttachPhotos (val)
    local v1, v2, v3
    local onClose = a1.onClose

    if not onClose then
        onClose = noop
    end

    local isOpen = if a1.isOpen ~= nil then a1.isOpen else true
    local u12 = SignalsReact.useSignalState(GetAssistantBuildStore().getIsDisabled)
    local u14 = GetCreatorAgentResumeStore()
    local v4 = getCurrentExperienceProject()
    local universeId = a1.universeId

    if not universeId then
        universeId = v4.universeId
    end

    local v5 = nil
    local v6 = false
    local v7 = false

    if FFlagBuildCheckGamePermissions then
        v1, v2 = useGamePermissions({universeId = universeId})
        v5 = v1
        v6 = not v1.canEditOnBuild
        v7 = v2
    end

    v2 = {autoFocusComposer = false, isLibraryChat = true, universeId = universeId}
    local placeId = a1.placeId or v4.placeId
    v2.placeId = placeId
    v2.sessionId = a1.sessionId
    v2.hydrateHistoryWhen = isOpen
    v2.sendMessageWhen = not v6
    v2.onPromptFailure = GetLibraryStore().reportPromptFailure
    v2.enablesPromptQueue = if not FFlagBuildExperiencePromptQueue then nil else true
    v1 = useChatSessionCore(v2)
    local u78 = nil

    if FFlagBuildExperiencePromptQueue then
        v3 = (GetLibraryStore()).useIsOpen()
        u78 = usePromptQueue(
            v1,
            {universeId = universeId, isVisible = isOpen or v3}
        )
    end

    v3 = useChatPlaytestFooter(v1, "ChatSheetPlaytestCta")
    local v8 = nil

    if FFlagBuildExperienceModelPicker then
        v8 = useBuildModelSelection(universeId, a1.modelSelectionDraftId, a1.modelPicker, v1.modelSessionModels, v1.hasPreparedModelSession, v1.internalTesting)
    end

    local v9 = useLibraryChatComposer(v1, isOpen, v6, v8, u78)
    local v10 = {isOpen, u12, onClose}

    React.useEffect(
        function() -- Line: 92; upvalues: isOpen (val), u12 (val), onClose (val)
            if isOpen and u12 then
                onClose()
            end
        end,
        v10
    )

    local useEffect_2 = React.useEffect
    v10 = {u14, isOpen, universeId, a1.sessionId}

    useEffect_2(
        function() -- Line: 98; upvalues: isOpen (val), u14 (val), universeId (val), a1 (val)
            if not isOpen then
                u14.setActiveTarget(nil)
                return
            end

            u14.setActiveTarget({universeId = universeId, sessionId = a1.sessionId})

            return function() -- Line: 107; upvalues: u14 (upval)
                u14.setActiveTarget(nil)
            end
        end,
        v10
    )

    local composerResourceAttachments = v1.composerResourceAttachments
    local removeComposerResourceAttachmentAtIndex = v1.removeComposerResourceAttachmentAtIndex
    local v11 = {composerResourceAttachments, removeComposerResourceAttachmentAtIndex}
    v10 = React.useCallback(
        function(a1)
            -- Line: 114
            -- upvalues: composerResourceAttachments (val), removeComposerResourceAttachmentAtIndex (val)
            -- upvalues: GetLibraryStore (upval), chatTypes (upval)
            -- types: a1: number
            local v1 = composerResourceAttachments[a1]
            removeComposerResourceAttachmentAtIndex(a1)

            if v1 ~= nil then
                (GetLibraryStore()).reportChipEvent(
                    "Removed",
                    {chatTypes.getResourceAttachmentUri(v1)}
                )
            end
        end,
        v11
    )
    local v12 = {composerResourceAttachments}
    local v13 = React.useCallback(
        function(a1)
            -- Line: 121
            -- upvalues: composerResourceAttachments (val), GetLibraryStore (upval), chatTypes (upval)
            -- types: a1: number
            local v1 = composerResourceAttachments[a1]

            if v1 ~= nil then
                (GetLibraryStore()).reportChipEvent(
                    "Activated",
                    {chatTypes.getResourceAttachmentUri(v1)}
                )
            end
        end,
        v12
    )
    local onSend = if u78 == nil then v1.sendMessage else u78.onSend
    local v14 = {composerResourceAttachments, onSend, u78}
    v12 = React.useCallback(
        function(a1)
            -- Line: 130
            -- upvalues: composerResourceAttachments (val), chatTypes (upval), onSend (val), u78 (ref)
            -- upvalues: GetLibraryStore (upval)
            -- types: a1: function?
            local v1 = {}

            for i, j in composerResourceAttachments do
                table.insert(v1, (chatTypes.getResourceAttachmentUri(j)))
            end

            local v2 = onSend(a1)
            local v3 = false

            if u78 ~= nil then
                v3 = false

                if u78.wasLastSendQueued ~= nil then
                    v3 = u78.wasLastSendQueued()
                end
            end

            if v2 and not v3 and #v1 > 0 then
                GetLibraryStore().reportChipEvent("Sent", v1)
            end

            return v2
        end,
        v14
    )
    local v15 = if not FFlagBuildExperienceModelPicker then
        nil
    else
        useChatSheetFundingRecovery(v1, v8, universeId, a1.placeId or v4.placeId, a1.sessionId, isOpen)
    local v16 = {
        dictationSurface = if FFlagBuildExperienceComposerDictation then
            "library_sheet"
        else
            if not FFlagBuildChatAttachmentTelemetry then nil else "library_sheet",
        getDictationTelemetryGranularity = if FFlagBuildExperienceComposerDictation then
            useDictationTelemetryGranularity(universeId, a1.placeId or v4.placeId, v1.currentSessionId or a1.sessionId)
        else
            if not FFlagBuildChatAttachmentTelemetry then
                nil
            else
                useDictationTelemetryGranularity(universeId, a1.placeId or v4.placeId, v1.currentSessionId or a1.sessionId),
        isOpen = isOpen,
        creatorCreditRecovery = v15,
        onClose = onClose,
        sheetComponent = Foundation.Sheet,
        snapPoints = a1.snapPoints,
        defaultSnapPointIndex = a1.defaultSnapPointIndex,
        messages = v1.messages,
        localToolActions = v1.localToolActions,
        answerForm = v1.answerForm,
        onSubmitAnswerText = v1.submitAnswerText,
        clockBinding = v1.clockBinding,
        onPlaytest = v3.onPlaytest,
        isPlaytestLoading = v3.isPlaytestLoading,
        isHistoryLoading = v1.isHistoryLoading or v7,
        scrollingFrameRef = v1.setScrollingFrame,
        anchorScrollToInstance = v1.anchorScrollToInstance,
        modelPicker = v8,
        composerText = v1.composerText,
        composerErrorText = v1.composerErrorText,
        onComposerChanged = v1.setComposerText,
        composerImages = v1.composerImages,
        onComposerImagesChanged = v1.setComposerImages,
        onRetryComposerImage = v1.retryComposerImage,
        composerResourceAttachments = v1.composerResourceAttachments,
    }
    v16.onAddComposerPickedTextFiles = if not FFlagBuildLibraryAttachPhotosAndFiles then
        nil
    else
        if not FFlagBuildChatAttachTextFiles then nil else v1.addComposerPickedTextFiles
    v16.onAddComposerPickedImages = if not FFlagBuildLibraryAttachPhotosAndFiles then
        nil
    else
        if not FFlagBuildChatAttachPhotos then nil else v1.addComposerPickedImages
    v16.onRemoveComposerResourceAttachment = v10
    v16.onActivateComposerResourceAttachment = v13
    v16.isComposerSendBlocked = v9
    v16.tracksExternalComposerText = true
    v16.textBoxRef = v1.textBoxRef
    v16.isAssistantResponding = v1.isAssistantResponding
    v16.canStopAssistantResponse = v1.canStopAssistantResponse
    v16.canSendWhileResponding = v1.canSendWhileResponding
    v16.promptQueue = u78
    v16.allowsComposerTypingWhileResponding = true
    v16.isChatReadOnly = v6
    v16.chatPermissions = v5
    v16.reservesHandleSpace = true
    v16.onSend = v12
    v16.onStop = v1.stopAssistantResponse
    v16.onOpenChat = noop

    return v16
end