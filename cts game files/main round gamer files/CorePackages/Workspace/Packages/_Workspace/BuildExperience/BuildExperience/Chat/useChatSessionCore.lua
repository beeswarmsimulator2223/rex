-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.useChatSessionCore
-- Decompile time: 663.15 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildChatPasteAsAttachment = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachTextFiles = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildChatLimitAndroidComposerText = require(BuildExperience.Flags.FFlagBuildChatLimitAndroidComposerText)
local FFlagBuildChatAttachPhotos = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local FFlagBuildChatPasteDetectedTelemetry = require(BuildExperience.Flags.FFlagBuildChatPasteDetectedTelemetry)
local FIntBuildChatPasteDetectedMinCharacters = require(BuildExperience.Flags.FIntBuildChatPasteDetectedMinCharacters)
local FFlagBuildChatPromptAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatPromptAttachmentTelemetry)
local FFlagBuildChatCaptureUploadConsistency = require(BuildExperience.Flags.FFlagBuildChatCaptureUploadConsistency)
local FFlagBuildChatKeepSentImagePreviews = require(BuildExperience.Flags.FFlagBuildChatKeepSentImagePreviews)
local FIntBuildChatPhotoMaxFileBytes = require(BuildExperience.Flags.FIntBuildChatPhotoMaxFileBytes)
local FFlagBuildExperienceChatOpenId = require(BuildExperience.Flags.FFlagBuildExperienceChatOpenId)
local FFlagBuildExperiencePaywallBlockTelemetry = require(BuildExperience.Flags.FFlagBuildExperiencePaywallBlockTelemetry)
local FFlagBuildExperiencePromptIsInExperienceTelemetry = require(BuildExperience.Flags.FFlagBuildExperiencePromptIsInExperienceTelemetry)
local EngineFeature = game:GetEngineFeature("BuildAppStorageKey")
local FFlagBuildExperiencePrefillSkipsDraftPersist = require(BuildExperience.Flags.FFlagBuildExperiencePrefillSkipsDraftPersist)
local MessageBusService = game:GetService("MessageBusService")
local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local UniverseConfiguration = require(Parent.DataHydration.UniverseConfiguration)
local UniverseCreate = require(Parent.DataHydration.UniverseCreate)
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceChatAccordionScrollAnchor = require(BuildExperience.Flags.FFlagBuildExperienceChatAccordionScrollAnchor)
local FFlagBuildAdUpsell = require(BuildExperience.Flags.FFlagBuildAdUpsell)
local FFlagBuildExperienceLibrary = SharedFlags.FFlagBuildExperienceLibrary
local FFlagBuildExperiencePromptFailureTelemetry = SharedFlags.FFlagBuildExperiencePromptFailureTelemetry
local FFlagBuildExperiencePromptQueue = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)
local FFlagBuildExperienceNewGameChatDraft = require(BuildExperience.Flags.FFlagBuildExperienceNewGameChatDraft)
local FFlagBuildExperienceRestoreStoppedPrompt = require(BuildExperience.Flags.FFlagBuildExperienceRestoreStoppedPrompt)
local FFlagBuildExperienceResumeAfterStop = require(BuildExperience.Flags.FFlagBuildExperienceResumeAfterStop)
local FFlagBuildExperienceOpenTurnResume = require(BuildExperience.Flags.FFlagBuildExperienceOpenTurnResume)
local chatConstants = require(script.Parent.chatConstants)
local chatTypes = require(script.Parent.chatTypes)
local pastedTextAttachment = require(script.Parent.pastedTextAttachment)
local pickedImageAttachment = require(script.Parent.pickedImageAttachment)
local pickedTextFileAttachment = require(script.Parent.pickedTextFileAttachment)
local getRemainingImageAttachments = require(script.Parent.getRemainingImageAttachments)
local useAttachmentLoadErrorText = require(script.Parent.useAttachmentLoadErrorText)
local getRemainingResourceAttachments = require(script.Parent.getRemainingResourceAttachments)
local getPasteOutcome = require(script.Parent.getPasteOutcome)
local getPhotoAttachmentFlow = require(BuildExperience.FilePicker.getPhotoAttachmentFlow)
local readTextFileAsync = require(BuildExperience.FilePicker.readTextFileAsync)
local startPickedImageUpload = require(BuildExperience.FilePicker.startPickedImageUpload)
local creatorAgentChat = require(script.Parent.creatorAgentChat)

require(script.Parent.ftuxChipSelection)

local FFlagSendTemplateContextWithPrompt = require(BuildExperience.Flags.FFlagSendTemplateContextWithPrompt)
local getNewGameChatDraftKey = require(script.Parent.getNewGameChatDraftKey)
local limitComposerText = require(script.Parent.limitComposerText)
local parseSessionStream = require(script.Parent.parseSessionStream)
local cancelledTurnResume = require(script.Parent.cancelledTurnResume)
local hasPendingLocalToolResponse = require(script.Parent.hasPendingLocalToolResponse)

require(BuildExperience.PromptQueue.PromptQueueSenderTypes)

local FFlagBuildExperienceInGameShellComposer = SharedFlags.FFlagBuildExperienceInGameShellComposer
local getActiveAnswerForm = require(script.Parent.getActiveAnswerForm)
local sessionPromptMessageFilter = require(script.Parent.sessionPromptMessageFilter)
local useAgentRollbackRequest = require(script.Parent.useAgentRollbackRequest)
local useChatScroll = require(script.Parent.useChatScroll)
local buildAgentRollbackPrompt = require(BuildExperience.utils.buildAgentRollbackPrompt)
local beginBuildModelSend = require(script.Parent.beginBuildModelSend)
local useBuildModelSession = require(script.Parent.useBuildModelSession)

require(BuildExperience.Components.ModelPicker.ModelPickerTypes)

local GetBuildCreatorCreditRefreshStore = require(BuildExperience.Stores.GetBuildCreatorCreditRefreshStore)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local CreatorCredit = require(Parent.DataHydration.CreatorCredit)
local GetBuildModelSelectionStore = require(BuildExperience.Stores.GetBuildModelSelectionStore)
local GetAgentRollbackRequestStore = require(BuildExperience.Stores.GetAgentRollbackRequestStore)
local GetPlaytestLoadingStore = require(Parent.BuildExperiencePlaytestLaunch.GetPlaytestLoadingStore)

require(Parent.BuildExperiencePlaytestLaunch.createPlaytestLoadingStore)

local getDefaultTemplatePlaceId = require(BuildExperience.utils.getDefaultTemplatePlaceId)
local launchPlaytestWithLoadingState = require(Parent.BuildExperiencePlaytestLaunch.launchPlaytestWithLoadingState)
local u327 = CreatorAgentChat.experimentOverride.isEnabled()
local useBuildInternalTesting = if not FFlagBuildExperienceModelPicker then
    nil
else
    if not u327 then nil else require(script.Parent.useBuildInternalTesting)
local BuildAppStorage = if not EngineFeature then
    nil
else
    require(BuildExperience.Storage.BuildAppStorage)
local uploadCaptureAsync = require(BuildExperience.utils.uploadCaptureAsync)
local debug = CreatorAgentChat.debug
local RequestFailureKind = CreatorAgentChat.RequestFailureKind
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local attachmentTelemetry = require(BuildExperience.Telemetry.attachmentTelemetry)
local getAttachmentEventParameters = require(BuildExperience.Telemetry.getAttachmentEventParameters)
local useChatSessionTelemetryGranularity = require(BuildExperience.Telemetry.useChatSessionTelemetryGranularity)
local getPromptStartParameters = require(BuildExperience.Telemetry.getPromptStartParameters)
local reportPickedImageUploadFinished = require(BuildExperience.Telemetry.reportPickedImageUploadFinished)
local u382 = Signals.createSignal(false)

local function noopSetAgentSpecVersion(a1) -- Line: 107; types: a1: string?
end

local u385 = {
    [CreatorAgentChat.ErrorCodes.OutOfCredits] = true,
    [CreatorAgentChat.ErrorCodes.InsufficientFunds] = true,
    [CreatorAgentChat.ErrorCodes.Forbidden] = true,
    [CreatorAgentChat.ErrorCodes.PayloadTooLarge] = true,
    [CreatorAgentChat.ErrorCodes.InvalidParams] = true,
}
local u403 = Signals.createSignal(nil)
local u404 = {}

local function ignoreHasComposerText(a1) -- Line: 324; types: a1: boolean
end

local function ignoreSentImages(a1) -- Line: 327; types: a1: table
end

local function buildPromptBlocks(a1, a2, a3)
    -- Line: 330
    -- upvalues: FFlagBuildChatPromptAttachmentTelemetry (val), FFlagBuildChatAttachPhotos (val)
    -- types: a1: string, a2: table, a3: table
    local uri
    local v1 = {}

    if a1 ~= "" then
        table.insert(
            v1,
            {type = "text", text = a1}
        )
    end

    for i, j in a3 do
        if j.type ~= "resource_link" then
            table.insert(
                v1,
                {
                    type = j.type,
                    resource = {
                        uri = j.resource.uri,
                        text = j.resource.text,
                        mimeType = j.resource.mimeType,
                    },
                }
            )
        else
            table.insert(
                v1,
                {
                    type = j.type,
                    uri = j.uri,
                    name = j.name,
                    mimeType = j.mimeType,
                }
            )
        end
    end

    local v2 = {}
    local v3 = nil
    local v4 = nil

    for k, n in a2, v3, v4 do
        uri = n.uri
        table.insert(
            v1,
            {type = "image", uri = uri}
        )

        table.insert(
            v2,
            {
                uploadStatus = "uploaded",
                capture = n.capture,
                attachmentId = if not FFlagBuildChatPromptAttachmentTelemetry then nil else n.id or n.attachmentId,
                uri = uri,
                previewContent = if not FFlagBuildChatAttachPhotos then nil else n.previewContent,
                aspectRatio = if not FFlagBuildChatAttachPhotos then nil else n.aspectRatio,
            }
        )
    end

    return v1, v2
end

local MessageId = MessageBusService:GetMessageId("Game", "onGameLeave")
local u436 = Signals.createSignal({
    submittedToolCallIds = {},
    askUserByToolCallId = {},
    planByToolCallId = {},
    devProductByToolCallId = {},
})
local u439 = Signals.createSignal({
    onAnswerSelectedByToolCallId = {},
    onAnswerConfirmedByToolCallId = {},
    onAnswerBackByToolCallId = {},
    onPlanAcceptedByToolCallId = {},
    onDevProductApprovedByToolCallId = {},
    onDevProductRejectedByToolCallId = {},
})
local u442 = Signals.createSignal(nil)
local u446 = Signals.createSignal({events = {}})

local function sessionOwnerMatches(a1, a2, a3) -- Line: 400; types: a1: table?, a3: string?
    if a1 ~= nil and a1.session == a2 then
        if a3 ~= nil and a3 ~= "" then
            local v1 = true

            if a1.sessionId ~= a3 then
                v1 = false

                if a1.sessionId == nil then
                    v1 = a1.session.getCasSessionId() == a3
                end
            end

            return v1
        end

        return true
    end

    return false
end

local function isEvolvingAdUpsellScope(a1, a2, a3) -- Line: 410; types: a1: table, a2: number?, a3: string?
    local v1 = true

    if a1.universeId ~= nil then
        v1 = true

        if a2 ~= nil then
            v1 = a1.universeId == a2
        end
    end

    local v2 = true

    if a1.sessionId ~= nil then
        v2 = true

        if a3 ~= nil then
            v2 = a1.sessionId == a3
        end
    end

    return v1 and v2
end

local function getCompletedTurnSequenceId(a1) -- Line: 425
    if a1.kind == "assistant_turn"
        and a1.isDone
        and a1.isOptimisticallyCancelled ~= true
        and a1.turnState ~= nil then
        return a1.endSequenceId or a1.startSequenceId
    end

    return nil
end

local function getTurnId(a1) -- Line: 437
    local turnFeedbackIds = a1.turnFeedbackIds

    if turnFeedbackIds ~= nil and typeof(turnFeedbackIds) ~= "function" then
        return turnFeedbackIds.turnId
    end

    return nil
end

local function noteLiveAdUpsellTurns(a1, a2) -- Line: 445; types: a1: table, a2: table
    local historyWatermarkSequenceId, turnFeedbackIds, turnId, v1, v2
    local v3 = nil
    local v4 = nil
    local v5 = a1

    for i, j in a2, v3, v4 do
        if j.kind == "assistant_turn" and j.startSequenceId ~= nil then
            turnFeedbackIds = j.turnFeedbackIds
            turnId = if turnFeedbackIds == nil then
                nil
            else
                if typeof(turnFeedbackIds) ~= "function" then turnFeedbackIds.turnId else nil
            v2 = false

            if turnId ~= nil then
                v2 = v5.liveTurnIds[turnId] == true
            end

            historyWatermarkSequenceId = v5.historyWatermarkSequenceId
            v1 = not j.isDone

            if v1 then
                v1 = false

                if historyWatermarkSequenceId ~= nil then
                    v1 = historyWatermarkSequenceId < j.startSequenceId
                end
            end

            if v2 or v1 then
                v5.liveTurnStartSequenceIds[j.startSequenceId] = true
            end
        end
    end
end

local function trimMessage(a1) -- Line: 462; types: a1: string
    return string.gsub(a1, "^%s*(.-)%s*$", "%1")
end

local function scheduleComposerAutoFocus(a1, a2) -- Line: 466; types: a1: table, a2: function
    local tryFocus
    local u2 = 8

    function tryFocus() -- Line: 468; upvalues: a2 (val), a1 (val), u2 (ref), tryFocus (val)
        if a2() then
            return
        end

        local current = a1.current

        if current then
            current.focus()
            return
        end

        u2 = u2 - 1

        if u2 > 0 then
            task.delay(0, tryFocus)
        end
    end

    task.defer(tryFocus)
end

local function getResumeSessionKey(a1) -- Line: 485
    local v1 = a1.getCasSessionId()

    if typeof(v1) == "string" and v1 ~= "" then
        return v1
    end

    local universeId = a1.universeId
    local placeId = a1.placeId

    if universeId ~= nil and placeId ~= nil then
        return (("%*:%*"):format(universeId, placeId))
    end

    return nil
end

local function getLiveAssistantMessage(a1, a2, a3, a4, a5) -- Line: 498; types: a2: boolean?, a4: table?, a5: string?
    local v1 = false

    if a2 == true then
        v1 = false

        if a3 == nil then
            v1 = a4 ~= nil
        end
    end

    if a1 == nil and not v1 then
        return nil
    end

    return {setupErrorText = a5}
end

return function(a1)
    -- Line: 513
    -- upvalues: FFlagBuildExperienceModelPicker (val), React (val), GetBuildCreatorCreditRefreshStore (val)
    -- upvalues: LocalizationRoactContext (val), LocalizationStrings (val), SignalsReact (val), LocalUserIdStore (val)
    -- upvalues: FFlagBuildExperiencePromptQueue (val), FFlagBuildExperienceLibrary (val)
    -- upvalues: FFlagSendTemplateContextWithPrompt (val), FFlagBuildAdUpsell (val), CreatorAgentChat (val)
    -- upvalues: GetAgentRollbackRequestStore (val), useBuildModelSession (val), u446 (val), Signals (val), u403 (val)
    -- upvalues: noopSetAgentSpecVersion (val), u327 (val), useBuildInternalTesting (val), ignoreSentImages (val)
    -- upvalues: FFlagBuildChatKeepSentImagePreviews (val), u436 (val), u439 (val), u442 (val), parseSessionStream (val)
    -- upvalues: sessionPromptMessageFilter (val), u382 (val), FFlagBuildExperienceOpenTurnResume (val)
    -- upvalues: hasPendingLocalToolResponse (val), noteLiveAdUpsellTurns (val), ignoreHasComposerText (val)
    -- upvalues: FFlagBuildExperienceInGameShellComposer (val), FFlagBuildExperiencePrefillSkipsDraftPersist (val)
    -- upvalues: EngineFeature (val), FFlagBuildExperienceNewGameChatDraft (val)
    -- upvalues: FFlagBuildExperienceRestoreStoppedPrompt (val), ReactUtils (val), useChatScroll (val)
    -- upvalues: GetPlaytestLoadingStore (val), MessageBusService (val), MessageId (val), BuildAppStorage (val)
    -- upvalues: FFlagBuildChatLimitAndroidComposerText (val), limitComposerText (val)
    -- upvalues: AppLifecycleObserverService (val), getNewGameChatDraftKey (val), FFlagBuildChatAttachTextFiles (val)
    -- upvalues: chatTypes (val), FFlagBuildChatAttachmentTelemetry (val), useChatSessionTelemetryGranularity (val)
    -- upvalues: attachmentTelemetry (val), FFlagBuildChatPasteAsAttachment (val), pastedTextAttachment (val)
    -- upvalues: FFlagBuildChatPasteDetectedTelemetry (val), getPasteOutcome (val)
    -- upvalues: FIntBuildChatPasteDetectedMinCharacters (val), getRemainingResourceAttachments (val)
    -- upvalues: readTextFileAsync (val), pickedTextFileAttachment (val), FFlagBuildChatAttachPhotos (val)
    -- upvalues: reportPickedImageUploadFinished (val), pickedImageAttachment (val)
    -- upvalues: FFlagBuildChatCaptureUploadConsistency (val), uploadCaptureAsync (val), chatConstants (val)
    -- upvalues: getPhotoAttachmentFlow (val), getRemainingImageAttachments (val), startPickedImageUpload (val)
    -- upvalues: getAttachmentEventParameters (val), FIntBuildChatPhotoMaxFileBytes (val)
    -- upvalues: useAttachmentLoadErrorText (val), creatorAgentChat (val), FFlagBuildExperienceResumeAfterStop (val)
    -- upvalues: cancelledTurnResume (val), FFlagBuildChatPromptAttachmentTelemetry (val), beginBuildModelSend (val)
    -- upvalues: CreatorCredit (val), FFlagBuildExperiencePaywallBlockTelemetry (val)
    -- upvalues: FFlagBuildExperienceChatOpenId (val), sendBuildExperienceEvent (val), getPromptStartParameters (val)
    -- upvalues: FFlagBuildExperiencePromptIsInExperienceTelemetry (val), buildAgentRollbackPrompt (val)
    -- upvalues: useAgentRollbackRequest (val), GetBuildModelSelectionStore (val), UniverseCreate (val)
    -- upvalues: getDefaultTemplatePlaceId (val), debug (val), FFlagBuildExperiencePromptFailureTelemetry (val)
    -- upvalues: UniverseConfiguration (val), RequestFailureKind (val), buildPromptBlocks (val), u404 (val), u385 (val)
    -- upvalues: launchPlaytestWithLoadingState (val), getActiveAnswerForm (val)
    -- upvalues: FFlagBuildExperienceChatAccordionScrollAnchor (val)
    -- types: a1: table
    local __real_registers = {}
    local activeTurnState, addComposerResourceAttachment, autoFocusComposer, beginComposerImageUpload,
        cancelRemovedPickedImageUploads, cancelRemovedTextFileLoads, current, current_2, events, focusComposerWhen,
        getQueuedSendBlocker, hasOpenTurn, hydrateHistoryWhen, loadComposerTextFile, messages,
        onPickedImageUploadUpdate, onPromptFailure, placeId, reportPickedImageUpload, retryComposerPickedImage,
        sendMessageWhen, sessionId, setComposerImages, u10, u1001, u1057, u1066, u1142, u121, u1253, u127, u1354,
        u1364, u1369, u1374, u1379, u1384, u1388, u1398, u1402, u1409, u1413, u143, u145, u1458, u1462, u1474, u1486,
        u1495, u1499, u15, u1503, u1508, u1512, u1517, u1521, u1530, u1534, u1599, u1604, u1620, u1628, u1639, u190,
        u20, u2112, u2123, u2137, u2154, u2167, u218, u2180, u2188, u219, u2210, u2248, u2387, u240, u2404, u247,
        u248, u249, u2508, u2559, u2570, u268, u2793, u28, u282, u302, u303, u314, u3269, u3292, u33, u353, u357,
        u358, u368, u38, u4072, u4113, u487, u508, u537, u538, u548, u5486, u549, u5492, u555, u5555, u560, u57, u592,
        u596, u597, u5976, u601, u605, u609, u618, u625, u626, u627, u63, u6540, u6547, u6563, u6650, u6656, u690,
        u702, u7135, u736, u752, u758, u819, u864, universeId, updateComposerImage, updateComposerPickedImage

    do
        local dispatch = 0

        while true do
            if dispatch < 184 then
                if dispatch < 92 then
                    if dispatch < 46 then
                        if dispatch < 23 then
                            if dispatch < 11 then
                                if dispatch < 5 then
                                    if dispatch < 2 then
                                        if dispatch < 1 then
                                            dispatch = if not FFlagBuildExperienceModelPicker then 2 else 1
                                        else
                                            React.useEffect(
                                                function()
                                                    -- Line: 515
                                                    -- upvalues: GetBuildCreatorCreditRefreshStore (upval)
                                                    return GetBuildCreatorCreditRefreshStore(false).acquire()
                                                end,
                                                {}
                                            )

                                            dispatch = 2
                                        end
                                    elseif dispatch < 3 then
                                        u10 = React.useContext(LocalizationRoactContext)
                                        u15 = u10:Format(LocalizationStrings.CHAT_CREATE_UNIVERSE_ERROR)
                                        u20 = u10:Format(LocalizationStrings.CHAT_CAPTURE_UPLOAD_ERROR)
                                        u28 = nil
                                        dispatch = if not FFlagBuildExperienceModelPicker then 4 else 3
                                    elseif dispatch < 4 then
                                        u28 = SignalsReact.useSignalState(LocalUserIdStore.getCurrentUserId)
                                        dispatch = 4
                                    else
                                        __real_registers[80], u33 = React.useState(nil)
                                        __real_registers[90], u38 = React.useState(nil)
                                        dispatch = if not FFlagBuildExperienceModelPicker then 8 else 5
                                    end
                                elseif dispatch < 8 then
                                    if dispatch < 6 then
                                        dispatch = if __real_registers[80] == nil then 8 else 6
                                    elseif dispatch < 7 then
                                        dispatch = if __real_registers[80].accountId == u28 then 8 else 7
                                    else
                                        __real_registers[107] = nil
                                        dispatch = 9
                                    end
                                elseif dispatch < 9 then
                                    __real_registers[107] = __real_registers[80]
                                    dispatch = 9
                                else
                                    dispatch = if dispatch < 10 then
                                        if not FFlagBuildExperienceModelPicker then 13 else 10
                                    else
                                        if __real_registers[90] == nil then 13 else 11
                                end
                            elseif dispatch < 17 then
                                if dispatch < 14 then
                                    if dispatch < 12 then
                                        dispatch = if __real_registers[90].accountId == u28 then
                                            13
                                        else
                                            12
                                    else
                                        __real_registers[1] = if dispatch < 13 then
                                            nil
                                        else
                                            __real_registers[90]
                                        dispatch = 14
                                    end
                                elseif dispatch < 15 then
                                    u57 = React.useRef(true)
                                    __real_registers[14] = {u57}
                                    u63 = React.useCallback(
                                        function() -- Line: 540; upvalues: u57 (val)
                                            return u57.current
                                        end,
                                        __real_registers[14]
                                    )
                                    current = false
                                    dispatch = if not FFlagBuildExperiencePromptQueue then 19 else 15
                                elseif dispatch < 16 then
                                    __real_registers[14] = React.useRef
                                    dispatch = if a1.enablesPromptQueue == true then 17 else 16
                                else
                                    __real_registers[23] = false
                                    dispatch = 18
                                end
                            elseif dispatch < 20 then
                                if dispatch < 18 then
                                    __real_registers[23] = true
                                    dispatch = 18
                                elseif dispatch < 19 then
                                    current = __real_registers[14](__real_registers[23]).current
                                    dispatch = 19
                                else
                                    placeId = a1.placeId
                                    universeId = a1.universeId
                                    sessionId = a1.sessionId
                                    dispatch = if __real_registers[107] == nil then 21 else 20
                                end
                            elseif dispatch < 21 then
                                placeId = __real_registers[107].placeId
                                universeId = __real_registers[107].universeId
                                sessionId = __real_registers[107].sessionId
                                dispatch = 21
                            else
                                dispatch = if dispatch < 22 then
                                    if sessionId == nil then 23 else 22
                                else
                                    if sessionId ~= "" then 27 else 23
                            end
                        elseif dispatch < 34 then
                            if dispatch < 28 then
                                if dispatch < 25 then
                                    dispatch = if dispatch < 24 then
                                        if __real_registers[1] == nil then 27 else 24
                                    else
                                        if __real_registers[1].universeId ~= universeId then 27 else 25
                                elseif dispatch < 26 then
                                    dispatch = if __real_registers[1].placeId ~= placeId then 27 else 26
                                elseif dispatch < 27 then
                                    sessionId = __real_registers[1].sessionId
                                    dispatch = 27
                                else
                                    dispatch = if a1.hydrateHistoryWhen ~= nil then 29 else 28
                                end
                            elseif dispatch < 31 then
                                if dispatch < 29 then
                                    hydrateHistoryWhen = true
                                    dispatch = 30
                                elseif dispatch < 30 then
                                    hydrateHistoryWhen = a1.hydrateHistoryWhen
                                    dispatch = 30
                                else
                                    dispatch = if a1.sendMessageWhen ~= nil then 32 else 31
                                end
                            elseif dispatch < 32 then
                                sendMessageWhen = true
                                dispatch = 33
                            elseif dispatch < 33 then
                                sendMessageWhen = a1.sendMessageWhen
                                dispatch = 33
                            else
                                u121 = FFlagBuildExperienceLibrary
                                dispatch = if not u121 then 37 else 34
                            end
                        elseif dispatch < 40 then
                            if dispatch < 37 then
                                if dispatch < 35 then
                                    dispatch = if a1.isLibraryChat == true then 36 else 35
                                else
                                    u121 = not (dispatch < 36)
                                    dispatch = 37
                                end
                            elseif dispatch < 38 then
                                dispatch = if not FFlagSendTemplateContextWithPrompt then 39 else 38
                            else
                                u127 = if dispatch < 39 then React.useRef(nil) else nil
                                dispatch = 40
                            end
                        elseif dispatch < 43 then
                            if dispatch < 41 then
                                __real_registers[59] = false
                                dispatch = if not FFlagBuildAdUpsell then 45 else 41
                            elseif dispatch < 42 then
                                __real_registers[60] = React.useRef
                                dispatch = if a1.trackAdUpsellTurns == true then 43 else 42
                            else
                                __real_registers[61] = false
                                dispatch = 44
                            end
                        elseif dispatch < 44 then
                            __real_registers[61] = true
                            dispatch = 44
                        elseif dispatch < 45 then
                            __real_registers[59] = __real_registers[60](__real_registers[61]).current
                            dispatch = 45
                        else
                            u143 = CreatorAgentChat.getCreatorAgentChatStore()
                            u145 = GetAgentRollbackRequestStore()
                            __real_registers[62] = {universeId, placeId, sessionId, u143, u28}
                            u190 = React.useMemo(
                                function()
                                    -- Line: 581
                                    -- upvalues: universeId (ref), u143 (val), placeId (ref), sessionId (ref)
                                    if universeId == nil then
                                        return nil
                                    end

                                    return u143.getSessionForProject(universeId, placeId, sessionId)
                                end,
                                __real_registers[62]
                            )
                            dispatch = if not FFlagSendTemplateContextWithPrompt then 47 else 46
                        end
                    elseif dispatch < 69 then
                        if dispatch < 57 then
                            if dispatch < 51 then
                                if dispatch < 48 then
                                    if dispatch < 47 then
                                        __real_registers[63] = {u190}
                                        React.useLayoutEffect(
                                            function() -- Line: 589; upvalues: u127 (val), u190 (val)
                                                local current = u127.current

                                                if current ~= nil and current.session ~= u190 then
                                                    u127.current = nil
                                                end
                                            end,
                                            __real_registers[63]
                                        )

                                        dispatch = 47
                                    else
                                        __real_registers[63] = {u190, sessionId}
                                        React.useLayoutEffect(
                                            function() -- Line: 597; upvalues: u190 (val), sessionId (ref)
                                                if u190 ~= nil and sessionId ~= nil and sessionId ~= "" then
                                                    u190.setCasSessionId(sessionId)
                                                end
                                            end,
                                            __real_registers[63]
                                        )

                                        u240 = nil
                                        u219 = nil
                                        __real_registers[63] = false
                                        u247 = nil
                                        dispatch = if not FFlagBuildExperienceModelPicker then 49 else 48
                                    end
                                elseif dispatch < 49 then
                                    u218 = React.useRef(true)
                                    u219 = u218
                                    __real_registers[66] = {u218}

                                    React.useLayoutEffect(
                                        function() -- Line: 614; upvalues: u218 (val)
                                            u218.current = true
                                            return function() -- Line: 616; upvalues: u218 (upval)
                                                u218.current = false
                                            end
                                        end,
                                        __real_registers[66]
                                    )

                                    __real_registers[64] = React.useMemo
                                    __real_registers[66] = {
                                        u28,
                                        a1.modelSelectionDraftId,
                                        a1.universeId,
                                        a1.placeId,
                                        a1.sessionId,
                                    }
                                    u240 = __real_registers[64](
                                        function() -- Line: 622
                                            return {pending = false, mounted = true}
                                        end,
                                        __real_registers[66]
                                    )
                                    __real_registers[64], __real_registers[65] = React.useState(false)
                                    __real_registers[63] = __real_registers[64]
                                    u247 = __real_registers[65]
                                    u248 = u240
                                    u249 = u247
                                    __real_registers[68] = {u248, u249}

                                    React.useLayoutEffect(
                                        function() -- Line: 632; upvalues: u248 (val), u249 (val)
                                            u248.mounted = true
                                            u249(false)

                                            return function() -- Line: 635; upvalues: u248 (upval)
                                                u248.mounted = false
                                            end
                                        end,
                                        __real_registers[68]
                                    )

                                    dispatch = 49
                                elseif dispatch < 50 then
                                    u268 = nil
                                    dispatch = if not FFlagBuildExperienceModelPicker then 51 else 50
                                else
                                    u268 = useBuildModelSession(universeId, a1.modelSelectionDraftId, u190)
                                    dispatch = 51
                                end
                            elseif dispatch < 54 then
                                if dispatch < 52 then
                                    __real_registers[66] = {u190}
                                    __real_registers[65] = SignalsReact.useSignalState(
                                        (React.useMemo(
                                            function()
                                                -- Line: 646
                                                -- upvalues: u190 (val), u446 (upval), Signals (upval)
                                                if u190 == nil then
                                                    return u446
                                                end

                                                return (Signals.createComputed(function(a1)
                                                    -- Line: 651
                                                    -- upvalues: u190 (upval)
                                                    return {session = u190, sessionId = u190.getCasSessionId(), events = u190.getMergedHistory(a1)}
                                                end))
                                            end,
                                            __real_registers[66]
                                        ))
                                    )
                                    dispatch = if u190 == nil then 53 else 52
                                else
                                    u282 = if dispatch < 53 then u190.getCasSessionId() else nil
                                    dispatch = 54
                                end
                            elseif dispatch < 55 then
                                __real_registers[67] = nil
                                u303 = nil
                                __real_registers[69] = nil
                                dispatch = if not FFlagBuildExperiencePromptQueue then 56 else 55
                            elseif dispatch < 56 then
                                __real_registers[72] = {u190}
                                __real_registers[67] = SignalsReact.useSignalState(
                                    (React.useMemo(
                                        function() -- Line: 667; upvalues: u190 (val), u403 (upval)
                                            if u190 == nil then
                                                return u403
                                            end

                                            return u190.getQueueCapability
                                        end,
                                        __real_registers[72]
                                    ))
                                )
                                u302 = React.useRef(nil)
                                u303 = u302
                                __real_registers[69] = React.useCallback(
                                    function(a1) -- Line: 679; upvalues: u302 (val); types: a1: function?
                                        u302.current = a1
                                    end,
                                    {}
                                )
                                dispatch = 56
                            else
                                __real_registers[70] = nil
                                __real_registers[71] = noopSetAgentSpecVersion
                                u353 = nil
                                u358 = nil
                                u314 = nil
                                dispatch = if not FFlagBuildExperienceModelPicker then 65 else 57
                            end
                        elseif dispatch < 63 then
                            if dispatch < 60 then
                                if dispatch < 58 then
                                    dispatch = if not u327 then 65 else 58
                                elseif dispatch < 59 then
                                    __real_registers[73] = useBuildInternalTesting
                                    dispatch = if u268 == nil then 60 else 59
                                else
                                    __real_registers[74] = u268.entry
                                    dispatch = 61
                                end
                            elseif dispatch < 61 then
                                __real_registers[74] = nil
                                dispatch = 61
                            elseif dispatch < 62 then
                                __real_registers[73], __real_registers[74] = __real_registers[73](__real_registers[74], u190, a1.sessionId)
                                u314 = __real_registers[73]
                                u353 = __real_registers[74]
                                dispatch = if u314 == nil then 63 else 62
                            else
                                __real_registers[70] = u314.previewHash
                                dispatch = 64
                            end
                        elseif dispatch < 66 then
                            if dispatch < 64 then
                                __real_registers[70] = nil
                                dispatch = 64
                            elseif dispatch < 65 then
                                __real_registers[71] = function(a1)
                                    -- Line: 693
                                    -- upvalues: u314 (ref)
                                    -- types: a1: string?
                                    if u314 ~= nil then
                                        u314.onSelect()
                                        u314.onSaveSpec(a1, u314.previewSpecName)
                                    end
                                end

                                dispatch = 69
                            else
                                dispatch = if not u327 then 69 else 66
                            end
                        elseif dispatch < 67 then
                            __real_registers[73] = React.useRef(nil)
                            dispatch = if __real_registers[73].current ~= nil then 68 else 67
                        elseif dispatch < 68 then
                            __real_registers[73].current = CreatorAgentChat.experimentOverride.createPendingKey()
                            dispatch = 68
                        else
                            current_2 = __real_registers[73].current
                            u353 = current_2
                            u357 = React.useRef(false)
                            u358 = u357
                            u368 = CreatorAgentChat.experimentOverride.getKey(u282) or current_2
                            __real_registers[77] = {u368}
                            __real_registers[70] = SignalsReact.useSignalState(
                                (React.useMemo(
                                    function() -- Line: 712; upvalues: CreatorAgentChat (upval), u368 (val)
                                        return CreatorAgentChat.experimentOverride.getStateSignal(u368)
                                    end,
                                    __real_registers[77]
                                ))
                            ).specVersion
                            __real_registers[79] = {u190, current_2}
                            __real_registers[71] = React.useCallback(
                                function(a1)
                                    -- Line: 723
                                    -- upvalues: u190 (val), CreatorAgentChat (upval), current_2 (val), u357 (val)
                                    -- types: a1: string?
                                    local v1 = if u190 == nil then nil else u190.getCasSessionId()
                                    local v2 = CreatorAgentChat.experimentOverride.getKey(v1)

                                    if v2 == nil then
                                        v2 = current_2
                                        u357.current = true

                                        if u190 ~= nil then
                                            u190.setPendingExperimentKey(current_2)
                                        end
                                    end

                                    CreatorAgentChat.experimentOverride.set(v2, a1)
                                end,
                                __real_registers[79]
                            )
                            __real_registers[79] = {u190, current_2}

                            React.useEffect(
                                function() -- Line: 737; upvalues: u190 (val), u357 (val), current_2 (val)
                                    if u190 ~= nil and u357.current then
                                        u190.setPendingExperimentKey(current_2)
                                    end
                                end,
                                __real_registers[79]
                            )

                            __real_registers[79] = {current_2}
                            React.useEffect(
                                function() -- Line: 746; upvalues: CreatorAgentChat (upval), current_2 (val)
                                    return function()
                                        -- Line: 747
                                        -- upvalues: CreatorAgentChat (upval), current_2 (upval)
                                        CreatorAgentChat.experimentOverride.clear(current_2)
                                    end
                                end,
                                __real_registers[79]
                            )

                            dispatch = 69
                        end
                    elseif dispatch < 80 then
                        if dispatch < 74 then
                            if dispatch < 71 then
                                dispatch = if dispatch < 70 then
                                    if __real_registers[65].session ~= u190 then 72 else 70
                                else
                                    if __real_registers[65].sessionId ~= u282 then 72 else 71
                            elseif dispatch < 72 then
                                events = __real_registers[65].events
                                dispatch = 73
                            elseif dispatch < 73 then
                                events = {}
                                dispatch = 73
                            else
                                __real_registers[74] = false
                                dispatch = if sessionId == nil then 77 else 74
                            end
                        elseif dispatch < 77 then
                            if dispatch < 75 then
                                dispatch = if sessionId ~= "" then 76 else 75
                            else
                                __real_registers[74] = not (dispatch < 76)
                                dispatch = 77
                            end
                        elseif dispatch < 78 then
                            __real_registers[75] = __real_registers[74]
                            dispatch = if __real_registers[75] then 82 else 78
                        elseif dispatch < 79 then
                            __real_registers[75] = false
                            dispatch = if universeId == nil then 82 else 79
                        else
                            dispatch = if universeId ~= 0 then 81 else 80
                        end
                    elseif dispatch < 86 then
                        if dispatch < 83 then
                            if dispatch < 81 then
                                __real_registers[75] = false
                                dispatch = 82
                            elseif dispatch < 82 then
                                __real_registers[75] = true
                                dispatch = 82
                            else
                                u487 = hydrateHistoryWhen
                                dispatch = if not u487 then 90 else 83
                            end
                        elseif dispatch < 84 then
                            u487 = false
                            dispatch = if u190 == nil then 90 else 84
                        elseif dispatch < 85 then
                            u487 = __real_registers[75]
                            dispatch = if not u487 then 90 else 85
                        else
                            __real_registers[76] = u190.hasLoadedHistory()
                            dispatch = if not __real_registers[76] then 89 else 86
                        end
                    elseif dispatch < 89 then
                        if dispatch < 87 then
                            dispatch = if #events > 0 then 88 else 87
                        else
                            __real_registers[76] = not (dispatch < 88)
                            dispatch = 89
                        end
                    elseif dispatch < 90 then
                        u487 = not __real_registers[76]
                        dispatch = 90
                    elseif dispatch < 91 then
                        __real_registers[77], __real_registers[78] = React.useState(function()
                            -- Line: 765
                            -- upvalues: u190 (val), sessionId (ref), universeId (ref), hydrateHistoryWhen (val)
                            -- upvalues: u487 (val)
                            return {
                                session = u190,
                                sessionId = sessionId,
                                universeId = universeId,
                                hydrateHistoryWhen = hydrateHistoryWhen,
                                isLoading = u487,
                            }
                        end)
                        __real_registers[76] = __real_registers[77]
                        u508 = __real_registers[78]
                        __real_registers[77] = false
                        dispatch = if __real_registers[76] == nil then 97 else 91
                    else
                        __real_registers[77] = false
                        dispatch = if __real_registers[76].session ~= u190 then 97 else 92
                    end
                elseif dispatch < 138 then
                    if dispatch < 115 then
                        if dispatch < 103 then
                            if dispatch < 97 then
                                if dispatch < 94 then
                                    if dispatch < 93 then
                                        __real_registers[77] = false
                                        dispatch = if __real_registers[76].sessionId ~= sessionId then
                                            97
                                        else
                                            93
                                    else
                                        __real_registers[77] = false
                                        dispatch = if __real_registers[76].universeId ~= universeId then
                                            97
                                        else
                                            94
                                    end
                                elseif dispatch < 95 then
                                    dispatch = if __real_registers[76].hydrateHistoryWhen
                                        == hydrateHistoryWhen then
                                        96
                                    else
                                        95
                                else
                                    __real_registers[77] = not (dispatch < 96)
                                    dispatch = 97
                                end
                            elseif dispatch < 100 then
                                if dispatch < 98 then
                                    dispatch = if not __real_registers[77] then 99 else 98
                                else
                                    __real_registers[78] = if dispatch < 99 then
                                        not __real_registers[76].isLoading
                                    else
                                        not u487
                                    dispatch = 100
                                end
                            elseif dispatch < 101 then
                                __real_registers[79] = not __real_registers[78]
                                dispatch = if __real_registers[79] then 105 else 101
                            elseif dispatch < 102 then
                                __real_registers[79] = false
                                dispatch = if u190 == nil then 105 else 102
                            else
                                dispatch = if u190.getNextHistoryPageToken() ~= nil then 104 else 103
                            end
                        elseif dispatch < 109 then
                            if dispatch < 106 then
                                if dispatch < 104 then
                                    __real_registers[79] = false
                                    dispatch = 105
                                elseif dispatch < 105 then
                                    __real_registers[79] = true
                                    dispatch = 105
                                else
                                    u537, u538 = React.useState(nil)
                                    u548 = nil
                                    u555 = ignoreSentImages
                                    dispatch = if not FFlagBuildChatKeepSentImagePreviews then 107 else 106
                                end
                            elseif dispatch < 107 then
                                __real_registers[81], __real_registers[82] = React.useState({})
                                u548 = __real_registers[81]
                                u549 = __real_registers[82]
                                u555 = React.useCallback(
                                    function(a1) -- Line: 802; upvalues: u549 (ref); types: a1: table
                                        local u20 = {}
                                        local v1 = nil
                                        local v2 = nil

                                        for i, j in a1, v1, v2 do
                                            if j.capture ~= nil or j.previewContent ~= nil then
                                                table.insert(u20, j)
                                            end
                                        end

                                        if #u20 > 0 then
                                            u549(function(a1) -- Line: 810; upvalues: u20 (val)
                                                local v1 = table.clone(a1)

                                                for i, j in u20 do
                                                    v1[j.uri] = j
                                                end

                                                return v1
                                            end)
                                        end
                                    end,
                                    {}
                                )
                                dispatch = 107
                            elseif dispatch < 108 then
                                __real_registers[81], u560 = React.useState(nil)
                                __real_registers[84] = {u190, sessionId}

                                React.useEffect(
                                    function() -- Line: 830; upvalues: u560 (val)
                                        u560(nil)
                                    end,
                                    __real_registers[84]
                                )

                                __real_registers[84] = sessionId
                                dispatch = if __real_registers[81] == nil then 109 else 108
                            else
                                dispatch = if __real_registers[81].session == u190 then 110 else 109
                            end
                        elseif dispatch < 112 then
                            if dispatch < 110 then
                                __real_registers[83] = false
                                dispatch = 118
                            else
                                dispatch = if dispatch < 111 then
                                    if __real_registers[84] == nil then 112 else 111
                                else
                                    if __real_registers[84] ~= "" then 113 else 112
                            end
                        elseif dispatch < 113 then
                            __real_registers[83] = true
                            dispatch = 118
                        elseif dispatch < 114 then
                            __real_registers[83] = true
                            dispatch = if __real_registers[81].sessionId == __real_registers[84] then
                                118
                            else
                                114
                        else
                            __real_registers[83] = false
                            dispatch = if __real_registers[81].sessionId ~= nil then 118 else 115
                        end
                    elseif dispatch < 126 then
                        if dispatch < 120 then
                            if dispatch < 117 then
                                if dispatch < 116 then
                                    dispatch = if __real_registers[81].session.getCasSessionId()
                                        == __real_registers[84] then
                                        117
                                    else
                                        116
                                else
                                    __real_registers[83] = false
                                    dispatch = 118
                                end
                            elseif dispatch < 118 then
                                __real_registers[83] = true
                                dispatch = 118
                            elseif dispatch < 119 then
                                dispatch = if not __real_registers[83] then 120 else 119
                            else
                                u592 = __real_registers[81]
                                dispatch = 121
                            end
                        elseif dispatch < 123 then
                            if dispatch < 121 then
                                u592 = nil
                                dispatch = 121
                            elseif dispatch < 122 then
                                u596, u597 = React.useState(nil)
                                u601 = React.useRef(nil)
                                u605 = React.useRef(nil)
                                u609 = React.useRef(0)
                                u618 = nil
                                __real_registers[85] = false
                                u625 = nil
                                dispatch = if not FFlagBuildExperienceModelPicker then 126 else 122
                            else
                                u618 = React.useRef(nil)
                                __real_registers[86], __real_registers[87] = React.useState(false)
                                __real_registers[85] = __real_registers[86]
                                u625 = __real_registers[87]
                                u626 = u618
                                u627 = u625
                                __real_registers[88] = React.useLayoutEffect
                                __real_registers[91] = {}
                                dispatch = if u268 == nil then 124 else 123
                            end
                        elseif dispatch < 124 then
                            __real_registers[92] = u268.entry
                            dispatch = 125
                        elseif dispatch < 125 then
                            __real_registers[92] = nil
                            dispatch = 125
                        else
                            __real_registers[91][1] = __real_registers[92]
                            __real_registers[91][2] = a1.sessionId
                            __real_registers[91][3] = u627
                            __real_registers[91][4] = u538

                            __real_registers[88](
                                function()
                                    -- Line: 854
                                    -- upvalues: u327 (upval), u626 (val), u605 (val), a1 (val), u627 (val), u538 (val)
                                    if u327
                                        and u626.current ~= nil
                                        and not u626.current.started
                                        and u605.current ~= nil
                                        and a1.sessionId ~= nil
                                        and a1.sessionId ~= ""
                                        and u605.current.sessionId ~= a1.sessionId then
                                        u626.current.attempt.release()

                                        u626.current = nil
                                    end

                                    if u626.current == nil then
                                        u627(false)
                                        u538(nil)
                                    end

                                    return function() -- Line: 872; upvalues: u626 (upval)
                                        local current = u626.current

                                        if current ~= nil then
                                            if not current.started
                                                or not current.attempt.isCurrent() then
                                                current.attempt.release()

                                                u626.current = nil

                                                if current.onTerminal ~= nil then
                                                    current.onTerminal()
                                                end
                                            end
                                        end
                                    end
                                end,
                                __real_registers[91]
                            )

                            dispatch = 126
                        end
                    elseif dispatch < 132 then
                        if dispatch < 129 then
                            if dispatch < 127 then
                                u690 = React.useRef(nil)
                                __real_registers[89] = {u597}
                                u702 = React.useCallback(
                                    function(a1, a2) -- Line: 895; upvalues: u601 (val), u605 (val), u597 (val)
                                        local v1 = true

                                        if a1 ~= nil then
                                            v1 = a2 ~= nil
                                        end

                                        assert(v1, "Active turns require an owning session")

                                        u601.current = a1
                                        u605.current = if a1 == nil then
                                            nil
                                        else
                                            {session = a2, sessionId = a2.getCasSessionId()}

                                        u597(a1)
                                    end,
                                    __real_registers[89]
                                )
                                __real_registers[91] = u605.current
                                __real_registers[92] = sessionId
                                dispatch = if __real_registers[91] == nil then 128 else 127
                            elseif dispatch < 128 then
                                dispatch = if __real_registers[91].session == u190 then 129 else 128
                            else
                                __real_registers[89] = false
                                dispatch = 137
                            end
                        elseif dispatch < 130 then
                            dispatch = if __real_registers[92] == nil then 131 else 130
                        elseif dispatch < 131 then
                            dispatch = if __real_registers[92] ~= "" then 132 else 131
                        else
                            __real_registers[89] = true
                            dispatch = 137
                        end
                    elseif dispatch < 135 then
                        if dispatch < 133 then
                            __real_registers[89] = true
                            dispatch = if __real_registers[91].sessionId == __real_registers[92] then
                                137
                            else
                                133
                        elseif dispatch < 134 then
                            __real_registers[89] = false
                            dispatch = if __real_registers[91].sessionId ~= nil then 137 else 134
                        else
                            dispatch = if __real_registers[91].session.getCasSessionId()
                                == __real_registers[92] then
                                136
                            else
                                135
                        end
                    elseif dispatch < 136 then
                        __real_registers[89] = false
                        dispatch = 137
                    elseif dispatch < 137 then
                        __real_registers[89] = true
                        dispatch = 137
                    else
                        dispatch = if not __real_registers[89] then 139 else 138
                    end
                elseif dispatch < 161 then
                    if dispatch < 149 then
                        if dispatch < 143 then
                            if dispatch < 140 then
                                u736 = if dispatch < 139 then u596 else nil
                                dispatch = 140
                            elseif dispatch < 141 then
                                dispatch = if u736 == nil then 142 else 141
                            else
                                __real_registers[89] = if dispatch < 142 then
                                    u736.getOptimisticLocalTools
                                else
                                    u436
                                dispatch = 143
                            end
                        elseif dispatch < 146 then
                            if dispatch < 144 then
                                dispatch = if u736 == nil then 145 else 144
                            else
                                __real_registers[91] = if dispatch < 145 then
                                    u736.getLocalToolActions
                                else
                                    u439
                                dispatch = 146
                            end
                        elseif dispatch < 147 then
                            dispatch = if u736 == nil then 148 else 147
                        else
                            __real_registers[92] = if dispatch < 148 then u736.getSetupErrorText else u442
                            dispatch = 149
                        end
                    elseif dispatch < 155 then
                        if dispatch < 152 then
                            if dispatch < 150 then
                                u752 = SignalsReact.useSignalState(__real_registers[89])
                                u758 = SignalsReact.useSignalState(__real_registers[91])
                                __real_registers[93] = SignalsReact.useSignalState(__real_registers[92])
                                dispatch = if __real_registers[93] == nil then 151 else 150
                            else
                                u819 = if dispatch < 151 then
                                    u10:Format(__real_registers[93])
                                else
                                    __real_registers[93]
                                dispatch = 152
                            end
                        elseif dispatch < 153 then
                            __real_registers[94] = React.useMemo
                            __real_registers[96] = {u736, a1.createUniverseOnFirstPrompt, u537, u190, u819}
                            u864 = __real_registers[94](
                                function()
                                    -- Line: 934
                                    -- upvalues: u736 (val), a1 (val), u190 (val), u537 (val), u819 (ref)
                                    local v1 = u819
                                    local v2 = false

                                    if a1.createUniverseOnFirstPrompt == true then
                                        v2 = false

                                        if u190 == nil then
                                            v2 = u537 ~= nil
                                        end
                                    end

                                    if u736 == nil and not v2 then
                                        return nil
                                    end

                                    return {setupErrorText = v1}
                                end,
                                __real_registers[96]
                            )
                            __real_registers[95] = React.useMemo
                            __real_registers[97] = {}
                            __real_registers[100] = sessionId
                            __real_registers[101] = universeId
                            __real_registers[102] = placeId
                            dispatch = if not FFlagBuildChatKeepSentImagePreviews then 154 else 153
                        else
                            __real_registers[106] = if dispatch < 154 then u548 else nil
                            dispatch = 155
                        end
                    elseif dispatch < 158 then
                        if dispatch < 156 then
                            __real_registers[97][1] = events
                            __real_registers[97][2] = u190
                            __real_registers[97][3] = __real_registers[100]
                            __real_registers[97][4] = __real_registers[101]
                            __real_registers[97][5] = __real_registers[102]
                            __real_registers[97][6] = u752
                            __real_registers[97][7] = u537
                            __real_registers[97][8] = u864
                            __real_registers[97][9] = u592
                            __real_registers[97][10] = __real_registers[106]
                            u1001 = __real_registers[95](
                                function()
                                    -- Line: 953
                                    -- upvalues: parseSessionStream (upval), events (val), u190 (val), sessionId (ref)
                                    -- upvalues: universeId (ref), placeId (ref), u752 (val), u537 (val)
                                    -- upvalues: sessionPromptMessageFilter (upval), u864 (val), u592 (val)
                                    -- upvalues: FFlagBuildChatKeepSentImagePreviews (upval), u548 (ref)
                                    local v1 = parseSessionStream
                                    local v2 = {
                                        sessionId = not (u190 == nil) and u190.getCasSessionId() or sessionId,
                                    }
                                    v2.universeId = if u190 == nil then universeId else u190.universeId
                                    v2.placeId = if u190 == nil then placeId else u190.placeId
                                    v2.optimisticLocalTools = u752
                                    v2.pendingUserMessage = if u537 == nil then
                                        nil
                                    else
                                        if not sessionPromptMessageFilter.shouldOptimisticallyDisplay(u537.text) then
                                            nil
                                        else
                                            u537.text
                                    v2.pendingUserImages = if u537 == nil then
                                        nil
                                    else
                                        if not sessionPromptMessageFilter.shouldOptimisticallyDisplay(u537.text) then
                                            nil
                                        else
                                            u537.images
                                    v2.pendingUserResourceAttachments = if u537 == nil then
                                        nil
                                    else
                                        if not sessionPromptMessageFilter.shouldOptimisticallyDisplay(u537.text) then
                                            nil
                                        else
                                            u537.resourceAttachments
                                    v2.pendingUserMessageAfterSequenceId = if u537 == nil then
                                        nil
                                    else
                                        u537.afterSequenceId
                                    v2.liveAssistantMessage = u864
                                    v2.optimisticCancelledStartSequenceId = if u592 == nil then
                                        nil
                                    else
                                        u592.startSequenceId
                                    v2.sentImagesByUri = if not FFlagBuildChatKeepSentImagePreviews then
                                        nil
                                    else
                                        u548

                                    return v1(events, v2)
                                end,
                                __real_registers[97]
                            )
                            u1057 = nil
                            dispatch = if not __real_registers[59] then 160 else 156
                        elseif dispatch < 157 then
                            __real_registers[97] = React.useRef
                            __real_registers[98] = {isInitialized = false, universeId = universeId}
                            dispatch = if u190 == nil then 158 else 157
                        else
                            __real_registers[99] = u190.getCasSessionId() or sessionId
                            dispatch = 159
                        end
                    elseif dispatch < 159 then
                        __real_registers[99] = sessionId
                        dispatch = 159
                    elseif dispatch < 160 then
                        __real_registers[98].sessionId = __real_registers[99]
                        __real_registers[98].historyWatermarkSequenceId = u1001.latestSequenceId
                        __real_registers[98].liveTurnIds = {}
                        __real_registers[98].liveTurnStartSequenceIds = {}
                        u1057 = __real_registers[97](__real_registers[98])
                        dispatch = 160
                    else
                        u1066 = nil
                        dispatch = if u1057 == nil then 162 else 161
                    end
                elseif dispatch < 172 then
                    if dispatch < 166 then
                        if dispatch < 163 then
                            if dispatch < 162 then
                                __real_registers[100] = {u1057}
                                u1066 = React.useCallback(
                                    function(a1) -- Line: 1010; upvalues: u1057 (ref); types: a1: number?
                                        if a1 ~= nil then
                                            u1057.current.liveTurnIds[a1] = true
                                        end
                                    end,
                                    __real_registers[100]
                                )
                                dispatch = 162
                            else
                                messages = u1001.messages
                                __real_registers[99] = false
                                dispatch = if u190 == nil then 166 else 163
                            end
                        elseif dispatch < 164 then
                            dispatch = if u190.getNextHistoryPageToken() ~= nil then 165 else 164
                        else
                            __real_registers[99] = not (dispatch < 165)
                            dispatch = 166
                        end
                    elseif dispatch < 169 then
                        if dispatch < 167 then
                            __real_registers[100] = true
                            dispatch = if u190 == nil then 169 else 167
                        elseif dispatch < 168 then
                            __real_registers[100] = not __real_registers[75]
                            dispatch = if __real_registers[100] then 169 else 168
                        else
                            __real_registers[100] = u190.hasLoadedHistory()
                            dispatch = 169
                        end
                    elseif dispatch < 170 then
                        u1142 = __real_registers[78]
                        dispatch = if not u1142 then 174 else 170
                    elseif dispatch < 171 then
                        u1142 = __real_registers[100]
                        dispatch = if not u1142 then 174 else 171
                    else
                        u1142 = true
                        dispatch = if u190 == nil then 174 else 172
                    end
                elseif dispatch < 178 then
                    if dispatch < 175 then
                        if dispatch < 173 then
                            u1142 = true
                            dispatch = if #messages > 0 then 174 else 173
                        elseif dispatch < 174 then
                            u1142 = not __real_registers[99]
                            dispatch = 174
                        else
                            __real_registers[102] = u1142
                            dispatch = if not __real_registers[102] then 176 else 175
                        end
                    elseif dispatch < 176 then
                        __real_registers[102] = not __real_registers[99]
                        dispatch = 176
                    elseif dispatch < 177 then
                        __real_registers[103] = u1001.subagentTaskState
                        __real_registers[104] = u1001.includesPublishTool
                        __real_registers[105] = messages[#messages]
                        __real_registers[108] = {placeId, u145}
                        __real_registers[106] = SignalsReact.useSignalState(
                            (React.useMemo(
                                function() -- Line: 1031; upvalues: placeId (ref), u145 (val), u382 (upval)
                                    if placeId ~= nil then
                                        return u145.getIsPendingForPlaceId(placeId)
                                    end

                                    return u382
                                end,
                                __real_registers[108]
                            ))
                        )
                        hasOpenTurn = true
                        dispatch = if u736 ~= nil then 183 else 177
                    else
                        dispatch = if __real_registers[105] == nil then 180 else 178
                    end
                elseif dispatch < 181 then
                    if dispatch < 179 then
                        dispatch = if __real_registers[105].kind ~= "assistant_turn" then 180 else 179
                    elseif dispatch < 180 then
                        hasOpenTurn = not __real_registers[105].isDone
                        dispatch = if hasOpenTurn then 183 else 180
                    else
                        dispatch = if not FFlagBuildExperienceOpenTurnResume then 182 else 181
                    end
                elseif dispatch < 182 then
                    hasOpenTurn = u1001.hasOpenTurn
                    dispatch = if hasOpenTurn then 183 else 182
                elseif dispatch < 183 then
                    hasOpenTurn = __real_registers[106]
                    dispatch = 183
                else
                    u1253 = hasOpenTurn
                    dispatch = if not u1253 then 186 else 184
                end
            elseif dispatch < 285 then
                if dispatch < 230 then
                    if dispatch < 207 then
                        if dispatch < 195 then
                            if dispatch < 189 then
                                if dispatch < 186 then
                                    if dispatch < 185 then
                                        u1253 = not __real_registers[106]
                                        dispatch = if not u1253 then 186 else 185
                                    else
                                        u1253 = hasPendingLocalToolResponse(u752)
                                        dispatch = 186
                                    end
                                elseif dispatch < 187 then
                                    activeTurnState = u1001.activeTurnState
                                    __real_registers[110] = {u736, activeTurnState}

                                    React.useEffect(
                                        function() -- Line: 1055; upvalues: u736 (val), activeTurnState (val)
                                            if u736 ~= nil and activeTurnState ~= nil then
                                                u736.syncFromTurnState(activeTurnState)
                                            end
                                        end,
                                        __real_registers[110]
                                    )

                                    dispatch = if not __real_registers[59] then 188 else 187
                                elseif dispatch < 188 then
                                    __real_registers[109] = React.useEffect
                                    __real_registers[110] = {
                                        a1.onAssistantTurnCompleted,
                                        u190,
                                        universeId,
                                        sessionId,
                                        u1142,
                                        messages,
                                        u1001.latestSequenceId,
                                    }

                                    __real_registers[109](
                                        function()
                                            -- Line: 1065
                                            -- upvalues: a1 (val), u1057 (ref), u190 (val), universeId (ref)
                                            -- upvalues: sessionId (ref), u1001 (val), u1142 (val)
                                            -- upvalues: noteLiveAdUpsellTurns (upval), messages (val)
                                            local v1
                                            local onAssistantTurnCompleted = a1.onAssistantTurnCompleted
                                            local v2 = u1057
                                            local universeId_2 = not (u190 == nil) and u190.universeId
                                                or universeId
                                            local v3 = not (u190 == nil) and u190.getCasSessionId()
                                                or sessionId
                                            local current = v2.current
                                            local v4 = true

                                            if current.universeId ~= nil then
                                                v4 = true

                                                if universeId_2 ~= nil then
                                                    v4 = current.universeId == universeId_2
                                                end
                                            end

                                            local v5 = true

                                            if current.sessionId ~= nil then
                                                v5 = true

                                                if v3 ~= nil then
                                                    v5 = current.sessionId == v3
                                                end
                                            end

                                            if v4 and v5 then
                                                current.universeId = universeId_2 or current.universeId
                                                current.sessionId = v3 or current.sessionId
                                            else
                                                v2.current = {
                                                    isInitialized = false,
                                                    universeId = universeId_2,
                                                    sessionId = v3,
                                                    historyWatermarkSequenceId = u1001.latestSequenceId,
                                                    liveTurnIds = {},
                                                    liveTurnStartSequenceIds = {},
                                                }
                                            end

                                            if not u1142 then
                                                local historyWatermarkSequenceId = current.historyWatermarkSequenceId
                                                    or u1001.latestSequenceId
                                                current.historyWatermarkSequenceId = historyWatermarkSequenceId

                                                noteLiveAdUpsellTurns(current, messages)

                                                return
                                            end

                                            if not current.isInitialized then
                                                current.isInitialized = true
                                                noteLiveAdUpsellTurns(current, messages)

                                                v1 = nil
                                                v4 = nil
                                                v5 = nil

                                                for i in current.liveTurnStartSequenceIds, v4, v5 do
                                                    if v1 == nil or i < v1 then
                                                        v1 = i
                                                    end
                                                end

                                                if v1 == nil then
                                                    local historyWatermarkSequenceId_2 = current.historyWatermarkSequenceId
                                                        or u1001.latestSequenceId
                                                    current.lastProcessedSequenceId = historyWatermarkSequenceId_2
                                                else
                                                    current.lastProcessedSequenceId = v1 - 1
                                                end

                                                current.liveTurnIds = {}
                                                current.liveTurnStartSequenceIds = {}
                                            end

                                            if universeId_2 ~= nil and universeId_2 ~= 0 then
                                                local endSequenceId
                                                v1 = current.lastProcessedSequenceId or -1
                                                v4 = nil
                                                v5 = nil

                                                for j, k in messages, v4, v5 do
                                                    endSequenceId = if k.kind ~= "assistant_turn" then
                                                        nil
                                                    else
                                                        if not k.isDone then
                                                            nil
                                                        else
                                                            if k.isOptimisticallyCancelled == true then
                                                                nil
                                                            else
                                                                if k.turnState ~= nil then
                                                                    k.endSequenceId or k.startSequenceId
                                                                else
                                                                    nil

                                                    if endSequenceId ~= nil and not (endSequenceId <= v1) then
                                                        if onAssistantTurnCompleted ~= nil then
                                                            onAssistantTurnCompleted({universeId = universeId_2, sessionId = k.sessionId or v3, turnState = k.turnState, latestSequenceId = endSequenceId})
                                                        end

                                                        current.lastProcessedSequenceId = endSequenceId
                                                        v1 = endSequenceId
                                                    end
                                                end
                                            end
                                        end,
                                        __real_registers[110]
                                    )

                                    dispatch = 188
                                else
                                    __real_registers[109], u1354 = React.useBinding("")
                                    __real_registers[110] = false
                                    u1364 = ignoreHasComposerText
                                    dispatch = if not FFlagBuildExperiencePromptQueue then 190 else 189
                                end
                            elseif dispatch < 192 then
                                if dispatch < 190 then
                                    __real_registers[111], __real_registers[112] = React.useState(false)
                                    __real_registers[110] = __real_registers[111]
                                    u1364 = __real_registers[112]
                                    dispatch = 190
                                elseif dispatch < 191 then
                                    __real_registers[111], u1369 = React.useState(nil)
                                    __real_registers[113], u1374 = React.useState(false)
                                    u1379 = React.useCallback(
                                        function(a1)
                                            -- Line: 1160
                                            -- upvalues: u1369 (val), u1374 (val)
                                            -- types: a1: string?
                                            u1369(a1)
                                            u1374(false)
                                        end,
                                        {}
                                    )
                                    u1384 = React.useCallback(
                                        function(a1)
                                            -- Line: 1164
                                            -- upvalues: u1369 (val), u1374 (val)
                                            -- types: a1: string
                                            u1369(a1)
                                            u1374(true)
                                        end,
                                        {}
                                    )
                                    u1388 = React.useRef("")
                                    u1398 = nil
                                    dispatch = if not FFlagBuildExperienceInGameShellComposer then 192 else 191
                                else
                                    __real_registers[2] = React.useRef(a1.onComposerTextChanged)
                                    __real_registers[2].current = a1.onComposerTextChanged
                                    u1398 = __real_registers[2]
                                    dispatch = 192
                                end
                            elseif dispatch < 193 then
                                u1402 = React.useRef("")
                                dispatch = if not FFlagBuildExperiencePrefillSkipsDraftPersist then 195 else 193
                            elseif dispatch < 194 then
                                dispatch = if not EngineFeature then 195 else 194
                            else
                                u1409 = React.useRef(nil)
                                dispatch = 196
                            end
                        elseif dispatch < 201 then
                            if dispatch < 198 then
                                if dispatch < 196 then
                                    u1409 = nil
                                    dispatch = 196
                                elseif dispatch < 197 then
                                    u1413 = React.useRef(nil)
                                    u1458 = React.useRef(u282)
                                    u1462 = React.useRef(nil)
                                    u1458.current = u282
                                    u1474 = false
                                    dispatch = if a1.createUniverseOnFirstPrompt ~= true then 200 else 197
                                else
                                    dispatch = if universeId == nil then 199 else 198
                                end
                            elseif dispatch < 199 then
                                u1474 = false
                                dispatch = 200
                            elseif dispatch < 200 then
                                u1474 = true
                                dispatch = 200
                            else
                                dispatch = if a1.createUniverseOnFirstPrompt == true then 202 else 201
                            end
                        elseif dispatch < 204 then
                            if dispatch < 202 then
                                __real_registers[3] = false
                                dispatch = 203
                            elseif dispatch < 203 then
                                __real_registers[3] = true
                                dispatch = 203
                            else
                                u1486 = {current = __real_registers[3]}
                                dispatch = if not FFlagBuildExperienceNewGameChatDraft then 205 else 204
                            end
                        elseif dispatch < 205 then
                            u1486 = React.useRef(__real_registers[3])
                            dispatch = 205
                        elseif dispatch < 206 then
                            u1486.current = __real_registers[3]
                            u1495 = nil
                            dispatch = if not FFlagBuildExperienceRestoreStoppedPrompt then 207 else 206
                        else
                            u1495 = React.useRef(nil)
                            dispatch = 207
                        end
                    elseif dispatch < 218 then
                        if dispatch < 212 then
                            if dispatch < 209 then
                                if dispatch < 208 then
                                    u1499 = React.useRef({})
                                    u1503 = React.useRef(0)
                                    __real_registers[4], u1508 = React.useState({})
                                    u1512 = React.useRef({})
                                    __real_registers[5], u1517 = React.useState({})
                                    u1521 = React.useRef({})
                                    u1530 = React.useRef({universeId = a1.universeId, placeId = a1.placeId})
                                    u1534 = React.useRef(nil)
                                    __real_registers[6] = ReactUtils.useClock()
                                    u1599 = useChatScroll(u121)
                                    u1604 = React.useCallback(
                                        function(a1, a2)
                                            -- Line: 1220
                                            -- upvalues: GetPlaytestLoadingStore (upval)
                                            -- types: a1: number
                                            GetPlaytestLoadingStore().setAgentStatusForPlaceId(a1, a2)
                                        end,
                                        {}
                                    )
                                    __real_registers[7] = {u190, u1599}
                                    u1620 = React.useCallback(
                                        function(a1)
                                            -- Line: 1224
                                            -- upvalues: u1599 (val), u190 (val)
                                            -- types: a1: function?
                                            u1599.captureDistanceFromBottom()

                                            if u190 == nil then
                                                return
                                            end

                                            u190.requestOlderHistoryWhile(
                                                function() -- Line: 1225; upvalues: a1 (val)
                                                    if a1 ~= nil then
                                                        return a1()
                                                    end

                                                    return false
                                                end,
                                                function() -- Line: 1235; upvalues: u1599 (upval)
                                                    return u1599.isNearTopRef.current
                                                end
                                            )
                                        end,
                                        __real_registers[7]
                                    )
                                    __real_registers[8] = {u1620, u1599, u190}
                                    u1628 = React.useCallback(
                                        function(a1)
                                            -- Line: 1240
                                            -- upvalues: u190 (val), u1599 (val), u1620 (val)
                                            -- types: a1: function
                                            task.delay(
                                                0.1,
                                                function()
                                                    -- Line: 1241
                                                    -- upvalues: a1 (val), u190 (upval), u1599 (upval), u1620 (upval)
                                                    if a1()
                                                        or u190 == nil
                                                        or u190.getNextHistoryPageToken() == nil
                                                        or not u1599.isNearTopRef.current then
                                                        return
                                                    end

                                                    u1620(a1)
                                                end
                                            )
                                        end,
                                        __real_registers[8]
                                    )
                                    __real_registers[9] = {u1628, u190}
                                    __real_registers[7] = React.useCallback(
                                        function(a1)
                                            -- Line: 1259
                                            -- upvalues: u190 (val), u1628 (val)
                                            -- types: a1: function
                                            if u190 == nil or u190.getNextHistoryPageToken() == nil then
                                                return
                                            end

                                            u1628(a1)
                                        end,
                                        __real_registers[9]
                                    )
                                    u1639 = React.useRef(__real_registers[7])
                                    u1639.current = __real_registers[7]
                                    __real_registers[9] = React.useEffect
                                    __real_registers[10] = {u1599.setOnScrolledToTop, u1620}

                                    __real_registers[9](
                                        function() -- Line: 1271; upvalues: u1599 (val), u1620 (val)
                                            u1599.setOnScrolledToTop(function() -- Line: 1272; upvalues: u1620 (upval)
                                                u1620(nil)
                                            end)
                                            return function() -- Line: 1275; upvalues: u1599 (upval)
                                                u1599.setOnScrolledToTop(nil)
                                            end
                                        end,
                                        __real_registers[10]
                                    )

                                    __real_registers[10] = {
                                        u190,
                                        sessionId,
                                        universeId,
                                        placeId,
                                        u143,
                                        hydrateHistoryWhen,
                                        u121,
                                        u28,
                                    }
                                    React.useEffect(
                                        function()
                                            -- Line: 1281
                                            -- upvalues: hydrateHistoryWhen (val), u190 (val), u508 (ref)
                                            -- upvalues: sessionId (ref), universeId (ref), u1639 (val), u121 (val)
                                            -- upvalues: u601 (val), FFlagBuildExperienceModelPicker (upval), u143 (val)
                                            -- upvalues: u38 (val), placeId (ref), u28 (ref)
                                            if hydrateHistoryWhen and u190 ~= nil then
                                                local u2 = false

                                                local function setHistoryLoading(a1)
                                                    -- Line: 1296
                                                    -- upvalues: u508 (upval), u2 (ref), u190 (upval), sessionId (upval)
                                                    -- upvalues: universeId (upval), hydrateHistoryWhen (upval)
                                                    -- types: a1: boolean
                                                    if u508 ~= nil and not u2 then
                                                        u508({
                                                            session = u190,
                                                            sessionId = sessionId,
                                                            universeId = universeId,
                                                            hydrateHistoryWhen = hydrateHistoryWhen,
                                                            isLoading = a1,
                                                        })
                                                    end
                                                end

                                                local v1 = u190.hasLoadedHistory()
                                                    and #u190.getMergedHistory(false) > 0
                                                local v2 = not v1

                                                if u508 ~= nil and not u2 then
                                                    u508({
                                                        session = u190,
                                                        sessionId = sessionId,
                                                        universeId = universeId,
                                                        hydrateHistoryWhen = hydrateHistoryWhen,
                                                        isLoading = v2,
                                                    })
                                                end

                                                local u26 = sessionId

                                                local function isHydrateCancelled()
                                                    -- Line: 1311
                                                    -- upvalues: u2 (ref), u26 (val), u190 (upval)
                                                    if u2 then
                                                        return true
                                                    end

                                                    if u26 ~= nil and u26 ~= "" then
                                                        return u190.getCasSessionId() ~= u26
                                                    end

                                                    return false
                                                end

                                                local function continueAfterSessionReady()
                                                    -- Line: 1320
                                                    -- upvalues: u2 (ref), u26 (val), u190 (upval), u1639 (upval)
                                                    -- upvalues: isHydrateCancelled (val)
                                                    if if not u2 then
                                                        if u26 == nil then
                                                            false
                                                        else
                                                            if u26 == "" then
                                                                false
                                                            else
                                                                u190.getCasSessionId() ~= u26
                                                    else
                                                        true then
                                                        return
                                                    end

                                                    u1639.current(isHydrateCancelled)
                                                end

                                                local function hydrateKnownSession(a1)
                                                    -- Line: 1327
                                                    -- upvalues: u190 (upval), u121 (upval), u601 (upval), u508 (upval)
                                                    -- upvalues: u2 (ref), sessionId (upval), universeId (upval)
                                                    -- upvalues: hydrateHistoryWhen (upval)
                                                    -- upvalues: FFlagBuildExperienceModelPicker (upval), u26 (val)
                                                    -- upvalues: u1639 (upval), isHydrateCancelled (val)
                                                    -- types: a1: string
                                                    u190.setCasSessionId(a1)

                                                    if u121 and u601.current ~= nil then
                                                        if u508 ~= nil then
                                                            if u2 then
                                                                return
                                                            end

                                                            u508({
                                                                isLoading = false,
                                                                session = u190,
                                                                sessionId = sessionId,
                                                                universeId = universeId,
                                                                hydrateHistoryWhen = hydrateHistoryWhen,
                                                            })
                                                        end

                                                        return
                                                    end

                                                    if not u121
                                                        and u190.hasLoadedHistory()
                                                        and #u190.getMergedHistory(false) > 0 then
                                                        if FFlagBuildExperienceModelPicker
                                                            and not u190.hasObservedModels(false) then
                                                            if u190.refreshSession(isHydrateCancelled, true)
                                                                and not (if not u2 then
                                                                    if u26 == nil then
                                                                        false
                                                                    else
                                                                        if u26 == "" then
                                                                            false
                                                                        else
                                                                            u190.getCasSessionId() ~= u26
                                                                else
                                                                    true)
                                                                and not (if not u2 then
                                                                    if u26 == nil then
                                                                        false
                                                                    else
                                                                        if u26 == "" then
                                                                            false
                                                                        else
                                                                            u190.getCasSessionId() ~= u26
                                                                else
                                                                    true) then
                                                                u1639.current(isHydrateCancelled)
                                                            end

                                                            if u508 ~= nil then
                                                                if u2 then
                                                                    return
                                                                end

                                                                u508({
                                                                    isLoading = false,
                                                                    session = u190,
                                                                    sessionId = sessionId,
                                                                    universeId = universeId,
                                                                    hydrateHistoryWhen = hydrateHistoryWhen,
                                                                })
                                                            end

                                                            return
                                                        end

                                                        if not (if not u2 then
                                                            if u26 == nil then
                                                                false
                                                            else
                                                                if u26 == "" then
                                                                    false
                                                                else
                                                                    u190.getCasSessionId() ~= u26
                                                        else
                                                            true) then
                                                            u1639.current(isHydrateCancelled)
                                                        end

                                                        if u508 ~= nil then
                                                            if u2 then
                                                                return
                                                            end

                                                            u508({
                                                                isLoading = false,
                                                                session = u190,
                                                                sessionId = sessionId,
                                                                universeId = universeId,
                                                                hydrateHistoryWhen = hydrateHistoryWhen,
                                                            })
                                                        end

                                                        return
                                                    end

                                                    if u190.refreshSession(isHydrateCancelled, true)
                                                        and not (if not u2 then
                                                            if u26 == nil then
                                                                false
                                                            else
                                                                if u26 == "" then
                                                                    false
                                                                else
                                                                    u190.getCasSessionId() ~= u26
                                                        else
                                                            true)
                                                        and not (if not u2 then
                                                            if u26 == nil then
                                                                false
                                                            else
                                                                if u26 == "" then
                                                                    false
                                                                else
                                                                    u190.getCasSessionId() ~= u26
                                                        else
                                                            true) then
                                                        u1639.current(isHydrateCancelled)
                                                    end

                                                    if u508 ~= nil then
                                                        if u2 then
                                                            return
                                                        end

                                                        u508({
                                                            isLoading = false,
                                                            session = u190,
                                                            sessionId = sessionId,
                                                            universeId = universeId,
                                                            hydrateHistoryWhen = hydrateHistoryWhen,
                                                        })
                                                    end
                                                end

                                                task.spawn(function()
                                                    -- Line: 1352
                                                    -- upvalues: sessionId (upval), u121 (upval), u190 (upval)
                                                    -- upvalues: hydrateKnownSession (val)
                                                    -- upvalues: FFlagBuildExperienceModelPicker (upval)
                                                    -- upvalues: universeId (upval), u508 (upval), u2 (ref)
                                                    -- upvalues: hydrateHistoryWhen (upval), u143 (upval), u26 (val)
                                                    -- upvalues: u38 (upval), placeId (upval), u28 (upval)
                                                    local v1
                                                    local v2 = sessionId

                                                    if u121 then
                                                        if v2 == nil or v2 == "" then
                                                            v2 = u190.getCasSessionId()
                                                        end
                                                    end

                                                    if v2 ~= nil and v2 ~= "" then
                                                        hydrateKnownSession(v2)
                                                        return
                                                    end

                                                    if FFlagBuildExperienceModelPicker then
                                                        v1 = u190.getCasSessionId()

                                                        if v1 ~= nil
                                                            and u190.hasLoadedHistory()
                                                            and #u190.getMergedHistory(false) > 0
                                                            and not u190.hasObservedModels(false) then
                                                            hydrateKnownSession(v1)
                                                            return
                                                        end
                                                    end

                                                    if universeId ~= nil and universeId ~= 0 then
                                                        if u190.hasLoadedHistory()
                                                            and #u190.getMergedHistory(false) > 0 then
                                                            if u508 ~= nil then
                                                                if u2 then
                                                                    return
                                                                end

                                                                u508({
                                                                    isLoading = false,
                                                                    session = u190,
                                                                    sessionId = sessionId,
                                                                    universeId = universeId,
                                                                    hydrateHistoryWhen = hydrateHistoryWhen,
                                                                })
                                                            end

                                                            return
                                                        end

                                                        local v3 = {sort = "desc", application = "build", filterByPinForBuild = true, universeId = universeId}
                                                        v1 = u143.sessionFindByUniverse(v3)

                                                        while v1.state(false).status == "pending" do
                                                            if if not u2 then
                                                                if u26 == nil then
                                                                    false
                                                                else
                                                                    if u26 == "" then
                                                                        false
                                                                    else
                                                                        u190.getCasSessionId() ~= u26
                                                            else
                                                                true then
                                                                break
                                                            end

                                                            task.wait()
                                                        end

                                                        if u121 then
                                                            if if not u2 then
                                                                if u26 == nil then
                                                                    false
                                                                else
                                                                    if u26 == "" then
                                                                        false
                                                                    else
                                                                        u190.getCasSessionId() ~= u26
                                                            else
                                                                true then
                                                                return
                                                            end

                                                            v3 = u190.getCasSessionId()

                                                            if v3 ~= nil and v3 ~= "" then
                                                                hydrateKnownSession(v3)
                                                                return
                                                            end
                                                        end

                                                        if not (if not u2 then
                                                                if u26 == nil then
                                                                    false
                                                                else
                                                                    if u26 == "" then
                                                                        false
                                                                    else
                                                                        u190.getCasSessionId() ~= u26
                                                            else
                                                                true)
                                                            and v1.state(false).status == "succeeded" then
                                                            local result = v1.state(false).result
                                                            local sessions = if result == nil then
                                                                nil
                                                            else
                                                                result.sessions
                                                            local v4 = if typeof(sessions) ~= "table" then
                                                                nil
                                                            else
                                                                sessions[1]
                                                            local sessionId_2 = if typeof(v4) ~= "table" then
                                                                nil
                                                            else
                                                                v4.sessionId

                                                            if typeof(sessionId_2) == "string"
                                                                and sessionId_2 ~= "" then
                                                                u38({universeId = universeId, placeId = placeId, sessionId = sessionId_2, accountId = if not FFlagBuildExperienceModelPicker then
                                                                    nil
                                                                else
                                                                    u28})
                                                                return
                                                            end

                                                            u190.markHistoryLoaded()

                                                            if u508 ~= nil then
                                                                if u2 then
                                                                    return
                                                                end

                                                                u508({
                                                                    isLoading = false,
                                                                    session = u190,
                                                                    sessionId = sessionId,
                                                                    universeId = universeId,
                                                                    hydrateHistoryWhen = hydrateHistoryWhen,
                                                                })
                                                            end

                                                            return
                                                        end

                                                        if u508 ~= nil then
                                                            if u2 then
                                                                return
                                                            end

                                                            u508({
                                                                isLoading = false,
                                                                session = u190,
                                                                sessionId = sessionId,
                                                                universeId = universeId,
                                                                hydrateHistoryWhen = hydrateHistoryWhen,
                                                            })
                                                        end

                                                        return
                                                    end

                                                    if u508 ~= nil then
                                                        if u2 then
                                                            return
                                                        end

                                                        u508({
                                                            isLoading = false,
                                                            session = u190,
                                                            sessionId = sessionId,
                                                            universeId = universeId,
                                                            hydrateHistoryWhen = hydrateHistoryWhen,
                                                        })
                                                    end
                                                end)

                                                return function() -- Line: 1425; upvalues: u2 (ref)
                                                    u2 = true
                                                end
                                            end

                                            if u508 ~= nil then
                                                u508({
                                                    isLoading = false,
                                                    session = u190,
                                                    sessionId = sessionId,
                                                    universeId = universeId,
                                                    hydrateHistoryWhen = hydrateHistoryWhen,
                                                })
                                            end
                                        end,
                                        __real_registers[10]
                                    )

                                    __real_registers[10] = {u190, sessionId, u57, u1398}
                                    React.useEffect(
                                        function()
                                            -- Line: 1441
                                            -- upvalues: u190 (val), sessionId (ref), u1639 (val)
                                            -- upvalues: MessageBusService (upval), MessageId (upval), u57 (val)
                                            -- upvalues: EngineFeature (upval)
                                            -- upvalues: FFlagBuildExperiencePrefillSkipsDraftPersist (upval)
                                            -- upvalues: u1388 (val), u1409 (val), BuildAppStorage (upval)
                                            -- upvalues: FFlagBuildChatLimitAndroidComposerText (upval)
                                            -- upvalues: limitComposerText (upval), u1402 (val), u1354 (val)
                                            -- upvalues: FFlagBuildExperiencePromptQueue (upval), u1364 (ref)
                                            -- upvalues: FFlagBuildExperienceInGameShellComposer (upval), u1398 (ref)
                                            -- upvalues: u1379 (val), AppLifecycleObserverService (upval)
                                            if u190 == nil then
                                                return
                                            end

                                            local u1 = false

                                            local function refreshKnownSession()
                                                -- Line: 1446
                                                -- upvalues: u190 (upval), sessionId (upval), u1 (ref), u1639 (upval)
                                                local v1 = u190.getCasSessionId()

                                                if v1 == nil then
                                                    if sessionId ~= nil and sessionId ~= "" then
                                                        v1 = sessionId
                                                    end
                                                elseif v1 == "" and sessionId ~= nil and sessionId ~= "" then
                                                    v1 = sessionId
                                                end

                                                if v1 ~= nil and v1 ~= "" then
                                                    task.spawn(function()
                                                        -- Line: 1454
                                                        -- upvalues: u1 (upval), u190 (upval), u1639 (upval)
                                                        if u190.refreshSession(
                                                                function() -- Line: 1455; upvalues: u1 (upval)
                                                                    return u1
                                                                end,
                                                                true
                                                            )
                                                            and not u1 then
                                                            u1639.current(function()
                                                                -- Line: 1460
                                                                -- upvalues: u1 (upval)
                                                                return u1
                                                            end)
                                                        end
                                                    end)
                                                end
                                            end

                                            local u10 = MessageBusService:Subscribe(
                                                MessageId,
                                                function(a1)
                                                    -- Line: 1467
                                                    -- upvalues: u57 (upval), EngineFeature (upval), u190 (upval)
                                                    -- upvalues: sessionId (upval)
                                                    -- upvalues: FFlagBuildExperiencePrefillSkipsDraftPersist (upval)
                                                    -- upvalues: u1388 (upval), u1409 (upval), BuildAppStorage (upval)
                                                    -- upvalues: FFlagBuildChatLimitAndroidComposerText (upval)
                                                    -- upvalues: limitComposerText (upval), u1402 (upval), u1354 (upval)
                                                    -- upvalues: FFlagBuildExperiencePromptQueue (upval), u1364 (upval)
                                                    -- upvalues: FFlagBuildExperienceInGameShellComposer (upval)
                                                    -- upvalues: u1398 (upval), u1379 (upval), refreshKnownSession (val)
                                                    u57.current = true

                                                    if EngineFeature then
                                                        local v1 = u190.getCasSessionId()

                                                        if v1 == nil then
                                                            if sessionId ~= nil and sessionId ~= "" then
                                                                v1 = sessionId
                                                            end
                                                        elseif v1 == ""
                                                            and sessionId ~= nil
                                                            and sessionId ~= "" then
                                                            v1 = sessionId
                                                        end

                                                        local v2 = FFlagBuildExperiencePrefillSkipsDraftPersist

                                                        if v2 then
                                                            v2 = false

                                                            if u1388.current ~= "" then
                                                                v2 = u1388.current == u1409.current
                                                            end
                                                        end

                                                        if v1 ~= nil and v1 ~= "" and not v2 then
                                                            local v3 = BuildAppStorage.getChatDraft(v1)
                                                                or ""
                                                            local v4 = if not FFlagBuildChatLimitAndroidComposerText then
                                                                v3
                                                            else
                                                                limitComposerText(v3)
                                                            u1402.current = v4
                                                            u1388.current = v4

                                                            u1354(v4)

                                                            if FFlagBuildExperiencePromptQueue then
                                                                u1364(string.gsub(v4, "^%s*(.-)%s*$", "%1") ~= "")
                                                            end

                                                            if FFlagBuildExperienceInGameShellComposer
                                                                and u1398 ~= nil
                                                                and u1398.current ~= nil then
                                                                u1398.current(v4)
                                                            end

                                                            u1379(nil)
                                                        end
                                                    end

                                                    refreshKnownSession()
                                                end,
                                                false,
                                                true
                                            )
                                            local u16 = AppLifecycleObserverService.OnUnhide:Connect(refreshKnownSession)

                                            return function() -- Line: 1502; upvalues: u1 (ref), u10 (val), u16 (val)
                                                u1 = true
                                                u10:Disconnect()
                                                u16:Disconnect()
                                            end
                                        end,
                                        __real_registers[10]
                                    )

                                    __real_registers[10] = {hydrateHistoryWhen, u121, u190, sessionId, u1599}
                                    React.useEffect(
                                        function() -- Line: 1509; upvalues: hydrateHistoryWhen (val), u1599 (val)
                                            if not hydrateHistoryWhen then
                                                return
                                            end

                                            u1599.lockToBottom()
                                        end,
                                        __real_registers[10]
                                    )

                                    __real_registers[10] = {u1354, u1364, u1379}
                                    u2112 = React.useCallback(
                                        function(a1)
                                            -- Line: 1516
                                            -- upvalues: u1388 (val), u1354 (val)
                                            -- upvalues: FFlagBuildExperiencePromptQueue (upval), u1364 (ref)
                                            -- upvalues: FFlagBuildExperienceInGameShellComposer (upval), u1398 (ref)
                                            -- upvalues: u1379 (val)
                                            -- types: a1: string
                                            u1388.current = a1
                                            u1354(a1)

                                            if FFlagBuildExperiencePromptQueue then
                                                u1364(string.gsub(a1, "^%s*(.-)%s*$", "%1") ~= "")
                                            end

                                            if FFlagBuildExperienceInGameShellComposer
                                                and u1398 ~= nil
                                                and u1398.current ~= nil then
                                                u1398.current(a1)
                                            end

                                            u1379(nil)
                                        end,
                                        __real_registers[10]
                                    )
                                    dispatch = if not EngineFeature then 209 else 208
                                else
                                    u2123 = React.useCallback(
                                        function() -- Line: 1534; upvalues: u1413 (val)
                                            if u1413.current ~= nil then
                                                task.cancel(u1413.current)

                                                u1413.current = nil
                                            end
                                        end,
                                        {}
                                    )
                                    dispatch = 210
                                end
                            elseif dispatch < 210 then
                                u2123 = nil
                                dispatch = 210
                            elseif dispatch < 211 then
                                dispatch = if not FFlagBuildExperienceNewGameChatDraft then 212 else 211
                            else
                                u2137 = React.useCallback(
                                    function()
                                        -- Line: 1543
                                        -- upvalues: u1458 (val), u1486 (ref), getNewGameChatDraftKey (upval)
                                        local current = u1458.current

                                        if current ~= nil and current ~= "" then
                                            return current
                                        end

                                        if u1486.current then
                                            return getNewGameChatDraftKey()
                                        end

                                        return nil
                                    end,
                                    {}
                                )
                                dispatch = 213
                            end
                        elseif dispatch < 215 then
                            if dispatch < 213 then
                                u2137 = nil
                                dispatch = 213
                            elseif dispatch < 214 then
                                dispatch = if not EngineFeature then 215 else 214
                            else
                                __real_registers[11] = {u2123, u2137}
                                u2154 = React.useCallback(
                                    function(a1)
                                        -- Line: 1560
                                        -- upvalues: u1402 (val), u2123 (val)
                                        -- upvalues: FFlagBuildExperienceNewGameChatDraft (upval), u2137 (val)
                                        -- upvalues: u1458 (val), u1413 (val), BuildAppStorage (upval)
                                        -- types: a1: string
                                        u1402.current = a1
                                        u2123()

                                        local current = if not FFlagBuildExperienceNewGameChatDraft then
                                            u1458.current
                                        else
                                            u2137()

                                        if current ~= nil and current ~= "" then
                                            u1413.current = task.delay(
                                                0.5,
                                                function()
                                                    -- Line: 1571
                                                    -- upvalues: u1413 (upval), BuildAppStorage (upval), current (val)
                                                    -- upvalues: a1 (val)
                                                    u1413.current = nil
                                                    BuildAppStorage.setChatDraft(current, a1)
                                                end
                                            )
                                        end
                                    end,
                                    __real_registers[11]
                                )
                                dispatch = 216
                            end
                        elseif dispatch < 216 then
                            u2154 = nil
                            dispatch = 216
                        elseif dispatch < 217 then
                            dispatch = if not EngineFeature then 218 else 217
                        else
                            __real_registers[12] = {u2123, u2137}
                            u2167 = React.useCallback(
                                function(a1)
                                    -- Line: 1580
                                    -- upvalues: FFlagBuildExperienceNewGameChatDraft (upval), u2137 (val), u1458 (val)
                                    -- upvalues: u1402 (val), u2123 (val), BuildAppStorage (upval)
                                    -- types: a1: string
                                    local current = if not FFlagBuildExperienceNewGameChatDraft then
                                        u1458.current
                                    else
                                        u2137()

                                    if current ~= nil and current ~= "" then
                                        u1402.current = a1
                                        u2123()
                                        BuildAppStorage.setChatDraft(current, a1)
                                    end
                                end,
                                __real_registers[12]
                            )
                            dispatch = 219
                        end
                    elseif dispatch < 224 then
                        if dispatch < 221 then
                            if dispatch < 219 then
                                u2167 = nil
                                dispatch = 219
                            else
                                dispatch = if dispatch < 220 then
                                    if not EngineFeature then 222 else 220
                                else
                                    if not FFlagBuildExperiencePromptQueue then 222 else 221
                            end
                        elseif dispatch < 222 then
                            __real_registers[13] = {u2167}
                            u2180 = React.useCallback(
                                function(a1)
                                    -- Line: 1598
                                    -- upvalues: u2167 (val), FFlagBuildExperienceNewGameChatDraft (upval), u1486 (ref)
                                    -- upvalues: getNewGameChatDraftKey (upval), BuildAppStorage (upval)
                                    -- types: a1: string
                                    u2167(a1)

                                    if FFlagBuildExperienceNewGameChatDraft and u1486.current then
                                        local v1 = getNewGameChatDraftKey()

                                        if v1 ~= nil then
                                            BuildAppStorage.setChatDraft(v1, a1)
                                        end
                                    end
                                end,
                                __real_registers[13]
                            )
                            dispatch = 223
                        elseif dispatch < 223 then
                            u2180 = nil
                            dispatch = 223
                        else
                            dispatch = if not EngineFeature then 226 else 224
                        end
                    elseif dispatch < 227 then
                        if dispatch < 225 then
                            dispatch = if not FFlagBuildExperiencePromptQueue then 226 else 225
                        else
                            u2188 = if dispatch < 226 then
                                React.useCallback(
                                    function(a1, a2)
                                        -- Line: 1614
                                        -- upvalues: FFlagBuildExperienceNewGameChatDraft (upval)
                                        -- upvalues: getNewGameChatDraftKey (upval), BuildAppStorage (upval)
                                        -- types: a1: string
                                        local v1 = a2.getCasSessionId()

                                        if v1 == nil then
                                            if FFlagBuildExperienceNewGameChatDraft then
                                                v1 = getNewGameChatDraftKey()
                                            end
                                        elseif v1 == "" and FFlagBuildExperienceNewGameChatDraft then
                                            v1 = getNewGameChatDraftKey()
                                        end

                                        if v1 ~= nil and v1 ~= "" then
                                            local v2 = BuildAppStorage.getChatDraft(v1)

                                            if v2 == nil or v2 == "" then
                                                BuildAppStorage.setChatDraft(v1, a1)
                                            end
                                        end
                                    end,
                                    {}
                                )
                            else
                                nil
                            dispatch = 227
                        end
                    elseif dispatch < 228 then
                        dispatch = if not EngineFeature then 229 else 228
                    else
                        if dispatch < 229 then
                            __real_registers[15] = {u2123}
                            u2210 = React.useCallback(
                                function(a1, a2)
                                    -- Line: 1631
                                    -- upvalues: FFlagBuildExperienceNewGameChatDraft (upval), u1486 (ref)
                                    -- upvalues: getNewGameChatDraftKey (upval), BuildAppStorage (upval), u1402 (val)
                                    -- upvalues: u2123 (val)
                                    -- types: a1: string, a2: string?
                                    local v1 = if not FFlagBuildExperienceNewGameChatDraft then
                                        nil
                                    else
                                        if not u1486.current then nil else getNewGameChatDraftKey()

                                    if v1 ~= nil then
                                        BuildAppStorage.setChatDraft(v1, "")
                                    end

                                    if a2 ~= nil and a2 ~= "" and u1402.current == a1 then
                                        u1402.current = ""
                                        u2123()
                                        BuildAppStorage.setChatDraft(a2, "")
                                    end
                                end,
                                __real_registers[15]
                            )
                        else
                            u2210 = nil
                        end

                        dispatch = 230
                    end
                elseif dispatch < 253 then
                    if dispatch < 241 then
                        if dispatch < 235 then
                            if dispatch < 232 then
                                if dispatch < 231 then
                                    __real_registers[16] = {u2112, u2154, u2167}
                                    u2248 = React.useCallback(
                                        function(a1)
                                            -- Line: 1648
                                            -- upvalues: FFlagBuildChatLimitAndroidComposerText (upval)
                                            -- upvalues: limitComposerText (upval), u2112 (val), EngineFeature (upval)
                                            -- upvalues: FFlagBuildExperiencePrefillSkipsDraftPersist (upval)
                                            -- upvalues: u1409 (val), FFlagBuildExperiencePromptQueue (upval)
                                            -- upvalues: u2167 (val), u2154 (val)
                                            -- types: a1: string
                                            u2112(if not FFlagBuildChatLimitAndroidComposerText then a1 else limitComposerText(a1))

                                            if EngineFeature then
                                                local v1

                                                if FFlagBuildExperiencePrefillSkipsDraftPersist then
                                                    local current = u1409.current

                                                    if current ~= nil and v1 == current then
                                                        return
                                                    end

                                                    u1409.current = nil
                                                end

                                                if FFlagBuildExperiencePromptQueue and v1 == "" then
                                                    u2167(v1)
                                                    return
                                                end

                                                u2154(v1)
                                            end
                                        end,
                                        __real_registers[16]
                                    )
                                    dispatch = if not FFlagBuildExperiencePrefillSkipsDraftPersist then
                                        233
                                    else
                                        231
                                else
                                    dispatch = if not EngineFeature then 233 else 232
                                end
                            elseif dispatch < 233 then
                                __real_registers[17] = {u2112}
                                __real_registers[15] = React.useCallback(
                                    function(a1)
                                        -- Line: 1671
                                        -- upvalues: FFlagBuildChatLimitAndroidComposerText (upval)
                                        -- upvalues: limitComposerText (upval), u1409 (val), u2112 (val)
                                        -- types: a1: string
                                        local v1
                                        u1409.current = if not FFlagBuildChatLimitAndroidComposerText then
                                            a1
                                        else
                                            limitComposerText(a1)

                                        u2112(v1)
                                    end,
                                    __real_registers[17]
                                )
                                dispatch = 234
                            elseif dispatch < 234 then
                                __real_registers[15] = u2248
                                dispatch = 234
                            else
                                dispatch = if not FFlagBuildExperienceNewGameChatDraft then 237 else 235
                            end
                        elseif dispatch < 238 then
                            if dispatch < 236 then
                                dispatch = if not EngineFeature then 237 else 236
                            elseif dispatch < 237 then
                                __real_registers[18] = {u1474, u282, u2112}
                                React.useEffect(
                                    function()
                                        -- Line: 1680
                                        -- upvalues: u1474 (val), u282 (val), getNewGameChatDraftKey (upval)
                                        -- upvalues: BuildAppStorage (upval)
                                        -- upvalues: FFlagBuildChatLimitAndroidComposerText (upval)
                                        -- upvalues: limitComposerText (upval), u1388 (val), u1402 (val), u2112 (val)
                                        if not u1474 then
                                            return
                                        end

                                        if u282 ~= nil and u282 ~= "" then
                                            return
                                        end

                                        local v1 = getNewGameChatDraftKey()

                                        if v1 == nil then
                                            return
                                        end

                                        local v2 = BuildAppStorage.getChatDraft(v1) or ""
                                        local v3 = if not FFlagBuildChatLimitAndroidComposerText then
                                            v2
                                        else
                                            limitComposerText(v2)

                                        if v3 ~= "" and u1388.current == "" then
                                            u1402.current = v3
                                            u2112(v3)
                                        end
                                    end,
                                    __real_registers[18]
                                )

                                dispatch = 237
                            else
                                __real_registers[16] = React.useEffect
                                __real_registers[18] = {}
                                dispatch = if not FFlagBuildExperienceModelPicker then 239 else 238
                            end
                        elseif dispatch < 239 then
                            __real_registers[21] = u190
                            dispatch = 240
                        elseif dispatch < 240 then
                            __real_registers[21] = nil
                            dispatch = 240
                        else
                            __real_registers[18][1] = u282
                            __real_registers[18][2] = u2123
                            __real_registers[18][3] = u2112
                            __real_registers[18][4] = __real_registers[21]

                            __real_registers[16](
                                function()
                                    -- Line: 1700
                                    -- upvalues: EngineFeature (upval), u282 (val), u1462 (val), u2123 (val)
                                    -- upvalues: FFlagBuildExperiencePrefillSkipsDraftPersist (upval), u1388 (val)
                                    -- upvalues: u1409 (val), u1402 (val), BuildAppStorage (upval)
                                    -- upvalues: FFlagBuildChatLimitAndroidComposerText (upval)
                                    -- upvalues: limitComposerText (upval), u2112 (val), u1413 (val)
                                    if not EngineFeature then
                                        return
                                    end

                                    if u282 ~= nil and u282 ~= "" then
                                        local v1, v2
                                        local current = u1462.current
                                        u1462.current = u282

                                        u2123()

                                        if not FFlagBuildExperiencePrefillSkipsDraftPersist
                                            or current ~= nil
                                            or u1388.current == "" then
                                            if current ~= nil or u1388.current == "" then
                                                v1 = BuildAppStorage.getChatDraft(u282) or ""
                                                v2 = if not FFlagBuildChatLimitAndroidComposerText then
                                                    v1
                                                else
                                                    limitComposerText(v1)
                                                u1402.current = v2

                                                u2112(v2)
                                            else
                                                u1402.current = u1388.current
                                                BuildAppStorage.setChatDraft(u282, u1388.current)
                                            end
                                        elseif u1388.current == u1409.current then
                                            u1402.current = BuildAppStorage.getChatDraft(u282) or ""
                                        elseif current ~= nil or u1388.current == "" then
                                            v1 = BuildAppStorage.getChatDraft(u282) or ""
                                            v2 = if not FFlagBuildChatLimitAndroidComposerText then
                                                v1
                                            else
                                                limitComposerText(v1)
                                            u1402.current = v2

                                            u2112(v2)
                                        else
                                            u1402.current = u1388.current
                                            BuildAppStorage.setChatDraft(u282, u1388.current)
                                        end

                                        return function()
                                            -- Line: 1729
                                            -- upvalues: u1413 (upval), u2123 (upval), BuildAppStorage (upval)
                                            -- upvalues: u282 (upval), u1402 (upval)
                                            local v1 = u1413.current ~= nil
                                            u2123()

                                            if v1 then
                                                BuildAppStorage.setChatDraft(u282, u1402.current)
                                            end
                                        end
                                    end
                                end,
                                __real_registers[18]
                            )

                            dispatch = if not FFlagBuildChatAttachTextFiles then 242 else 241
                        end
                    elseif dispatch < 247 then
                        if dispatch < 244 then
                            if dispatch < 242 then
                                u2387 = React.useRef({})
                                dispatch = 243
                            elseif dispatch < 243 then
                                u2387 = nil
                                dispatch = 243
                            else
                                dispatch = if not FFlagBuildChatAttachTextFiles then 245 else 244
                            end
                        elseif dispatch < 245 then
                            React.useEffect(
                                function() -- Line: 1750; upvalues: u2387 (val)
                                    return function() -- Line: 1751; upvalues: u2387 (upval)
                                        for i, j in u2387.current do
                                            j:Destroy()
                                        end

                                        table.clear(u2387.current)
                                    end
                                end,
                                {}
                            )

                            dispatch = 245
                        elseif dispatch < 246 then
                            function cancelRemovedTextFileLoads(a1)
                                -- Line: 1761
                                -- upvalues: u2387 (val), chatTypes (upval)
                                -- types: a1: table
                                local current = u2387.current

                                if next(current) == nil then
                                    return
                                end

                                local v1 = {}

                                for i, j in a1 do
                                    v1[(chatTypes.getResourceAttachmentUri(j))] = true
                                end

                                for k, n in current do
                                    if not v1[k] then
                                        current[k] = nil
                                        n:Destroy()
                                    end
                                end
                            end

                            dispatch = if not FFlagBuildChatAttachmentTelemetry then 247 else 246
                        else
                            u2404 = useChatSessionTelemetryGranularity(u190)
                            dispatch = 248
                        end
                    elseif dispatch < 250 then
                        if dispatch < 248 then
                            u2404 = nil
                            dispatch = 248
                        elseif dispatch < 249 then
                            __real_registers[19] = function(a1, a2)
                                -- Line: 1783
                                -- upvalues: FFlagBuildChatAttachTextFiles (upval), cancelRemovedTextFileLoads (val)
                                -- upvalues: u1521 (val), u1517 (val), u1379 (val)
                                -- types: a1: table, a2: boolean?
                                if FFlagBuildChatAttachTextFiles then
                                    cancelRemovedTextFileLoads(a1)
                                end

                                u1521.current = a1
                                u1517(a1)

                                if not FFlagBuildChatAttachTextFiles or not a2 then
                                    u1379(nil)
                                end
                            end

                            __real_registers[20] = function(a1)
                                -- Line: 1794
                                -- upvalues: u1521 (val), chatTypes (upval)
                                -- types: a1: string
                                for i, j in u1521.current do
                                    if chatTypes.getResourceAttachmentUri(j) == a1 then
                                        return i
                                    end
                                end

                                return nil
                            end

                            function addComposerResourceAttachment(a1, a2, a3)
                                -- Line: 1803
                                -- upvalues: u1521 (val), FFlagBuildChatAttachTextFiles (upval)
                                -- upvalues: cancelRemovedTextFileLoads (val), u1517 (val), u1379 (val)
                                -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), attachmentTelemetry (upval)
                                -- upvalues: u2404 (val)
                                -- types: a3: boolean?
                                local v1 = table.clone(u1521.current)
                                table.insert(v1, a1)

                                if FFlagBuildChatAttachTextFiles then
                                    cancelRemovedTextFileLoads(v1)
                                end

                                u1521.current = v1
                                u1517(v1)
                                u1379(nil)

                                if FFlagBuildChatAttachmentTelemetry and a3 ~= true then
                                    attachmentTelemetry.get().logResourceAdded(u2404(), a1, a2)
                                end
                            end

                            dispatch = if not FFlagBuildChatPasteAsAttachment then 250 else 249
                        else
                            __real_registers[21] = React.useCallback(
                                addComposerResourceAttachment,
                                {}
                            )
                            dispatch = 251
                        end
                    elseif dispatch < 251 then
                        __real_registers[21] = nil
                        dispatch = 251
                    elseif dispatch < 252 then
                        dispatch = if not FFlagBuildChatPasteAsAttachment then 253 else 252
                    else
                        __real_registers[22] = React.useCallback(
                            function(a1, a2)
                                -- Line: 1820
                                -- upvalues: u1521 (val), pastedTextAttachment (upval)
                                -- upvalues: FFlagBuildChatPasteDetectedTelemetry (upval), getPasteOutcome (upval)
                                -- upvalues: FIntBuildChatPasteDetectedMinCharacters (upval)
                                -- upvalues: attachmentTelemetry (upval), u2404 (val)
                                -- upvalues: getRemainingResourceAttachments (upval)
                                -- upvalues: FFlagBuildChatAttachmentTelemetry (upval)
                                -- upvalues: FFlagBuildChatAttachTextFiles (upval), cancelRemovedTextFileLoads (val)
                                -- upvalues: u1517 (val), u1379 (val), addComposerResourceAttachment (val)
                                -- types: a1: string
                                local v1
                                local v2 = nil

                                for i, j in u1521.current, v2 do
                                    if pastedTextAttachment.getPastedText(j) == a1 then
                                        return true
                                    end
                                end

                                if FFlagBuildChatPasteDetectedTelemetry then
                                    v1 = assert(utf8.len(a1), "Pasted text must be valid UTF-8")
                                    v2 = getPasteOutcome(a1)

                                    if FIntBuildChatPasteDetectedMinCharacters <= v1 then
                                        attachmentTelemetry.get().logPasteDetected(u2404(), v1, v2, getRemainingResourceAttachments(u1521.current) == 0, a2)
                                    end

                                    if v2 ~= "WithinThreshold" then
                                        return false
                                    end
                                end

                                if getRemainingResourceAttachments(u1521.current) == 0 then
                                    return false
                                end

                                if not FFlagBuildChatAttachmentTelemetry then
                                    addComposerResourceAttachment(pastedTextAttachment.create(a1))
                                else
                                    v1 = pastedTextAttachment.create(a1)
                                    v2 = table.clone(u1521.current)

                                    table.insert(v2, v1)

                                    if FFlagBuildChatAttachTextFiles then
                                        cancelRemovedTextFileLoads(v2)
                                    end

                                    u1521.current = v2
                                    u1517(v2)
                                    u1379(nil)

                                    if FFlagBuildChatAttachmentTelemetry then
                                        attachmentTelemetry.get().logResourceAdded(u2404(), v1, a2)
                                    end
                                end

                                return true
                            end,
                            {}
                        )
                        dispatch = 254
                    end
                elseif dispatch < 264 then
                    if dispatch < 258 then
                        if dispatch < 255 then
                            if dispatch < 254 then
                                __real_registers[22] = nil
                                dispatch = 254
                            else
                                function loadComposerTextFile(a1, a2)
                                    -- Line: 1858
                                    -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), readTextFileAsync (upval)
                                    -- upvalues: u2387 (val), u1521 (val), pickedTextFileAttachment (upval)
                                    -- upvalues: FFlagBuildChatAttachTextFiles (upval), cancelRemovedTextFileLoads (val)
                                    -- upvalues: u1517 (val), u1379 (val), attachmentTelemetry (upval), u2404 (val)
                                    -- types: a1: string, a2: userdata
                                    local v1, v2
                                    local v3 = if not FFlagBuildChatAttachmentTelemetry then nil else nil
                                    local v4 = if not FFlagBuildChatAttachmentTelemetry then nil else nil

                                    if not FFlagBuildChatAttachmentTelemetry then
                                        v1 = readTextFileAsync(a2)
                                    else
                                        local v5
                                        local v6 = os.clock()
                                        v2, v5 = readTextFileAsync(a2)
                                        v1 = v2
                                        v3 = v5
                                        v4 = os.clock() - v6
                                    end

                                    if u2387.current[a1] ~= a2 then
                                        return
                                    end

                                    u2387.current[a1] = nil
                                    local MimeType = a2:GetMimeType()

                                    a2:Destroy()

                                    v2 = table.clone(u1521.current)

                                    for i, j in v2 do
                                        if j.type == "resource" and j.resource.uri == a1 then
                                            v2[i] = (pickedTextFileAttachment.settle(j, v1, MimeType))

                                            if FFlagBuildChatAttachTextFiles then
                                                cancelRemovedTextFileLoads(v2)
                                            end

                                            u1521.current = v2
                                            u1517(v2)

                                            if not FFlagBuildChatAttachTextFiles then
                                                u1379(nil)
                                            end

                                            if FFlagBuildChatAttachmentTelemetry then
                                                attachmentTelemetry.get().logTextFileSettled(u2404(), v2[i], v3, v4)
                                            end

                                            return
                                        end
                                    end
                                end

                                dispatch = if not FFlagBuildChatAttachTextFiles then 256 else 255
                            end
                        elseif dispatch < 256 then
                            __real_registers[24] = React.useCallback(
                                function(a1, a2)
                                    -- Line: 1892
                                    -- upvalues: u1521 (val), getRemainingResourceAttachments (upval)
                                    -- upvalues: FFlagBuildChatAttachmentTelemetry (upval)
                                    -- upvalues: pickedTextFileAttachment (upval), u2387 (val)
                                    -- upvalues: FFlagBuildChatAttachTextFiles (upval), cancelRemovedTextFileLoads (val)
                                    -- upvalues: u1517 (val), u1379 (val), u2404 (val), attachmentTelemetry (upval)
                                    -- upvalues: loadComposerTextFile (val)
                                    -- types: a1: table
                                    local v1
                                    local v2 = table.clone(u1521.current)
                                    local v3 = getRemainingResourceAttachments(v2)
                                    local v4 = {}
                                    local v5 = if not FFlagBuildChatAttachmentTelemetry then nil else {}
                                    local v6 = a1

                                    for i, j in v6 do
                                        if not (v3 < i) then
                                            v1 = pickedTextFileAttachment.createLoading(j:GetName())
                                            u2387.current[v1.resource.uri] = j

                                            table.insert(v2, v1)
                                            table.insert(v4, v1.resource.uri)

                                            if FFlagBuildChatAttachmentTelemetry then
                                                table.insert(
                                                    v5,
                                                    {attachment = v1, file = j}
                                                )
                                            end
                                        else
                                            j:Destroy()
                                        end
                                    end

                                    if #v4 == 0 then
                                        return
                                    end

                                    if FFlagBuildChatAttachTextFiles then
                                        cancelRemovedTextFileLoads(v2)
                                    end

                                    u1521.current = v2
                                    u1517(v2)
                                    u1379(nil)

                                    if FFlagBuildChatAttachmentTelemetry then
                                        v6 = u2404()

                                        for k, n in v5 do
                                            attachmentTelemetry.get().logResourceAdded(v6, n.attachment, a2, n.file)
                                        end
                                    end

                                    for m, i5 in v4 do
                                        task.spawn(loadComposerTextFile, i5, u2387.current[i5])
                                    end
                                end,
                                {}
                            )
                            dispatch = 257
                        elseif dispatch < 257 then
                            __real_registers[24] = nil
                            dispatch = 257
                        else
                            __real_registers[25] = function(a1)
                                -- Line: 1929
                                -- upvalues: u1521 (val), FFlagBuildChatAttachTextFiles (upval)
                                -- upvalues: cancelRemovedTextFileLoads (val), u1517 (val), u1379 (val)
                                -- types: a1: number
                                local v1 = table.clone(u1521.current)
                                table.remove(v1, a1)

                                if FFlagBuildChatAttachTextFiles then
                                    cancelRemovedTextFileLoads(v1)
                                end

                                u1521.current = v1
                                u1517(v1)
                                u1379(nil)
                            end

                            __real_registers[26] = function()
                                -- Line: 1935
                                -- upvalues: FFlagBuildChatAttachTextFiles (upval), cancelRemovedTextFileLoads (val)
                                -- upvalues: u1521 (val), u1517 (val), u1379 (val)
                                local v1 = {}

                                if FFlagBuildChatAttachTextFiles then
                                    cancelRemovedTextFileLoads(v1)
                                end

                                u1521.current = v1
                                u1517(v1)
                                u1379(nil)
                            end

                            u2508 = React.useRef(__real_registers[19])
                            u2508.current = __real_registers[19]
                            __real_registers[27] = React.useLayoutEffect
                            __real_registers[28] = {a1.universeId, a1.placeId}

                            __real_registers[27](
                                function() -- Line: 1940; upvalues: u1530 (val), a1 (val), u2508 (val)
                                    local current = u1530.current

                                    if current.universeId ~= a1.universeId
                                        or current.placeId ~= a1.placeId then
                                        u2508.current({})
                                    end

                                    u1530.current = {universeId = a1.universeId, placeId = a1.placeId}
                                end,
                                __real_registers[28]
                            )

                            dispatch = if not FFlagBuildChatAttachPhotos then 259 else 258
                        end
                    elseif dispatch < 261 then
                        if dispatch < 259 then
                            u2559 = React.useRef({})
                            dispatch = 260
                        elseif dispatch < 260 then
                            u2559 = nil
                            dispatch = 260
                        else
                            dispatch = if not FFlagBuildChatAttachPhotos then 262 else 261
                        end
                    elseif dispatch < 262 then
                        u2570 = React.useRef(u190)
                        dispatch = 263
                    elseif dispatch < 263 then
                        u2570 = nil
                        dispatch = 263
                    else
                        dispatch = if not FFlagBuildChatAttachPhotos then 265 else 264
                    end
                elseif dispatch < 270 then
                    if dispatch < 267 then
                        if dispatch < 265 then
                            u2570.current = u190
                            dispatch = 265
                        elseif dispatch < 266 then
                            dispatch = if not FFlagBuildChatAttachPhotos then 267 else 266
                        else
                            React.useEffect(
                                function() -- Line: 1961; upvalues: u2559 (val)
                                    return function() -- Line: 1962; upvalues: u2559 (upval)
                                        for i, j in u2559.current do
                                            j.cancel()
                                        end

                                        table.clear(u2559.current)
                                    end
                                end,
                                {}
                            )

                            dispatch = 267
                        end
                    elseif dispatch < 268 then
                        function cancelRemovedPickedImageUploads(a1)
                            -- Line: 1972
                            -- upvalues: u2559 (val)
                            -- types: a1: table
                            local current = u2559.current

                            if next(current) == nil then
                                return
                            end

                            local v1 = {}

                            for i, j in a1 do
                                if j.id ~= nil then
                                    v1[j.id] = true
                                end
                            end

                            for k, n in current do
                                if not v1[k] then
                                    current[k] = nil
                                    n.cancel()
                                end
                            end
                        end

                        __real_registers[29] = function(a1)
                            -- Line: 1991
                            -- upvalues: FFlagBuildChatAttachPhotos (upval), cancelRemovedPickedImageUploads (val)
                            -- upvalues: u1512 (val), u1508 (val)
                            -- types: a1: table
                            if FFlagBuildChatAttachPhotos then
                                cancelRemovedPickedImageUploads(a1)
                            end

                            u1512.current = a1
                            u1508(a1)
                        end

                        __real_registers[30] = function(a1)
                            -- Line: 2001
                            -- upvalues: FFlagBuildChatAttachPhotos (upval)
                            -- types: a1: table
                            local v1 = nil
                            local v2 = nil

                            for i, j in a1, v1, v2 do
                                if FFlagBuildChatAttachPhotos and j.id ~= nil then
                                    continue
                                end

                                if j.uploadStatus == "failed" then
                                    return true
                                end
                            end

                            return false
                        end

                        function updateComposerImage(a1, a2)
                            -- Line: 2014
                            -- upvalues: u1512 (val), FFlagBuildChatAttachPhotos (upval)
                            -- upvalues: cancelRemovedPickedImageUploads (val), u1508 (val)
                            -- types: a2: function
                            local current = u1512.current
                            local v1 = table.clone(current)

                            for i, j in current do
                                if j.capture == a1 then
                                    v1[i] = (a2(j))

                                    if FFlagBuildChatAttachPhotos then
                                        cancelRemovedPickedImageUploads(v1)
                                    end

                                    u1512.current = v1
                                    u1508(v1)

                                    return v1
                                end
                            end

                            return current
                        end

                        function updateComposerPickedImage(a1, a2)
                            -- Line: 2028
                            -- upvalues: u1512 (val), FFlagBuildChatAttachPhotos (upval)
                            -- upvalues: cancelRemovedPickedImageUploads (val), u1508 (val)
                            -- types: a1: string, a2: function
                            local v1 = table.clone(u1512.current)

                            for i, j in v1 do
                                if j.id == a1 then
                                    v1[i] = (a2(j))

                                    if FFlagBuildChatAttachPhotos then
                                        cancelRemovedPickedImageUploads(v1)
                                    end

                                    u1512.current = v1
                                    u1508(v1)

                                    return
                                end
                            end
                        end

                        function reportPickedImageUpload(a1, a2)
                            -- Line: 2039
                            -- upvalues: u2570 (val), reportPickedImageUploadFinished (upval)
                            local current = u2570.current
                            reportPickedImageUploadFinished(
                                {
                                    universeId = if current == nil then nil else current.universeId,
                                    placeId = if current == nil then nil else current.placeId,
                                    conversationId = if current == nil then nil else current.getCasSessionId(),
                                },
                                a1,
                                a2
                            )
                        end

                        function onPickedImageUploadUpdate(a1, a2)
                            -- Line: 2051
                            -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), attachmentTelemetry (upval)
                            -- upvalues: u2404 (val), reportPickedImageUpload (val), updateComposerPickedImage (val)
                            -- upvalues: pickedImageAttachment (upval)
                            -- types: a1: string
                            if FFlagBuildChatAttachmentTelemetry then
                                attachmentTelemetry.get().logPickedImageUpdate(u2404(), a1, a2)
                            elseif a2.status == "Approved" then
                                reportPickedImageUpload("Approved", a2.durations)
                            elseif a2.status == "Failed" then
                                reportPickedImageUpload(a2.error, a2.durations)
                            end

                            updateComposerPickedImage(
                                a1,
                                function(a1) -- Line: 2059; upvalues: a2 (val), pickedImageAttachment (upval)
                                    if a2.status == "Loaded" then
                                        return pickedImageAttachment.withPreview(a1, a2.content, a2.aspectRatio)
                                    end

                                    if a2.status == "Approved" then
                                        return pickedImageAttachment.approve(a1, a2.assetId)
                                    end

                                    return pickedImageAttachment.fail(a1, a2.error)
                                end
                            )
                        end

                        function beginComposerImageUpload(a1)
                            -- Line: 2070
                            -- upvalues: u1503 (val), u1499 (val), updateComposerImage (val)
                            -- upvalues: FFlagBuildChatCaptureUploadConsistency (upval)
                            -- upvalues: FFlagBuildChatAttachPhotos (upval), u1379 (val)
                            -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), uploadCaptureAsync (upval)
                            -- upvalues: attachmentTelemetry (upval), u2404 (val), u20 (val)
                            local u39
                            u1503.current = u1503.current + 1
                            local current = u1503.current
                            u1499.current[a1] = current
                            local v1 = updateComposerImage(
                                a1,
                                function(a1) -- Line: 2075
                                    local v1 = table.clone(a1)
                                    v1.uri = nil
                                    v1.uploadStatus = "uploading"
                                    v1.uploadError = nil

                                    return v1
                                end
                            )

                            if FFlagBuildChatCaptureUploadConsistency then
                                u1379(nil)
                            else
                                local v2
                                local v3 = nil
                                local v4 = nil

                                for i, j in v1, v3, v4 do
                                    if not FFlagBuildChatAttachPhotos then
                                        if j.uploadStatus ~= "failed" then
                                            continue
                                        else
                                            v2 = true
                                        end
                                    elseif j.id ~= nil or j.uploadStatus ~= "failed" then
                                        continue
                                    else
                                        v2 = true
                                    end

                                    if not v2 then
                                        u1379(nil)
                                    end

                                    u39 = if not FFlagBuildChatAttachmentTelemetry then
                                        nil
                                    else
                                        os.clock()
                                    ;((uploadCaptureAsync(a1)):andThen(function(a1_2)
                                        -- Line: 2088
                                        -- upvalues: u1499 (upval), a1 (val), current (val), updateComposerImage (upval)
                                        -- upvalues: FFlagBuildChatAttachmentTelemetry (upval)
                                        -- upvalues: attachmentTelemetry (upval), u2404 (upval), u39 (val)
                                        -- upvalues: FFlagBuildChatCaptureUploadConsistency (upval)
                                        -- upvalues: FFlagBuildChatAttachPhotos (upval), u1379 (upval)
                                        if u1499.current[a1] ~= current then
                                            return
                                        end

                                        u1499.current[a1] = nil
                                        local v1 = updateComposerImage(
                                            a1,
                                            function(a1) -- Line: 2093; upvalues: a1_2 (val)
                                                local v1 = table.clone(a1)
                                                v1.uri = ("rbxassetid://%*"):format(a1_2.assetId)
                                                v1.uploadStatus = "uploaded"
                                                v1.uploadError = nil

                                                return v1
                                            end
                                        )

                                        if FFlagBuildChatAttachmentTelemetry then
                                            (attachmentTelemetry.get()).logCaptureUploaded(u2404(), v1, a1, tostring(a1_2.assetId), os.clock() - u39)
                                        end

                                        if not FFlagBuildChatCaptureUploadConsistency then
                                            local v2
                                            local v3 = nil
                                            local v4 = nil

                                            for i, j in v1, v3, v4 do
                                                if not FFlagBuildChatAttachPhotos then
                                                    if j.uploadStatus ~= "failed" then
                                                        continue
                                                    else
                                                        v2 = true
                                                    end
                                                elseif j.id ~= nil or j.uploadStatus ~= "failed" then
                                                    continue
                                                else
                                                    v2 = true
                                                end

                                                if not v2 then
                                                    u1379(nil)
                                                end

                                                return
                                            end

                                            if true then
                                                u1379(nil)
                                            end
                                        end
                                    end)):catch(function(a1_2)
                                        -- Line: 2114
                                        -- upvalues: u1499 (upval), a1 (val), current (val)
                                        -- upvalues: FFlagBuildChatAttachmentTelemetry (upval)
                                        -- upvalues: updateComposerImage (upval), attachmentTelemetry (upval)
                                        -- upvalues: u2404 (upval), u39 (val)
                                        -- upvalues: FFlagBuildChatCaptureUploadConsistency (upval), u1379 (upval)
                                        -- upvalues: u20 (upval)
                                        if u1499.current[a1] ~= current then
                                            return
                                        end

                                        u1499.current[a1] = nil

                                        if not FFlagBuildChatAttachmentTelemetry then
                                            updateComposerImage(
                                                a1,
                                                function(a1) -- Line: 2131; upvalues: a1_2 (val)
                                                    local v1 = table.clone(a1)
                                                    v1.uri = nil
                                                    v1.uploadStatus = "failed"
                                                    v1.uploadError = a1_2

                                                    return v1
                                                end
                                            )
                                        else
                                            local v1 = updateComposerImage(
                                                a1,
                                                function(a1) -- Line: 2120; upvalues: a1_2 (val)
                                                    local v1 = table.clone(a1)
                                                    v1.uri = nil
                                                    v1.uploadStatus = "failed"
                                                    v1.uploadError = a1_2

                                                    return v1
                                                end
                                            )
                                            attachmentTelemetry.get().logCaptureUploadFailed(u2404(), v1, a1, a1_2, os.clock() - u39)
                                        end

                                        if not FFlagBuildChatCaptureUploadConsistency then
                                            u1379(u20)
                                        end
                                    end)

                                    return
                                end

                                if true then
                                    u1379(nil)
                                end
                            end

                            u39 = if not FFlagBuildChatAttachmentTelemetry then nil else os.clock()
                            ;((uploadCaptureAsync(a1)):andThen(function(a1_2)
                                -- Line: 2088
                                -- upvalues: u1499 (upval), a1 (val), current (val), updateComposerImage (upval)
                                -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), attachmentTelemetry (upval)
                                -- upvalues: u2404 (upval), u39 (val), FFlagBuildChatCaptureUploadConsistency (upval)
                                -- upvalues: FFlagBuildChatAttachPhotos (upval), u1379 (upval)
                                if u1499.current[a1] ~= current then
                                    return
                                end

                                u1499.current[a1] = nil
                                local v1 = updateComposerImage(
                                    a1,
                                    function(a1) -- Line: 2093; upvalues: a1_2 (val)
                                        local v1 = table.clone(a1)
                                        v1.uri = ("rbxassetid://%*"):format(a1_2.assetId)
                                        v1.uploadStatus = "uploaded"
                                        v1.uploadError = nil

                                        return v1
                                    end
                                )

                                if FFlagBuildChatAttachmentTelemetry then
                                    (attachmentTelemetry.get()).logCaptureUploaded(u2404(), v1, a1, tostring(a1_2.assetId), os.clock() - u39)
                                end

                                if not FFlagBuildChatCaptureUploadConsistency then
                                    local v2
                                    local v3 = nil
                                    local v4 = nil

                                    for i, j in v1, v3, v4 do
                                        if not FFlagBuildChatAttachPhotos then
                                            if j.uploadStatus ~= "failed" then
                                                continue
                                            else
                                                v2 = true
                                            end
                                        elseif j.id ~= nil or j.uploadStatus ~= "failed" then
                                            continue
                                        else
                                            v2 = true
                                        end

                                        if not v2 then
                                            u1379(nil)
                                        end

                                        return
                                    end

                                    if true then
                                        u1379(nil)
                                    end
                                end
                            end)):catch(function(a1_2)
                                -- Line: 2114
                                -- upvalues: u1499 (upval), a1 (val), current (val)
                                -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), updateComposerImage (upval)
                                -- upvalues: attachmentTelemetry (upval), u2404 (upval), u39 (val)
                                -- upvalues: FFlagBuildChatCaptureUploadConsistency (upval), u1379 (upval), u20 (upval)
                                if u1499.current[a1] ~= current then
                                    return
                                end

                                u1499.current[a1] = nil

                                if not FFlagBuildChatAttachmentTelemetry then
                                    updateComposerImage(
                                        a1,
                                        function(a1) -- Line: 2131; upvalues: a1_2 (val)
                                            local v1 = table.clone(a1)
                                            v1.uri = nil
                                            v1.uploadStatus = "failed"
                                            v1.uploadError = a1_2

                                            return v1
                                        end
                                    )
                                else
                                    local v1 = updateComposerImage(
                                        a1,
                                        function(a1) -- Line: 2120; upvalues: a1_2 (val)
                                            local v1 = table.clone(a1)
                                            v1.uri = nil
                                            v1.uploadStatus = "failed"
                                            v1.uploadError = a1_2

                                            return v1
                                        end
                                    )
                                    attachmentTelemetry.get().logCaptureUploadFailed(u2404(), v1, a1, a1_2, os.clock() - u39)
                                end

                                if not FFlagBuildChatCaptureUploadConsistency then
                                    u1379(u20)
                                end
                            end)
                        end

                        function setComposerImages(a1, a2)
                            -- Line: 2145
                            -- upvalues: u1512 (val), FFlagBuildChatAttachmentTelemetry (upval), chatConstants (upval)
                            -- upvalues: FFlagBuildChatCaptureUploadConsistency (upval)
                            -- upvalues: FFlagBuildChatAttachPhotos (upval), u1499 (val)
                            -- upvalues: cancelRemovedPickedImageUploads (val), u1508 (val), u1379 (val), u2404 (val)
                            -- upvalues: attachmentTelemetry (upval), beginComposerImageUpload (val)
                            -- types: a1: table
                            local current, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
                            local dispatch = 0

                            while true do
                                if dispatch < 55 then
                                    if dispatch < 43 then
                                        if dispatch < 2 then
                                            if dispatch < 1 then
                                                current = u1512.current
                                                v8 = {}
                                                v9 = {}
                                                dispatch = if not FFlagBuildChatAttachmentTelemetry then 2 else 1
                                            else
                                                v10 = {}
                                                dispatch = 3
                                            end
                                        elseif dispatch < 3 then
                                            v10 = nil
                                            dispatch = 3
                                        else
                                            v11 = math.min(#a1, chatConstants.MAX_IMAGE_ATTACHMENTS)
                                            local dispatchExit = nil
                                            v1, v2 = a1, a2

                                            for i11 = 1, v11 do
                                                local dispatch2 = 4

                                                while true do
                                                    if dispatch2 < 24 then
                                                        if dispatch2 < 14 then
                                                            if dispatch2 < 10 then
                                                                if dispatch2 < 5 then
                                                                    v14 = v1[i11]
                                                                    v3 = v14
                                                                    dispatch2 = if not FFlagBuildChatCaptureUploadConsistency then
                                                                        15
                                                                    else
                                                                        5
                                                                elseif dispatch2 < 6 then
                                                                    dispatch2 = if v14.capture == nil then
                                                                        22
                                                                    else
                                                                        6
                                                                else
                                                                    v4 = nil
                                                                    v5 = current
                                                                    v6 = nil
                                                                    v7 = nil
                                                                    local dispatchExit2 = nil

                                                                    for i12, i13 in v5, v6, v7 do
                                                                        local dispatch3 = 7

                                                                        while true do
                                                                            if not (dispatch3 < 8) then
                                                                                v4 = i13
                                                                                dispatchExit2 = 10
                                                                                break
                                                                            end

                                                                            if i13.capture ~= v14.capture then
                                                                                break
                                                                            else
                                                                                dispatch3 = 8
                                                                            end
                                                                        end

                                                                        if dispatchExit2 then
                                                                            break
                                                                        end
                                                                    end

                                                                    if not dispatchExit2 then end

                                                                    dispatch2 = 10
                                                                end
                                                            elseif dispatch2 < 12 then
                                                                if dispatch2 < 11 then
                                                                    dispatch2 = if v4 == nil then 12 else 11
                                                                else
                                                                    v3 = v4
                                                                    dispatch2 = 22
                                                                end
                                                            elseif dispatch2 < 13 then
                                                                dispatch2 = if v14.uri ~= nil then 22 else 13
                                                            elseif v14.uploadStatus ~= nil then
                                                                break
                                                            else
                                                                dispatch2 = 14
                                                            end
                                                        elseif dispatch2 < 17 then
                                                            dispatch2 = if dispatch2 < 15 then
                                                                22
                                                            else
                                                                if dispatch2 < 16 then
                                                                    if v14.capture == nil then 22 else 16
                                                                else
                                                                    if v14.uri ~= nil then 22 else 17
                                                        elseif not (dispatch2 < 22) then
                                                            dispatch2 = if dispatch2 < 23 then
                                                                if not FFlagBuildChatAttachPhotos then 31 else 23
                                                            else
                                                                if v14.id == nil then 31 else 24
                                                        elseif dispatch2 < 18 then
                                                            dispatch2 = if v14.uploadStatus ~= nil then
                                                                22
                                                            else
                                                                18
                                                        else
                                                            v4 = current
                                                            v5 = nil
                                                            v6 = nil
                                                            local dispatchExit3 = nil

                                                            for i14, i15 in v4, v5, v6 do
                                                                local dispatch4 = 19

                                                                while true do
                                                                    if not (dispatch4 < 20) then
                                                                        v3 = i15
                                                                        dispatchExit3 = 22
                                                                        break
                                                                    end

                                                                    if i15.capture ~= v14.capture then
                                                                        break
                                                                    else
                                                                        dispatch4 = 20
                                                                    end
                                                                end

                                                                if dispatchExit3 then
                                                                    break
                                                                end
                                                            end

                                                            if not dispatchExit3 then end

                                                            dispatch2 = 22
                                                        end
                                                    elseif dispatch2 < 34 then
                                                        if dispatch2 < 30 then
                                                            if dispatch2 < 28 then
                                                                v4 = nil
                                                                v5 = current
                                                                v6 = nil
                                                                v7 = nil
                                                                local dispatchExit4 = nil

                                                                for i16, i17 in v5, v6, v7 do
                                                                    local dispatch5 = 25

                                                                    while true do
                                                                        if not (dispatch5 < 26) then
                                                                            v4 = i17
                                                                            dispatchExit4 = 28
                                                                            break
                                                                        end

                                                                        if i17.id ~= v14.id then
                                                                            break
                                                                        else
                                                                            dispatch5 = 26
                                                                        end
                                                                    end

                                                                    if dispatchExit4 then
                                                                        break
                                                                    end
                                                                end

                                                                if not dispatchExit4 then end

                                                                dispatch2 = 28
                                                            elseif dispatch2 < 29 then
                                                                dispatch2 = if v4 == nil then 30 else 29
                                                            else
                                                                v3 = v4
                                                                dispatch2 = 31
                                                            end
                                                        elseif dispatch2 < 32 then
                                                            if not (dispatch2 < 31) then
                                                                dispatch2 = if v3.uri == nil then 34 else 32
                                                            elseif v14.uri == nil then
                                                                break
                                                            else
                                                                dispatch2 = 31
                                                            end
                                                        elseif dispatch2 < 33 then
                                                            dispatch2 = if v3.uploadStatus ~= nil then
                                                                34
                                                            else
                                                                33
                                                        else
                                                            v3 = table.clone(v3)
                                                            v3.uploadStatus = "uploaded"
                                                            dispatch2 = 41
                                                        end
                                                    elseif dispatch2 < 38 then
                                                        if dispatch2 < 36 then
                                                            dispatch2 = if dispatch2 < 35 then
                                                                if v3.capture == nil then 41 else 35
                                                            else
                                                                if v3.uri ~= nil then 41 else 36
                                                        elseif dispatch2 < 37 then
                                                            dispatch2 = if v3.uploadStatus ~= nil then
                                                                41
                                                            else
                                                                37
                                                        else
                                                            v3 = table.clone(v3)
                                                            v3.uploadStatus = "uploading"

                                                            table.insert(v9, v3.capture)

                                                            dispatch2 = if not FFlagBuildChatAttachmentTelemetry then
                                                                41
                                                            else
                                                                38
                                                        end
                                                    elseif not (dispatch2 < 40) then
                                                        if not (dispatch2 < 41) then
                                                            table.insert(v8, v3)
                                                            break
                                                        end

                                                        table.insert(v10, v3)

                                                        dispatch2 = 41
                                                    elseif dispatch2 < 39 then
                                                        dispatch2 = if v3.attachmentId ~= nil then 41 else 39
                                                    else
                                                        v3.attachmentId = (game:GetService("HttpService")):GenerateGUID(false)
                                                        dispatch2 = if v2 == nil then 41 else 40
                                                    end
                                                end

                                                if dispatchExit then
                                                    break
                                                end
                                            end

                                            if not dispatchExit then end

                                            dispatch = 43
                                        end
                                    elseif dispatch < 53 then
                                        if dispatch < 52 then
                                            v11 = current
                                            v12 = nil
                                            v13 = nil
                                            local dispatchExit5 = nil

                                            for i18, i19 in v11, v12, v13 do
                                                local dispatch6 = 44

                                                while true do
                                                    if not (dispatch6 < 49) then
                                                        if not (dispatch6 < 50) then
                                                            u1499.current[i19.capture] = nil
                                                            break
                                                        end

                                                        if i19.capture == nil then
                                                            break
                                                        else
                                                            dispatch6 = 50
                                                        end
                                                    elseif dispatch6 < 48 then
                                                        v4 = false
                                                        v5 = v8
                                                        v6 = nil
                                                        v7 = nil
                                                        local dispatchExit6 = nil

                                                        for i20, i21 in v5, v6, v7 do
                                                            local dispatch7 = 45

                                                            while true do
                                                                if not (dispatch7 < 46) then
                                                                    v4 = true
                                                                    dispatchExit6 = 48
                                                                    break
                                                                end

                                                                if i21.capture ~= i19.capture then
                                                                    break
                                                                else
                                                                    dispatch7 = 46
                                                                end
                                                            end

                                                            if dispatchExit6 then
                                                                break
                                                            end
                                                        end

                                                        if not dispatchExit6 then end

                                                        dispatch6 = 48
                                                    elseif v4 then
                                                        break
                                                    else
                                                        dispatch6 = 49
                                                    end
                                                end

                                                if dispatchExit5 then
                                                    break
                                                end
                                            end

                                            dispatch = 52
                                        else
                                            dispatch = if not FFlagBuildChatAttachPhotos then 54 else 53
                                        end
                                    elseif dispatch < 54 then
                                        cancelRemovedPickedImageUploads(v8)

                                        dispatch = 54
                                    else
                                        u1512.current = v8
                                        u1508(v8)

                                        dispatch = if FFlagBuildChatCaptureUploadConsistency then 63 else 55
                                    end
                                elseif dispatch < 64 then
                                    if dispatch < 62 then
                                        if dispatch < 61 then
                                            v12 = v8
                                            v13 = nil
                                            v14 = nil
                                            local dispatchExit7 = nil

                                            for i22, i23 in v12, v13, v14 do
                                                local dispatch8 = 56

                                                while true do
                                                    if not (dispatch8 < 58) then
                                                        if not (dispatch8 < 59) then
                                                            v11 = true
                                                            dispatchExit7 = 62
                                                            break
                                                        end

                                                        if i23.uploadStatus ~= "failed" then
                                                            break
                                                        else
                                                            dispatch8 = 59
                                                        end
                                                    elseif dispatch8 < 57 then
                                                        dispatch8 = if not FFlagBuildChatAttachPhotos then
                                                            58
                                                        else
                                                            57
                                                    elseif i23.id ~= nil then
                                                        break
                                                    else
                                                        dispatch8 = 58
                                                    end
                                                end

                                                if dispatchExit7 then
                                                    break
                                                end
                                            end

                                            dispatch = if dispatchExit7 == 62 then 62 else 61
                                        else
                                            v11 = false
                                            dispatch = 62
                                        end
                                    elseif dispatch < 63 then
                                        dispatch = if v11 then 64 else 63
                                    else
                                        u1379(nil)

                                        dispatch = 64
                                    end
                                elseif dispatch < 66 then
                                    dispatch = if dispatch < 65 then
                                        if not FFlagBuildChatAttachmentTelemetry then 69 else 65
                                    else
                                        if v2 == nil then 69 else 66
                                elseif dispatch < 69 then
                                    v11 = u2404()
                                    v12 = v10
                                    v13 = nil
                                    v14 = nil
                                    local dispatchExit8 = nil

                                    for i24, i25 in v12, v13, v14 do
                                        local dispatch9 = 67

                                        while true do
                                            attachmentTelemetry.get().logImageAdded(v11, i25, v2)
                                            break
                                        end

                                        if dispatchExit8 then
                                            break
                                        end
                                    end

                                    if not dispatchExit8 then end

                                    dispatch = 69
                                else
                                    if not (dispatch < 72) then
                                        return
                                    end

                                    v11 = v9
                                    v12 = nil
                                    v13 = nil
                                    local dispatchExit9 = nil

                                    for i26, i27 in v11, v12, v13 do
                                        local dispatch10 = 70

                                        while true do
                                            beginComposerImageUpload(i27)
                                            break
                                        end

                                        if dispatchExit9 then
                                            break
                                        end
                                    end

                                    dispatch = 72
                                end
                            end
                        end

                        u2793 = React.useRef(setComposerImages)
                        u2793.current = setComposerImages
                        dispatch = if not FFlagBuildChatAttachPhotos then 269 else 268
                    else
                        __real_registers[31] = if dispatch < 269 then
                            React.useCallback(
                                function(a1, a2)
                                    -- Line: 2245
                                    -- upvalues: getPhotoAttachmentFlow (upval), u1512 (val)
                                    -- upvalues: getRemainingImageAttachments (upval)
                                    -- upvalues: FFlagBuildChatAttachmentTelemetry (upval)
                                    -- upvalues: pickedImageAttachment (upval), FFlagBuildChatAttachPhotos (upval)
                                    -- upvalues: cancelRemovedPickedImageUploads (val), u1508 (val), u2404 (val)
                                    -- upvalues: attachmentTelemetry (upval)
                                    -- upvalues: FFlagBuildChatCaptureUploadConsistency (upval), u1379 (val)
                                    -- upvalues: u2559 (val), startPickedImageUpload (upval)
                                    -- upvalues: onPickedImageUploadUpdate (val)
                                    -- types: a1: table
                                    local v1, v2
                                    local v3 = getPhotoAttachmentFlow()

                                    if v3 == nil then
                                        for i, j in a1 do
                                            j:Destroy()
                                        end

                                        error("addComposerPickedImages needs a photo attachment flow")
                                    end

                                    local v4 = table.clone(u1512.current)
                                    local v5 = getRemainingImageAttachments(v4)
                                    local v6 = {}
                                    local v7 = if not FFlagBuildChatAttachmentTelemetry then nil else {}
                                    local v8 = a1
                                    local v9 = nil

                                    for k, n in v8, nil, v9 do
                                        if not (v5 < k) then
                                            v1, v2 = pickedImageAttachment.createLoading()
                                            table.insert(v4, v1)

                                            table.insert(
                                                v6,
                                                {id = v2, file = n}
                                            )

                                            if FFlagBuildChatAttachmentTelemetry then
                                                table.insert(
                                                    v7,
                                                    {image = v1, file = n}
                                                )
                                            end
                                        else
                                            n:Destroy()
                                        end
                                    end

                                    if #v6 == 0 then
                                        return
                                    end

                                    if FFlagBuildChatAttachPhotos then
                                        cancelRemovedPickedImageUploads(v4)
                                    end

                                    u1512.current = v4
                                    u1508(v4)

                                    if FFlagBuildChatAttachmentTelemetry then
                                        v8 = u2404()

                                        for m, i5 in v7 do
                                            attachmentTelemetry.get().logImageAdded(v8, i5.image, a2, i5.file)
                                        end
                                    end

                                    if FFlagBuildChatCaptureUploadConsistency then
                                        u1379(nil)
                                    else
                                        v9 = nil
                                        local v10 = nil

                                        for i6, i7 in v4, v9, v10 do
                                            if not FFlagBuildChatAttachPhotos then
                                                if i7.uploadStatus ~= "failed" then
                                                    continue
                                                else
                                                    v8 = true
                                                end
                                            elseif i7.id ~= nil or i7.uploadStatus ~= "failed" then
                                                continue
                                            else
                                                v8 = true
                                            end

                                            if not v8 then
                                                u1379(nil)
                                            end

                                            for i8, i9 in v6 do
                                                local id = i9.id
                                                u2559.current[id] = (startPickedImageUpload(
                                                    i9.file,
                                                    v3,
                                                    function(a1)
                                                        -- Line: 2287
                                                        -- upvalues: onPickedImageUploadUpdate (upval), id (val)
                                                        onPickedImageUploadUpdate(id, a1)
                                                    end
                                                ))

                                                if FFlagBuildChatAttachmentTelemetry then
                                                    attachmentTelemetry.get().watchPickedImageUpload(id, u2559.current[id].getStep)
                                                end
                                            end

                                            return
                                        end

                                        if true then
                                            u1379(nil)
                                        end
                                    end

                                    for i10, i11 in v6 do
                                        local id = i11.id
                                        u2559.current[id] = (startPickedImageUpload(
                                            i11.file,
                                            v3,
                                            function(a1)
                                                -- Line: 2287
                                                -- upvalues: onPickedImageUploadUpdate (upval), id (val)
                                                onPickedImageUploadUpdate(id, a1)
                                            end
                                        ))

                                        if FFlagBuildChatAttachmentTelemetry then
                                            attachmentTelemetry.get().watchPickedImageUpload(id, u2559.current[id].getStep)
                                        end
                                    end
                                end,
                                {}
                            )
                        else
                            nil
                        dispatch = 270
                    end
                elseif dispatch < 273 then
                    if dispatch < 271 then
                        function retryComposerPickedImage(a1, a2)
                            -- Line: 2300
                            -- upvalues: u2559 (val), pickedImageAttachment (upval)
                            -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), attachmentTelemetry (upval)
                            -- upvalues: u2404 (val), getAttachmentEventParameters (upval)
                            -- upvalues: updateComposerPickedImage (val)
                            -- types: a1: string
                            local v1 = u2559.current[a1]

                            if v1 ~= nil and pickedImageAttachment.canRetry(a2) then
                                if FFlagBuildChatAttachmentTelemetry then
                                    attachmentTelemetry.get().logRetryClick(u2404(), getAttachmentEventParameters.forImage(a2))
                                end

                                updateComposerPickedImage(a1, pickedImageAttachment.retry)
                                v1.retry()
                            end
                        end

                        __real_registers[32] = function(a1)
                            -- Line: 2314
                            -- upvalues: u1512 (val), FFlagBuildChatAttachPhotos (upval), retryComposerPickedImage (val)
                            -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), attachmentTelemetry (upval)
                            -- upvalues: u2404 (val), getAttachmentEventParameters (upval)
                            -- upvalues: beginComposerImageUpload (val)
                            -- types: a1: number
                            local v1 = u1512.current[a1]

                            if FFlagBuildChatAttachPhotos and v1 ~= nil and v1.id ~= nil then
                                retryComposerPickedImage(v1.id, v1)
                                return
                            end

                            if v1 ~= nil and v1.capture ~= nil and v1.uploadStatus == "failed" then
                                if FFlagBuildChatAttachmentTelemetry then
                                    attachmentTelemetry.get().logRetryClick(u2404(), getAttachmentEventParameters.forImage(v1))
                                end

                                beginComposerImageUpload(v1.capture)
                            end
                        end

                        dispatch = if not FFlagBuildChatAttachTextFiles then 272 else 271
                    else
                        __real_registers[33] = if dispatch < 272 then
                            chatTypes.hasPendingResourceAttachment(__real_registers[5])
                        else
                            false
                        dispatch = 273
                    end
                elseif dispatch < 279 then
                    __real_registers[34] = __real_registers[4]
                    __real_registers[35] = nil
                    __real_registers[36] = nil
                    local dispatchExit = nil

                    for i, j in __real_registers[34], __real_registers[35], __real_registers[36] do
                        local dispatch2 = 274

                        while true do
                            if dispatch2 < 276 then
                                dispatch2 = if dispatch2 < 275 then
                                    if j.uri == nil then 277 else 275
                                else
                                    if j.uploadStatus == "uploading" then 277 else 276
                            else
                                if not (dispatch2 < 277) then
                                    __real_registers[33] = true
                                    dispatchExit = 279
                                    break
                                end

                                if j.uploadStatus ~= "failed" then
                                    break
                                else
                                    dispatch2 = 277
                                end
                            end
                        end

                        if dispatchExit then
                            break
                        end
                    end

                    if not dispatchExit then end

                    dispatch = 279
                elseif dispatch < 280 then
                    __real_registers[34] = nil
                    __real_registers[35] = nil
                    dispatch = if not FFlagBuildChatAttachTextFiles then 285 else 280
                else
                    __real_registers[36] = __real_registers[5]
                    __real_registers[37] = nil
                    __real_registers[38] = nil
                    local dispatchExit2 = nil

                    for k, n in __real_registers[36], __real_registers[37], __real_registers[38] do
                        local dispatch3 = 281

                        while true do
                            if not (dispatch3 < 282) then
                                if not (dispatch3 < 283) then
                                    __real_registers[34] = n.loadError
                                    break
                                end

                                if n.loadError == nil then
                                    break
                                else
                                    dispatch3 = 283
                                end
                            elseif n.type ~= "resource" then
                                break
                            else
                                dispatch3 = 282
                            end
                        end

                        if dispatchExit2 then
                            break
                        end
                    end

                    if not dispatchExit2 then end

                    dispatch = 285
                end
            elseif dispatch < 338 then
                if dispatch < 315 then
                    if dispatch < 303 then
                        if dispatch < 297 then
                            if dispatch < 294 then
                                if dispatch < 286 then
                                    dispatch = if not FFlagBuildChatAttachPhotos then 294 else 286
                                else
                                    __real_registers[36] = __real_registers[4]
                                    __real_registers[37] = nil
                                    __real_registers[38] = nil
                                    local dispatchExit3 = nil

                                    for m, i5 in __real_registers[36], __real_registers[37], __real_registers[38] do
                                        local dispatch4 = 287

                                        while true do
                                            if dispatch4 < 290 then
                                                if dispatch4 < 288 then
                                                    dispatch4 = if i5.loadError == nil then 289 else 288
                                                elseif dispatch4 < 289 then
                                                    __real_registers[34] = i5.loadError
                                                    __real_registers[35] = FIntBuildChatPhotoMaxFileBytes
                                                    break
                                                elseif not FFlagBuildChatCaptureUploadConsistency then
                                                    break
                                                else
                                                    dispatch4 = 290
                                                end
                                            elseif not (dispatch4 < 291) then
                                                if not (dispatch4 < 292) then
                                                    __real_registers[34] = "UploadFailed"
                                                    break
                                                end

                                                if i5.uploadStatus ~= "failed" then
                                                    break
                                                else
                                                    dispatch4 = 292
                                                end
                                            elseif i5.capture == nil then
                                                break
                                            else
                                                dispatch4 = 291
                                            end
                                        end

                                        if dispatchExit3 then
                                            break
                                        end
                                    end

                                    if not dispatchExit3 then end

                                    dispatch = 294
                                end
                            elseif dispatch < 295 then
                                dispatch = if FFlagBuildChatAttachTextFiles then 296 else 295
                            elseif dispatch < 296 then
                                dispatch = if not FFlagBuildChatAttachPhotos then 297 else 296
                            else
                                __real_registers[36] = useAttachmentLoadErrorText(__real_registers[34], __real_registers[35])
                                dispatch = 298
                            end
                        elseif dispatch < 300 then
                            if dispatch < 298 then
                                __real_registers[36] = nil
                                dispatch = 298
                            elseif dispatch < 299 then
                                __real_registers[39] = {u190, sessionId, u2248, u1379, u10}
                                u3269 = React.useCallback(
                                    function(a1)
                                        -- Line: 2372
                                        -- upvalues: u609 (val), u605 (val), u190 (val), sessionId (ref), u601 (val)
                                        -- upvalues: u1388 (val), u2248 (val), creatorAgentChat (upval), u10 (val)
                                        -- upvalues: u1379 (val)
                                        -- types: a1: number
                                        return function(a1_2, a2)
                                            -- Line: 2373
                                            -- upvalues: u609 (upval), a1 (val), u605 (upval), u190 (upval)
                                            -- upvalues: sessionId (upval), u601 (upval), u1388 (upval), u2248 (upval)
                                            -- upvalues: creatorAgentChat (upval), u10 (upval), u1379 (upval)
                                            -- types: a1_2: string?, a2: number?
                                            if u609.current == a1 then
                                                local v1
                                                local current = u605.current
                                                local v2 = sessionId

                                                if current == nil or current.session ~= u190 then
                                                    v1 = false
                                                elseif v2 == nil then
                                                    v1 = true
                                                elseif v2 ~= "" then
                                                    v1 = true

                                                    if current.sessionId ~= v2 then
                                                        v1 = false

                                                        if current.sessionId == nil then
                                                            v1 = current.session.getCasSessionId()
                                                                == v2
                                                        end
                                                    end
                                                else
                                                    v1 = true
                                                end

                                                if v1 then
                                                    v1 = false
                                                    local current_2 = u601.current

                                                    if current_2 ~= nil then
                                                        v1 = next(current_2.getLocalToolActions(false).onAnswerSelectedByToolCallId)
                                                            ~= nil
                                                    end

                                                    if a1_2 ~= nil and u1388.current == "" and not v1 then
                                                        u2248(a1_2)
                                                    end

                                                    local v3 = creatorAgentChat.getToolResultFailureComposerError(a2)
                                                    v3 = u10:Format(v3)

                                                    u1379(v3)
                                                end
                                            end
                                        end
                                    end,
                                    __real_registers[39]
                                )
                                __real_registers[38] = nil
                                onPromptFailure = a1.onPromptFailure
                                dispatch = if not FFlagBuildExperienceModelPicker then 304 else 299
                            else
                                __real_registers[40], u3292 = React.useState(nil)
                                dispatch = if __real_registers[40] == nil then 302 else 300
                            end
                        elseif dispatch < 301 then
                            dispatch = if __real_registers[40].owner ~= u190 then 302 else 301
                        else
                            __real_registers[38] = if dispatch < 302 then __real_registers[40] else nil
                            dispatch = 303
                        end
                    elseif dispatch < 309 then
                        if dispatch < 306 then
                            if dispatch < 304 then
                                __real_registers[41] = React.useCallback
                                __real_registers[42] = {u190, a1.onPromptFailure}
                                onPromptFailure = __real_registers[41](
                                    function(a1_2, a2)
                                        -- Line: 2409
                                        -- upvalues: CreatorAgentChat (upval), u3292 (val), u190 (val), a1 (val)
                                        -- types: a1_2: number?
                                        if a1_2 == CreatorAgentChat.ErrorCodes.OutOfCredits then
                                            u3292(function(a1)
                                                -- Line: 2411
                                                -- upvalues: a2 (val), u190 (upval)
                                                -- types: a1: table?
                                                return {count = if not a1 then 1 else a1.count + 1, reason = a2, owner = u190}
                                            end)
                                        end

                                        if a1.onPromptFailure ~= nil then
                                            a1.onPromptFailure(a1_2, a2)
                                        end
                                    end,
                                    __real_registers[42]
                                )
                                dispatch = 304
                            elseif dispatch < 305 then
                                __real_registers[40] = React.useCallback
                                __real_registers[41] = {
                                    u219,
                                    a1.createUniverseOnFirstPrompt,
                                    onPromptFailure,
                                    a1.onProjectResolved,
                                    sessionId,
                                    u1604,
                                    u33,
                                    u28,
                                    u1599,
                                    u2248,
                                    u1379,
                                    u702,
                                    u538,
                                    u10,
                                    u2180,
                                    u2188,
                                    u303,
                                }
                                u4072 = __real_registers[40](
                                    function(a1_2, a2, a3, a4, a5, a6)
                                        -- Line: 2422
                                        -- upvalues: u609 (val), EngineFeature (upval)
                                        -- upvalues: FFlagBuildExperiencePromptQueue (upval), u1458 (val), u2188 (val)
                                        -- upvalues: FFlagBuildExperienceModelPicker (upval), u219 (ref)
                                        -- upvalues: GetBuildCreatorCreditRefreshStore (upval), u702 (val), u690 (val)
                                        -- upvalues: u538 (val), onPromptFailure (ref), u1604 (val), u2793 (val)
                                        -- upvalues: u2508 (val), u303 (ref), u2248 (val), u2180 (val)
                                        -- upvalues: creatorAgentChat (upval), u10 (val), u1379 (val), u1599 (val)
                                        -- upvalues: a1 (val), sessionId (ref), u28 (ref), u33 (val)
                                        -- types: a1_2: number, a3: string?, a4: table?, a5: table?
                                        if u609.current ~= a1_2 then
                                            if EngineFeature
                                                and FFlagBuildExperiencePromptQueue
                                                and a2 ~= nil
                                                and a3 ~= nil
                                                and u1458.current ~= a6.getCasSessionId() then
                                                u2188(a3, a6)
                                            end

                                            return
                                        end

                                        if FFlagBuildExperienceModelPicker
                                            and u219 ~= nil
                                            and not u219.current then
                                            GetBuildCreatorCreditRefreshStore(false).settled()

                                            if EngineFeature
                                                and FFlagBuildExperiencePromptQueue
                                                and a2 ~= nil
                                                and a3 ~= nil then
                                                u2188(a3, a6)
                                            end

                                            return
                                        end

                                        u702(nil)

                                        u690.current = nil
                                        u538(nil)

                                        if FFlagBuildExperienceModelPicker then
                                            GetBuildCreatorCreditRefreshStore(false).settled()
                                        end

                                        if a2 == nil then
                                            if a6.placeId ~= nil then
                                                u1604(a6.placeId, "Completed")
                                            end

                                            u1599.scrollToBottomAfterSend()

                                            local v1 = a6.getCasSessionId()

                                            if v1 ~= nil and v1 ~= "" then
                                                if a1.createUniverseOnFirstPrompt
                                                    and sessionId == nil
                                                    and a6.universeId ~= nil then
                                                    local v2 = {universeId = a6.universeId, placeId = a6.placeId, sessionId = v1}

                                                    if not FFlagBuildExperienceModelPicker then
                                                        u33(v2)
                                                    else
                                                        local v3 = table.clone(v2)
                                                        v3.accountId = u28

                                                        u33(v3)
                                                    end

                                                    if a1.onProjectResolved ~= nil then
                                                        a1.onProjectResolved(v2)
                                                    end
                                                end

                                                task.spawn(function()
                                                    -- Line: 2535
                                                    -- upvalues: a6 (val), u609 (upval), a1_2 (val)
                                                    a6.refreshSession(function()
                                                        -- Line: 2536
                                                        -- upvalues: u609 (upval), a1_2 (upval)
                                                        return u609.current ~= a1_2
                                                    end)
                                                end)
                                            end

                                            return
                                        end

                                        if onPromptFailure ~= nil then
                                            onPromptFailure(a2.errorCode, a2.outOfCreditsReason)
                                        end

                                        if a6.placeId ~= nil then
                                            u1604(a6.placeId, "Idle")
                                        end

                                        if a4 ~= nil then
                                            u2793.current(a4)
                                        end

                                        if a5 ~= nil then
                                            u2508.current(a5)
                                        end

                                        local current = if not FFlagBuildExperiencePromptQueue then
                                            nil
                                        else
                                            if u303 == nil then
                                                nil
                                            else
                                                if a2.queueConflictReason ~= "queue_nonempty" then
                                                    nil
                                                else
                                                    if a3 == nil then nil else u303.current

                                        if a3 ~= nil then
                                            u2248(a3)

                                            if EngineFeature and FFlagBuildExperiencePromptQueue then
                                                u2180(a3)
                                            end

                                            if current == nil then
                                                u1379((u10:Format((creatorAgentChat.getPromptFailureComposerError(a2)))))
                                            end
                                        end

                                        if current ~= nil then
                                            task.defer(function() -- Line: 2498; upvalues: current (val)
                                                current()
                                            end)
                                        end

                                        task.spawn(function()
                                            -- Line: 2502
                                            -- upvalues: a6 (val), u609 (upval), a1_2 (val)
                                            a6.refreshSession(function()
                                                -- Line: 2503
                                                -- upvalues: u609 (upval), a1_2 (upval)
                                                return u609.current ~= a1_2
                                            end)
                                        end)
                                    end,
                                    __real_registers[41]
                                )
                                u4113 = React.useRef(hydrateHistoryWhen)
                                __real_registers[41] = React.useEffect
                                __real_registers[42] = {
                                    hydrateHistoryWhen,
                                    u121,
                                    hasOpenTurn,
                                    u736,
                                    #messages,
                                    u1599,
                                }

                                __real_registers[41](
                                    function()
                                        -- Line: 2565
                                        -- upvalues: hydrateHistoryWhen (val), u4113 (val), u121 (val)
                                        -- upvalues: hasOpenTurn (val), u736 (val), u1599 (val)
                                        local v1 = hydrateHistoryWhen and not u4113.current
                                        u4113.current = hydrateHistoryWhen

                                        if u121 or not hydrateHistoryWhen then
                                            return
                                        end

                                        if not v1 and not hasOpenTurn and u736 == nil then
                                            return
                                        end

                                        u1599.scrollToBottomUnconditionally()
                                        task.defer(u1599.scrollToBottomUnconditionally)
                                        task.delay(0.15, u1599.scrollToBottomUnconditionally)
                                    end,
                                    __real_registers[42]
                                )

                                __real_registers[42] = {
                                    u1001,
                                    u190,
                                    sessionId,
                                    u143,
                                    hasOpenTurn,
                                    u736,
                                    placeId,
                                    u1604,
                                    u4072,
                                    u1599,
                                    u702,
                                    u592,
                                    u3269,
                                    u63,
                                }
                                React.useEffect(
                                    function()
                                        -- Line: 2596
                                        -- upvalues: u601 (val), u605 (val), u190 (val), sessionId (ref), u592 (val)
                                        -- upvalues: u609 (val), u690 (val), placeId (ref), u1604 (val)
                                        -- upvalues: creatorAgentChat (upval), u4072 (val), u3269 (val), u63 (val)
                                        -- upvalues: u702 (val), u1599 (val), u1001 (val)
                                        -- upvalues: FFlagBuildExperienceOpenTurnResume (upval), u736 (val), u143 (val)
                                        -- upvalues: hasOpenTurn (val)
                                        local v1, v2, v3

                                        if u601.current ~= nil then
                                            local current = u605.current
                                            local v4 = sessionId

                                            if current == nil or current.session ~= u190 then
                                                v1 = false
                                            elseif v4 == nil then
                                                v1 = true
                                            elseif v4 ~= "" then
                                                v1 = true

                                                if current.sessionId ~= v4 then
                                                    v1 = false

                                                    if current.sessionId == nil then
                                                        v1 = current.session.getCasSessionId() == v4
                                                    end
                                                end
                                            else
                                                v1 = true
                                            end

                                            if v1 then
                                                return
                                            end
                                        end

                                        if u592 ~= nil or u190 == nil then
                                            return
                                        end

                                        local v5 = u190
                                        local v6 = v5.getCasSessionId()

                                        if typeof(v6) ~= "string" or v6 == "" then
                                            local universeId = v5.universeId
                                            local placeId_2 = v5.placeId
                                            v1 = if universeId == nil then
                                                nil
                                            else
                                                if placeId_2 == nil then
                                                    nil
                                                else
                                                    ("%*:%*"):format(universeId, placeId_2)
                                        else
                                            v1 = v6
                                        end

                                        if v1 == nil then
                                            return
                                        end

                                        local function attachResumedTurn(a1, a2)
                                            -- Line: 2618
                                            -- upvalues: u609 (upval), u690 (upval), placeId (upval), u1604 (upval)
                                            -- upvalues: creatorAgentChat (upval), u190 (upval), u4072 (upval)
                                            -- upvalues: u3269 (upval), u63 (upval), u702 (upval), u1599 (upval)
                                            -- types: a2: number?
                                            local v1 = u609
                                            v1.current = v1.current + 1
                                            local current = u609.current
                                            u690.current = a2

                                            if placeId ~= nil then
                                                u1604(placeId, "Loading")
                                            end

                                            local createResumedAssistantTurn = creatorAgentChat.createResumedAssistantTurn
                                            local v2 = if a2 == nil then nil else a2 - 1
                                            local v3 = u3269(current)
                                            local v4 = createResumedAssistantTurn(
                                                u190,
                                                a1,
                                                function(a1)
                                                    -- Line: 2628
                                                    -- upvalues: u4072 (upval), current (val), u190 (upval)
                                                    u4072(current, a1, nil, nil, nil, u190)
                                                end,
                                                v2,
                                                v3,
                                                u63
                                            )

                                            u702(v4, u190)
                                            v4.start()
                                            u1599.scrollToBottomUnconditionally()
                                        end

                                        local activeTurnState = if u1001.activeTurnItemIndex == nil then
                                            nil
                                        else
                                            u1001.activeTurnState
                                        local activeTurnStartSequenceId = u1001.activeTurnStartSequenceId
                                        local activeTurnSequenceIds = u1001.activeTurnSequenceIds

                                        if FFlagBuildExperienceOpenTurnResume and activeTurnState == nil then
                                            activeTurnState = u1001.openTurnState
                                            activeTurnStartSequenceId = u1001.openTurnStartSequenceId
                                            activeTurnSequenceIds = u1001.openTurnSequenceIds
                                        end

                                        if activeTurnState ~= nil and not activeTurnState.isDone then
                                            v2 = activeTurnStartSequenceId

                                            if u690.current == v2 and u736 ~= nil then
                                                return
                                            end

                                            v3 = u143.resumeTurnFromHistory(v1, activeTurnState, activeTurnSequenceIds)

                                            if v3 ~= nil then
                                                attachResumedTurn(v3, v2)
                                            end

                                            return
                                        end

                                        u690.current = nil
                                        v2 = u143.getActiveTurnHandle(v1)
                                        v3 = if v2 == nil then nil else v2.state(false)
                                        local v7 = false

                                        if v2 ~= nil then
                                            v7 = false

                                            if v3 ~= nil then
                                                v7 = not v3.isDone
                                            end
                                        end

                                        if not hasOpenTurn and not v7 then
                                            return
                                        end

                                        if v7 then
                                            attachResumedTurn(v2, nil)
                                        end
                                    end,
                                    __real_registers[42]
                                )

                                dispatch = if not FFlagBuildExperienceResumeAfterStop then 306 else 305
                            else
                                __real_registers[42] = {u1001, u592}
                                React.useEffect(
                                    function()
                                        -- Line: 2700
                                        -- upvalues: u592 (val), cancelledTurnResume (upval), u1001 (val), u560 (val)
                                        if u592 ~= nil
                                            and cancelledTurnResume.isCancelConfirmed(u592, u1001) then
                                            u560(nil)
                                        end
                                    end,
                                    __real_registers[42]
                                )

                                dispatch = 306
                            end
                        elseif dispatch < 307 then
                            __real_registers[41] = React.useCallback
                            __real_registers[42] = {
                                u268,
                                u353,
                                u618,
                                u240,
                                u625,
                                u1384,
                                u10,
                                onPromptFailure,
                                u4072,
                                u1604,
                                u1599,
                                u702,
                                u538,
                                u3269,
                                u63,
                                u1066,
                            }
                            __real_registers[43] = sessionId
                            dispatch = if not FFlagSendTemplateContextWithPrompt then 308 else 307
                        else
                            __real_registers[44] = if dispatch < 308 then u127 else nil
                            dispatch = 309
                        end
                    elseif dispatch < 312 then
                        if dispatch < 310 then
                            __real_registers[42][17] = u2210
                            __real_registers[42][18] = __real_registers[43]
                            __real_registers[42][19] = __real_registers[44]
                            u5486 = __real_registers[41](
                                function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15)
                                    -- Line: 2711
                                    -- upvalues: FFlagSendTemplateContextWithPrompt (upval), u127 (val), u538 (val)
                                    -- upvalues: u1066 (ref), EngineFeature (upval), u2210 (val), sessionId (ref)
                                    -- upvalues: FFlagBuildExperienceRestoreStoppedPrompt (upval), u1495 (ref)
                                    -- upvalues: FFlagBuildExperienceLibrary (upval)
                                    -- upvalues: FFlagBuildExperiencePromptQueue (upval)
                                    -- upvalues: FFlagBuildExperienceModelPicker (upval), current (ref)
                                    -- upvalues: creatorAgentChat (upval), u601 (val), u609 (val), u702 (val)
                                    -- upvalues: u690 (val), u1604 (val), u4072 (val), u3269 (val), u63 (val)
                                    -- upvalues: FFlagBuildChatPromptAttachmentTelemetry (upval), u1599 (val)
                                    -- upvalues: u618 (ref), u625 (ref), beginBuildModelSend (upval), u268 (ref)
                                    -- upvalues: CreatorCredit (upval), CreatorAgentChat (upval), u353 (ref)
                                    -- upvalues: u327 (upval), FFlagBuildExperiencePaywallBlockTelemetry (upval)
                                    -- upvalues: FFlagBuildExperienceChatOpenId (upval), LocalizationStrings (upval)
                                    -- upvalues: GetBuildCreatorCreditRefreshStore (upval), onPromptFailure (ref)
                                    -- upvalues: sendBuildExperienceEvent (upval), getPromptStartParameters (upval)
                                    -- upvalues: FFlagBuildExperiencePromptIsInExperienceTelemetry (upval), u1384 (val)
                                    -- upvalues: u10 (val)
                                    -- types: a2: string, a4: table?, a5: table?, a6: number, a7: number?, a8: string?
                                    -- types: a9: function?, a10: function?, a11: function?, a13: function?
                                    if FFlagSendTemplateContextWithPrompt and a15 ~= nil then
                                        u127.current = {session = a1, promptText = a2, selection = a15}
                                    end

                                    local function startAdmitted(a1_2)
                                        -- Line: 2732
                                        -- upvalues: u538 (upval), a2 (val), a4 (val), a5 (val), a7 (val), u1066 (upval)
                                        -- upvalues: EngineFeature (upval), a8 (val), u2210 (upval), a1 (val)
                                        -- upvalues: sessionId (upval), FFlagBuildExperienceRestoreStoppedPrompt (upval)
                                        -- upvalues: u1495 (upval), a6 (val), a9 (val)
                                        -- upvalues: FFlagBuildExperienceLibrary (upval), a11 (val)
                                        -- upvalues: FFlagBuildExperiencePromptQueue (upval), a14 (val)
                                        -- upvalues: FFlagBuildExperienceModelPicker (upval), a12 (ref), current (upval)
                                        -- upvalues: creatorAgentChat (upval), a3 (val), u601 (upval), u609 (upval)
                                        -- upvalues: u702 (upval), u690 (upval), u1604 (upval), a10 (val), u4072 (upval)
                                        -- upvalues: u3269 (upval), u63 (upval), a15 (val)
                                        -- upvalues: FFlagBuildChatPromptAttachmentTelemetry (upval), u1599 (upval)
                                        local v1
                                        u538({
                                            text = a2,
                                            images = a4,
                                            resourceAttachments = a5,
                                            afterSequenceId = a7,
                                        })

                                        local v2 = u1066

                                        if EngineFeature and a8 ~= nil then
                                            local u11 = v2

                                            function v2(a1_2)
                                                -- Line: 2742
                                                -- upvalues: u11 (val), u2210 (upval), a8 (upval), a1 (upval)
                                                -- upvalues: sessionId (upval)
                                                -- types: a1_2: number?
                                                if u11 ~= nil then
                                                    u11(a1_2)
                                                end

                                                local v1 = u2210
                                                local v2 = a1.getCasSessionId() or sessionId

                                                v1(a8, v2)
                                            end
                                        end

                                        if FFlagBuildExperienceRestoreStoppedPrompt and u1495 ~= nil then
                                            local u16 = v2
                                            local u17 = u1495

                                            function v2(a1)
                                                -- Line: 2753
                                                -- upvalues: u17 (val), a6 (upval), u16 (val)
                                                -- types: a1: number?
                                                u17.current = a6

                                                if u16 ~= nil then
                                                    u16(a1)
                                                end
                                            end
                                        end

                                        if a9 ~= nil then
                                            local u21 = v2

                                            function v2(a1_2)
                                                -- Line: 2763
                                                -- upvalues: u21 (val), a9 (upval), a1 (upval)
                                                -- types: a1_2: number?
                                                if u21 ~= nil then
                                                    u21(a1_2)
                                                end

                                                a9(a1.getCasSessionId())
                                            end
                                        end

                                        local v3 = if not FFlagBuildExperienceLibrary then
                                            nil
                                        else
                                            if a11 == nil then
                                                nil
                                            else
                                                function()
                                                    -- Line: 2771
                                                    -- upvalues: EngineFeature (upval), a8 (upval), u2210 (upval)
                                                    -- upvalues: a1 (upval), sessionId (upval), a11 (upval)
                                                    if EngineFeature and a8 ~= nil then
                                                        local v1 = u2210
                                                        local v2 = a1.getCasSessionId() or sessionId

                                                        v1(a8, v2)
                                                    end

                                                    a11(a1.getCasSessionId())
                                                end

                                        if FFlagBuildExperiencePromptQueue
                                            and a14 ~= nil
                                            and a14.onReceived ~= nil then
                                            local u34 = v2
                                            local onReceived = a14.onReceived

                                            function v2(a1)
                                                -- Line: 2782
                                                -- upvalues: u34 (val), onReceived (val)
                                                -- types: a1: number?
                                                if u34 ~= nil then
                                                    u34(a1)
                                                end

                                                onReceived(a1)
                                            end
                                        end

                                        if FFlagBuildExperienceModelPicker and a12 ~= nil then
                                            local u40 = a12
                                            local u42 = v2

                                            if u42 ~= nil then
                                                function v2(a1)
                                                    -- Line: 2793
                                                    -- upvalues: u40 (val), u42 (val)
                                                    -- types: a1: number?
                                                    if u40.isCurrent() then
                                                        u42(a1)
                                                    end
                                                end
                                            end

                                            local u47 = v3

                                            if u47 ~= nil then
                                                function v3() -- Line: 2801; upvalues: u40 (val), u47 (val)
                                                    if u40.isCurrent() then
                                                        u47()
                                                    end
                                                end
                                            end
                                        end

                                        if not FFlagBuildExperiencePromptQueue or a14 == nil then
                                            v1 = nil
                                        else
                                            v1 = {onCompleted = a14.onCompleted}
                                            v1.queueClaimId = if not FFlagBuildExperiencePromptQueue then
                                                nil
                                            else
                                                a14.queueClaimId
                                        end

                                        if FFlagBuildExperiencePromptQueue and current then
                                            local v4 = v1 or {}
                                            v4.queueMarker = true
                                            v1 = v4
                                        end

                                        local u70 = nil
                                        local createLiveAssistantTurn = creatorAgentChat.createLiveAssistantTurn

                                        local function v5(a1_2)
                                            -- Line: 2826
                                            -- upvalues: FFlagBuildExperienceModelPicker (upval), a12 (upval)
                                            -- upvalues: u601 (upval), u70 (ref), u609 (upval), a6 (upval), u702 (upval)
                                            -- upvalues: u690 (upval), u538 (upval), a1 (upval), u1604 (upval)
                                            -- upvalues: a10 (upval), u4072 (upval), a8 (upval)
                                            -- upvalues: FFlagBuildExperiencePromptQueue (upval), a4 (upval), a5 (upval)
                                            local v1

                                            if FFlagBuildExperienceModelPicker and a12 ~= nil then
                                                v1 = a12.isCurrent()
                                                a12.release()

                                                if not v1 then
                                                    if u601.current == u70 and u609.current == a6 then
                                                        u702(nil)

                                                        u690.current = nil
                                                        u538(nil)

                                                        if a1.placeId ~= nil then
                                                            u1604(a1.placeId, "Idle")
                                                        end
                                                    end

                                                    if a10 ~= nil then
                                                        a10()
                                                    end

                                                    return
                                                end
                                            end

                                            v1 = u4072
                                            local v2 = if not FFlagBuildExperiencePromptQueue then
                                                a4
                                            else
                                                if a8 ~= nil then a4 else nil
                                            local v3 = if not FFlagBuildExperiencePromptQueue then
                                                a5
                                            else
                                                if a8 ~= nil then a5 else nil

                                            v1(a6, a1_2, a8, v2, v3, a1)

                                            if a10 ~= nil then
                                                a10()
                                            end
                                        end

                                        local v6 = u3269(a6)
                                        local sessionId_2 = if not FFlagBuildExperienceModelPicker then
                                            nil
                                        else
                                            if a1_2 == nil then nil else a1_2.sessionId
                                        local v7 = if not FFlagBuildExperienceModelPicker then
                                            nil
                                        else
                                            if a12 == nil then
                                                nil
                                            else
                                                function() -- Line: 2873; upvalues: a12 (upval)
                                                    return not a12.isCurrent()
                                                end
                                        u70 = createLiveAssistantTurn(
                                            a1,
                                            a3,
                                            v5,
                                            v6,
                                            u63,
                                            v2,
                                            v3,
                                            if not FFlagBuildExperienceModelPicker then nil else a1_2,
                                            sessionId_2,
                                            v7,
                                            a15,
                                            v1,
                                            if not FFlagBuildChatPromptAttachmentTelemetry then
                                                nil
                                            else
                                                {images = a4, resourceAttachments = a5}
                                        )

                                        if a1.placeId ~= nil then
                                            u1604(a1.placeId, "Loading")
                                        end

                                        u702(u70, a1)
                                        u1599.scrollToBottomAfterSend()
                                        u70.start()
                                    end

                                    if not FFlagBuildExperienceModelPicker then
                                        startAdmitted(nil)
                                        return
                                    end

                                    local u37 = u618
                                    local u38 = u625
                                    local v1 = a12

                                    if not v1 then
                                        v1 = beginBuildModelSend(if u268 == nil then nil else u268.entry, CreatorCredit.getCreatorCreditStore(false), CreatorAgentChat.experimentOverride.getPromptExperiment(CreatorAgentChat.experimentOverride.getKey(a1.getCasSessionId()) or u353), if not u327 or u353 == nil then nil else CreatorAgentChat.experimentOverride.getInternalSelection(CreatorAgentChat.experimentOverride.getKey(a1.getCasSessionId()) or u353, false))
                                    end

                                    a12 = v1

                                    if a12 == nil then
                                        if a10 ~= nil then
                                            a10()
                                        end

                                        return
                                    end

                                    local u110 = a12
                                    local u111 = {
                                        started = false,
                                        attempt = u110,
                                        onTerminal = a10,
                                        restoreDraft = a13,
                                    }
                                    u37.current = u111

                                    u38(true)

                                    local u135 = os.clock()
                                    local u147 = if not FFlagBuildExperiencePaywallBlockTelemetry then
                                        nil
                                    else
                                        if not FFlagBuildExperienceChatOpenId then
                                            nil
                                        else
                                            CreatorAgentChat.chatOpenTelemetry.getChatOpenIdForUniverse(a1.universeId)

                                    task.spawn(function()
                                        -- Line: 2929
                                        -- upvalues: u110 (val), a1 (val), u609 (upval), a6 (val), u37 (val), u111 (val)
                                        -- upvalues: u38 (val), u538 (upval), LocalizationStrings (upval)
                                        -- upvalues: creatorAgentChat (upval), GetBuildCreatorCreditRefreshStore (upval)
                                        -- upvalues: onPromptFailure (upval)
                                        -- upvalues: FFlagBuildExperiencePaywallBlockTelemetry (upval), u147 (val)
                                        -- upvalues: sendBuildExperienceEvent (upval)
                                        -- upvalues: FFlagBuildChatPromptAttachmentTelemetry (upval)
                                        -- upvalues: getPromptStartParameters (upval), a4 (val), a5 (val)
                                        -- upvalues: FFlagBuildExperiencePromptIsInExperienceTelemetry (upval)
                                        -- upvalues: u135 (val), a13 (val), u1384 (upval), u10 (upval), a10 (val)
                                        -- upvalues: startAdmitted (val)
                                        local success, err, v1 = pcall(u110.prepare, a1)
                                        local v2 = not u110.isCurrent() or u609.current ~= a6

                                        if not v2 and success and err ~= nil then
                                            u38(false)

                                            u111.started = true
                                            startAdmitted(err)

                                            return
                                        end

                                        u110.release()

                                        if u37.current == u111 then
                                            u37.current = nil
                                            u38(false)
                                            u538(nil)
                                        end

                                        if not v2 then
                                            local v3
                                            local CHAT_DEFAULT_FAILURE = LocalizationStrings.CHAT_DEFAULT_FAILURE

                                            if success and v1 ~= nil then
                                                if v1.kind == "setup" then
                                                    local getPromptFailureComposerError = creatorAgentChat.getPromptFailureComposerError
                                                    v3 = {isContentPolicy = false, errorCode = v1.errorCode}
                                                    v3.setupStage = if not v1.setupError then
                                                        nil
                                                    else
                                                        if v1.setupError.stage == "session_load" then
                                                            nil
                                                        else
                                                            v1.setupError.stage
                                                    CHAT_DEFAULT_FAILURE = getPromptFailureComposerError(v3)
                                                elseif v1.kind == "unavailable" then
                                                    CHAT_DEFAULT_FAILURE = LocalizationStrings.MODEL_PICKER_UNAVAILABLE
                                                elseif v1.kind == "denied" then
                                                    CHAT_DEFAULT_FAILURE = LocalizationStrings.CHAT_ERROR_OUT_OF_CREDITS
                                                    GetBuildCreatorCreditRefreshStore(false).refresh()
                                                end

                                                if onPromptFailure ~= nil then
                                                    onPromptFailure(v1.errorCode, v1.reason)
                                                end
                                            end

                                            if FFlagBuildExperiencePaywallBlockTelemetry then
                                                local v4 = {universeId = a1.universeId, placeId = a1.placeId, conversationId = a1.getCasSessionId(), chatOpenId = u147}
                                                sendBuildExperienceEvent(
                                                    "SEND_PROMPT_START",
                                                    v4,
                                                    if FFlagBuildChatPromptAttachmentTelemetry then
                                                        getPromptStartParameters(
                                                            {images = a4, resourceAttachments = a5},
                                                            false
                                                        )
                                                    else
                                                        if not FFlagBuildExperiencePromptIsInExperienceTelemetry then
                                                            nil
                                                        else
                                                            {isInExperience = if game.GameId ~= 0 then "true" else "false"}
                                                )

                                                v3 = creatorAgentChat.getAdmissionFailureTelemetryParameters(if not success then nil else v1, CHAT_DEFAULT_FAILURE, (math.round(((os.clock()) - u135) * 1000)))

                                                if FFlagBuildExperiencePromptIsInExperienceTelemetry then
                                                    v3.isInExperience = if game.GameId ~= 0 then
                                                        "true"
                                                    else
                                                        "false"
                                                end

                                                sendBuildExperienceEvent("SEND_PROMPT_FAILED", v4, v3)
                                            end

                                            if a13 ~= nil then
                                                a13(false)
                                            end

                                            u1384(u10:Format(CHAT_DEFAULT_FAILURE))
                                        elseif u609.current == a6 and a13 ~= nil then
                                            a13(true)
                                        end

                                        if a10 ~= nil then
                                            a10(if v2 then nil else if not success then nil else if v1 == nil then nil else if v1.kind ~= "denied" then nil else "denied")
                                        end
                                    end)
                                end,
                                __real_registers[42]
                            )
                            u5492 = React.useRef(u1001.latestSequenceId)
                            u5492.current = u1001.latestSequenceId
                            __real_registers[43] = {u190, u618, u1599, u560, u5486}
                            __real_registers[42] = React.useCallback(
                                function(a1, a2, a3)
                                    -- Line: 3040
                                    -- upvalues: u190 (val), FFlagBuildExperienceModelPicker (upval), u618 (ref)
                                    -- upvalues: u1599 (val), u609 (val), u560 (val), buildAgentRollbackPrompt (upval)
                                    -- upvalues: u5486 (val), u5492 (val)
                                    -- types: a2: function, a3: function
                                    local v1 = u190

                                    if v1 == nil then
                                        a3()
                                        return
                                    end

                                    if FFlagBuildExperienceModelPicker then
                                        local current = u618.current

                                        if current ~= nil
                                            and not current.started
                                            and current.attempt.isCurrent() then
                                            a3()
                                            return
                                        end
                                    end

                                    u1599.captureStickToBottomForSend()

                                    u609.current = u609.current + 1
                                    local current_2 = u609.current

                                    u560(nil)

                                    local v2 = buildAgentRollbackPrompt(a1.versionNumber, a1.noteTitle, a1.noteDescription)
                                    u5486(
                                        v1,
                                        v2,
                                        v2,
                                        nil,
                                        nil,
                                        current_2,
                                        u5492.current,
                                        nil,
                                        function() -- Line: 3072; upvalues: u1599 (upval), a2 (val)
                                            u1599.scrollToBottomUnconditionally()
                                            a2()
                                        end,
                                        a3
                                    )
                                end,
                                __real_registers[43]
                            )
                            u5555 = useAgentRollbackRequest({
                                universeId = universeId,
                                placeId = placeId,
                                session = u190,
                                activeTurnHandleRef = u601,
                                startRollbackTurn = __real_registers[42],
                            })
                            __real_registers[45] = {u190, sessionId, u596, u702, u5555, u1604, u618}

                            React.useLayoutEffect(
                                function()
                                    -- Line: 3097
                                    -- upvalues: u596 (val), u605 (val), u190 (val), sessionId (ref), u609 (val)
                                    -- upvalues: u690 (val), u5555 (val), u1604 (val)
                                    -- upvalues: FFlagBuildExperienceModelPicker (upval), u618 (ref), u702 (val)
                                    -- upvalues: u538 (val), u560 (val)
                                    if u596 ~= nil then
                                        local v1
                                        local current = u605.current
                                        local v2 = sessionId

                                        if current == nil or current.session ~= u190 then
                                            v1 = false
                                        elseif v2 == nil then
                                            v1 = true
                                        elseif v2 ~= "" then
                                            v1 = true

                                            if current.sessionId ~= v2 then
                                                v1 = false

                                                if current.sessionId == nil then
                                                    v1 = current.session.getCasSessionId() == v2
                                                end
                                            end
                                        else
                                            v1 = true
                                        end

                                        if not v1 then
                                            local current_2 = u605.current
                                            u609.current = u609.current + 1
                                            u690.current = nil

                                            if not u5555.stopRequestBeforeReceipt(u596) then
                                                u596.detach()

                                                if FFlagBuildExperienceModelPicker then
                                                    local v3 = u618
                                                    local current_3 = v3.current

                                                    if current_3 ~= nil and current_3.started then
                                                        current_3.attempt.unlockSelection()

                                                        v3.current = nil
                                                    end
                                                end
                                            elseif current_2 ~= nil and current_2.session.placeId ~= nil then
                                                u1604(current_2.session.placeId, "Idle")
                                            end

                                            u702(nil, nil)
                                            u538(nil)
                                            u560(nil)
                                        end
                                    end
                                end,
                                __real_registers[45]
                            )

                            __real_registers[43] = React.useCallback
                            __real_registers[45] = {
                                u240,
                                u268,
                                u247,
                                u625,
                                sessionId,
                                u143,
                                a1.onProjectResolved,
                                a1.modelSelectionDraftId,
                                u702,
                                u2248,
                                u1379,
                                u33,
                                u28,
                                u538,
                                u5486,
                                u15,
                                u353,
                                u358,
                                u2180,
                            }
                            u5976 = __real_registers[43](
                                function(a1_2, a2, a3, a4, a5, a6, a7, a8, a9)
                                    -- Line: 3137
                                    -- upvalues: u538 (val), FFlagBuildExperienceModelPicker (upval), a1 (val)
                                    -- upvalues: GetBuildModelSelectionStore (upval), u247 (ref), u240 (ref), u268 (ref)
                                    -- upvalues: FFlagBuildExperienceChatOpenId (upval), CreatorAgentChat (upval)
                                    -- upvalues: UniverseCreate (upval), getDefaultTemplatePlaceId (upval)
                                    -- upvalues: debug (upval), FFlagBuildExperiencePromptFailureTelemetry (upval)
                                    -- upvalues: u609 (val), UniverseConfiguration (upval), u28 (ref), u33 (val)
                                    -- upvalues: u143 (val), sessionId (ref), u327 (upval), u353 (ref), u358 (ref)
                                    -- upvalues: u5486 (val), LocalizationStrings (upval), chatConstants (upval)
                                    -- upvalues: RequestFailureKind (upval)
                                    -- upvalues: FFlagBuildExperiencePromptIsInExperienceTelemetry (upval)
                                    -- upvalues: sendBuildExperienceEvent (upval)
                                    -- upvalues: FFlagBuildChatPromptAttachmentTelemetry (upval)
                                    -- upvalues: getPromptStartParameters (upval), u702 (val), u2248 (val)
                                    -- upvalues: EngineFeature (upval), FFlagBuildExperiencePromptQueue (upval)
                                    -- upvalues: u2180 (val), u2793 (val), u2508 (val), u625 (ref), u1379 (val)
                                    -- upvalues: u15 (val)
                                    -- types: a1_2: string, a3: table?, a4: table?, a5: number, a6: number?
                                    -- types: a8: function?
                                    u538({
                                        text = a1_2,
                                        images = a3,
                                        resourceAttachments = a4,
                                        afterSequenceId = a6,
                                    })

                                    local u24 = nil
                                    local u13 = nil

                                    if FFlagBuildExperienceModelPicker and a1.modelSelectionDraftId ~= nil then
                                        u24 = GetBuildModelSelectionStore(false).retainDraftForCreation(a1.modelSelectionDraftId)
                                    end

                                    local u25 = u247
                                    local u26 = u240
                                    local entry = if u268 == nil then nil else u268.entry

                                    local function canConfigure() -- Line: 3163; upvalues: entry (val)
                                        local v1 = false

                                        if entry ~= nil then
                                            v1 = entry.getSelection(false) ~= nil
                                        end

                                        return v1
                                    end

                                    if u26 ~= nil then
                                        u26.pending = true
                                        u25(true)
                                    end

                                    local u40 = os.clock()
                                    local u41 = nil
                                    local u48 = if not FFlagBuildExperienceChatOpenId then
                                        nil
                                    else
                                        CreatorAgentChat.chatOpenTelemetry.getChatOpenIdForUniverse(nil)
                                    local v1 = (((UniverseCreate.getUniverseCreateStore()).createUniverse({
                                        isPublish = true,
                                        templatePlaceId = getDefaultTemplatePlaceId(),
                                    })):andThen(function(a1_3)
                                        -- Line: 3182
                                        -- upvalues: FFlagBuildExperienceModelPicker (upval), u13 (ref), debug (upval)
                                        -- upvalues: u40 (val), FFlagBuildExperiencePromptFailureTelemetry (upval)
                                        -- upvalues: u41 (ref), entry (val), u609 (upval), a5 (val)
                                        -- upvalues: UniverseConfiguration (upval), u26 (val), u28 (upval), u33 (upval)
                                        -- upvalues: a1 (upval), a7 (val), u143 (upval), sessionId (upval), u327 (upval)
                                        -- upvalues: CreatorAgentChat (upval), u353 (upval), u358 (upval), u5486 (upval)
                                        -- upvalues: a1_2 (val), a2 (val), a3 (val), a4 (val), a6 (val), a8 (val)
                                        -- upvalues: a9 (val)
                                        local v1

                                        if FFlagBuildExperienceModelPicker then
                                            u13 = a1_3.universeId
                                        end

                                        debug.log(
                                            "info",
                                            "build_experience create_universe succeeded",
                                            {
                                                durationMs = math.floor(((os.clock()) - u40) * 1000 + 0.5),
                                                universeId = a1_3.universeId,
                                                rootPlaceId = a1_3.rootPlaceId,
                                            }
                                        )

                                        if FFlagBuildExperiencePromptFailureTelemetry then
                                            u41 = {
                                                universeId = a1_3.universeId,
                                                placeId = a1_3.rootPlaceId,
                                            }
                                        end

                                        if not FFlagBuildExperienceModelPicker then
                                            v1 = u609.current ~= a5
                                        else
                                            local v2 = false

                                            if entry ~= nil then
                                                v2 = entry.getSelection(false) ~= nil
                                            end

                                            v1 = not v2
                                        end

                                        if v1 then
                                            return nil
                                        end

                                        local u44 = UniverseConfiguration.getUniverseConfigurationStore()

                                        return ((u44.patchConfiguration(
                                            a1_3.universeId,
                                            {audiences = {1}}
                                        )):andThen(function()
                                            -- Line: 3211
                                            -- upvalues: FFlagBuildExperienceModelPicker (upval), entry (upval)
                                            -- upvalues: u44 (val), a1_3 (val)
                                            if FFlagBuildExperienceModelPicker then
                                                local v1 = false

                                                if entry ~= nil then
                                                    v1 = entry.getSelection(false) ~= nil
                                                end

                                                if not v1 then
                                                    return nil
                                                end
                                            end

                                            return u44.setTeamCreate(a1_3.universeId, true)
                                        end)):andThen(function()
                                            -- Line: 3217
                                            -- upvalues: FFlagBuildExperienceModelPicker (upval), entry (upval)
                                            -- upvalues: u26 (upval), u609 (upval), a5 (upval), a1_3 (val), u28 (upval)
                                            -- upvalues: u33 (upval), a1 (upval), a7 (upval), u143 (upval)
                                            -- upvalues: sessionId (upval), u327 (upval), CreatorAgentChat (upval)
                                            -- upvalues: u353 (upval), u358 (upval), u5486 (upval), a1_2 (upval)
                                            -- upvalues: a2 (upval), a3 (upval), a4 (upval), a6 (upval), a8 (upval)
                                            -- upvalues: a9 (upval)
                                            local v1, v2

                                            if not FFlagBuildExperienceModelPicker then
                                                v1 = u609.current ~= a5
                                            else
                                                v2 = false

                                                if entry ~= nil then
                                                    v2 = entry.getSelection(false) ~= nil
                                                end

                                                v1 = not v2

                                                if not v1 then
                                                    v1 = true

                                                    if u26 ~= nil then
                                                        v1 = not u26.mounted
                                                    end
                                                end
                                            end

                                            if v1 then
                                                return nil
                                            end

                                            v1 = {
                                                universeId = a1_3.universeId,
                                                placeId = a1_3.rootPlaceId,
                                            }

                                            if not FFlagBuildExperienceModelPicker then
                                                u33(v1)
                                            else
                                                v2 = table.clone(v1)
                                                v2.accountId = u28

                                                u33(v2)
                                            end

                                            if a1.onProjectResolved ~= nil then
                                                a1.onProjectResolved(v1)
                                            end

                                            if a7 ~= nil and not a7.isCurrent() then
                                                return nil
                                            end

                                            v2 = u143.getSessionForProject(a1_3.universeId, a1_3.rootPlaceId, sessionId)

                                            if u327 then
                                                if not FFlagBuildExperienceModelPicker then
                                                    if u358 ~= nil and u358.current then
                                                        v2.setPendingExperimentKey(u353)
                                                    end
                                                elseif CreatorAgentChat.experimentOverride.has(u353)
                                                    or u358 ~= nil and u358.current then
                                                    v2.setPendingExperimentKey(u353)
                                                end
                                            end

                                            u5486(v2, a1_2, a2, a3, a4, a5, a6, a1_2, nil, nil, nil, a7, a8, nil, a9)

                                            return nil
                                        end)
                                    end)):catch(function(a1)
                                        -- Line: 3285
                                        -- upvalues: debug (upval), u40 (val), u609 (upval), a5 (val), a7 (val)
                                        -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (upval), u41 (ref)
                                        -- upvalues: FFlagBuildExperienceChatOpenId (upval), u48 (val)
                                        -- upvalues: LocalizationStrings (upval), chatConstants (upval)
                                        -- upvalues: RequestFailureKind (upval)
                                        -- upvalues: FFlagBuildExperiencePromptIsInExperienceTelemetry (upval)
                                        -- upvalues: sendBuildExperienceEvent (upval)
                                        -- upvalues: FFlagBuildChatPromptAttachmentTelemetry (upval)
                                        -- upvalues: getPromptStartParameters (upval), a3 (val), a4 (val), u702 (upval)
                                        -- upvalues: u538 (upval), u2248 (upval), a1_2 (val), EngineFeature (upval)
                                        -- upvalues: FFlagBuildExperiencePromptQueue (upval), u2180 (upval)
                                        -- upvalues: u2793 (upval), u2508 (upval), u625 (upval), u1379 (upval)
                                        -- upvalues: u15 (upval)
                                        debug.log(
                                            "warn",
                                            "build_experience create_or_configure_universe failed",
                                            {
                                                durationMs = math.floor(((os.clock()) - u40) * 1000 + 0.5),
                                                error = a1,
                                            }
                                        )

                                        if u609.current ~= a5 then
                                            return
                                        end

                                        if a7 ~= nil and not a7.isCurrent() then
                                            return
                                        end

                                        if FFlagBuildExperiencePromptFailureTelemetry then
                                            local v1 = math.round(((os.clock()) - u40) * 1000)
                                            local v2 = if u41 == nil then
                                                {}
                                            else
                                                {universeId = u41.universeId, placeId = u41.placeId}

                                            if FFlagBuildExperienceChatOpenId then
                                                v2 = {universeId = v2.universeId, placeId = v2.placeId, chatOpenId = u48}
                                            end

                                            local v3 = {
                                                isContentPolicy = "false",
                                                receivedResponse = "false",
                                                setupStage = if u41 == nil then "create_universe" else "configure_universe",
                                                errorCopyKey = LocalizationStrings.CHAT_CREATE_UNIVERSE_ERROR,
                                                elapsedMs = tostring(v1),
                                            }
                                            v3.stalled = tostring(chatConstants.PROMPT_STALL_SECONDS * 1000 <= v1)
                                            v3.failureKind = RequestFailureKind.Unknown

                                            if typeof(a1) == "table"
                                                and typeof(a1.responseCode) == "number" then
                                                v3.failureKind = RequestFailureKind.Http
                                                v3.httpStatusCode = tostring(a1.responseCode)
                                            end

                                            if FFlagBuildExperiencePromptIsInExperienceTelemetry then
                                                v3.isInExperience = if game.GameId ~= 0 then
                                                    "true"
                                                else
                                                    "false"
                                            end

                                            sendBuildExperienceEvent(
                                                "SEND_PROMPT_START",
                                                v2,
                                                if FFlagBuildChatPromptAttachmentTelemetry then
                                                    getPromptStartParameters(
                                                        {images = a3, resourceAttachments = a4},
                                                        false
                                                    )
                                                else
                                                    if not FFlagBuildExperiencePromptIsInExperienceTelemetry then
                                                        nil
                                                    else
                                                        {isInExperience = if game.GameId ~= 0 then "true" else "false"}
                                            )

                                            sendBuildExperienceEvent("SEND_PROMPT_FAILED", v2, v3)
                                        end

                                        u702(nil)
                                        u538(nil)
                                        u2248(a1_2)

                                        if EngineFeature and FFlagBuildExperiencePromptQueue then
                                            u2180(a1_2)
                                        end

                                        if a3 ~= nil then
                                            u2793.current(a3)
                                        end

                                        if a4 ~= nil then
                                            u2508.current(a4)
                                        end

                                        if a7 ~= nil then
                                            a7.release()
                                            u625(false)
                                        end

                                        u1379(u15)
                                    end)

                                    if FFlagBuildExperienceModelPicker then
                                        v1:finally(function()
                                            -- Line: 3367
                                            -- upvalues: u24 (ref), u13 (ref), u26 (val), u25 (val)
                                            if u24 ~= nil then
                                                u24(u13)
                                            end

                                            if u26 ~= nil then
                                                u26.pending = false

                                                if u26.mounted then
                                                    u25(false)
                                                end
                                            end
                                        end)
                                    end
                                end,
                                __real_registers[45]
                            )
                            __real_registers[44] = React.useCallback
                            __real_registers[46] = {
                                sendMessageWhen,
                                u240,
                                u268,
                                u353,
                                u618,
                                u625,
                                u1379,
                                u190,
                                sessionId,
                                universeId,
                                placeId,
                                hasOpenTurn,
                                u121,
                                u1599,
                                u2248,
                                u2112,
                            }
                            __real_registers[50] = a1.createUniverseOnFirstPrompt
                            __real_registers[51] = a1.ftuxChipSelection
                            dispatch = if not FFlagSendTemplateContextWithPrompt then 311 else 310
                        else
                            __real_registers[52] = if dispatch < 311 then u127 else nil
                            dispatch = 312
                        end
                    elseif dispatch < 313 then
                        dispatch = if not FFlagSendTemplateContextWithPrompt then 314 else 313
                    else
                        __real_registers[53] = if dispatch < 314 then messages else nil
                        dispatch = 315
                    end
                elseif dispatch < 326 then
                    if dispatch < 320 then
                        if dispatch < 317 then
                            if dispatch < 316 then
                                __real_registers[46][17] = u2167
                                __real_registers[46][18] = u2180
                                __real_registers[46][19] = u5976
                                __real_registers[46][20] = u5486
                                __real_registers[46][21] = __real_registers[50]
                                __real_registers[46][22] = __real_registers[51]
                                __real_registers[46][23] = __real_registers[52]
                                __real_registers[46][24] = __real_registers[53]
                                __real_registers[46][25] = u560
                                __real_registers[46][26] = u1001
                                __real_registers[46][27] = u145
                                __real_registers[44] = __real_registers[44](
                                    function(a1_2)
                                        -- Line: 3404
                                        -- upvalues: sendMessageWhen (val), u240 (ref), u1388 (val), u1512 (val)
                                        -- upvalues: u1521 (val), FFlagBuildChatAttachTextFiles (upval)
                                        -- upvalues: chatTypes (upval), FFlagBuildChatPasteAsAttachment (upval)
                                        -- upvalues: pastedTextAttachment (upval), u2248 (val), u605 (val), u190 (val)
                                        -- upvalues: sessionId (ref), u601 (val), hasOpenTurn (val), u121 (val)
                                        -- upvalues: u1534 (val), u1599 (val), a1 (val), universeId (ref), placeId (ref)
                                        -- upvalues: u145 (val), EngineFeature (upval)
                                        -- upvalues: FFlagBuildExperiencePromptQueue (upval), u2180 (val), u2793 (val)
                                        -- upvalues: u2508 (val), FFlagBuildExperienceModelPicker (upval), u1379 (val)
                                        -- upvalues: beginBuildModelSend (upval), u268 (ref), CreatorCredit (upval)
                                        -- upvalues: CreatorAgentChat (upval), u353 (ref), u327 (upval), u618 (ref)
                                        -- upvalues: u625 (ref), u609 (val), u560 (val), u2167 (val)
                                        -- upvalues: FFlagSendTemplateContextWithPrompt (upval), u127 (val)
                                        -- upvalues: messages (val), u2112 (val), u5976 (val), u1001 (val), u5486 (val)
                                        -- upvalues: FFlagBuildExperienceLibrary (upval), buildPromptBlocks (upval)
                                        -- upvalues: u555 (ref)
                                        -- types: a1_2: function?
                                        local v1, v2

                                        if not sendMessageWhen then
                                            return false
                                        end

                                        if u240 ~= nil and u240.pending then
                                            return false
                                        end

                                        local u13 = string.gsub(u1388.current, "^%s*(.-)%s*$", "%1")
                                        local current = u1512.current
                                        local current_2 = u1521.current

                                        if u13 == ""
                                            and #current == 0
                                            and not (if not FFlagBuildChatAttachTextFiles then
                                                FFlagBuildChatPasteAsAttachment
                                                    and pastedTextAttachment.hasPastedText(current_2)
                                            else
                                                chatTypes.hasEmbeddedResourceAttachment(current_2)) then
                                            u2248("")
                                            return false
                                        end

                                        local v3 = nil

                                        for i, j in current, v3 do
                                            if j.uri ~= nil
                                                and j.uploadStatus ~= "uploading"
                                                and j.uploadStatus ~= "failed" then
                                                continue
                                            end

                                            return false
                                        end

                                        if FFlagBuildChatAttachTextFiles
                                            and chatTypes.hasPendingResourceAttachment(current_2) then
                                            return false
                                        end

                                        local current_5 = u605.current
                                        local v4 = sessionId

                                        if current_5 == nil or current_5.session ~= u190 then
                                            v3 = false
                                        elseif v4 == nil then
                                            v3 = true
                                        elseif v4 ~= "" then
                                            v3 = true

                                            if current_5.sessionId ~= v4 then
                                                v3 = false

                                                if current_5.sessionId == nil then
                                                    v3 = current_5.session.getCasSessionId() == v4
                                                end
                                            end
                                        else
                                            v3 = true
                                        end

                                        local current_6 = if not v3 then nil else u601.current

                                        if hasOpenTurn then
                                            if not (#current > 0) and not (#current_2 > 0) then
                                                if current_6 ~= nil
                                                    and current_6.trySubmitComposerText(u13) then
                                                    u2248("")

                                                    if u1534.current then
                                                        u1534.current.releaseFocus()
                                                    end

                                                    u1599.scrollToBottomAfterSend()

                                                    return true
                                                end

                                                return false
                                            end

                                            return false
                                        end

                                        if u121 and current_6 ~= nil then
                                            if not (#current > 0) and not (#current_2 > 0) then
                                                if current_6 ~= nil
                                                    and current_6.trySubmitComposerText(u13) then
                                                    u2248("")

                                                    if u1534.current then
                                                        u1534.current.releaseFocus()
                                                    end

                                                    u1599.scrollToBottomAfterSend()

                                                    return true
                                                end

                                                return false
                                            end

                                            return false
                                        end

                                        local u81 = false

                                        if a1.createUniverseOnFirstPrompt == true then
                                            u81 = universeId == nil
                                        end

                                        if not u81 and u190 == nil then
                                            return false
                                        end

                                        if placeId ~= nil
                                            and u145.getIsPendingForPlaceId(placeId)(false) then
                                            return false
                                        end

                                        local function restoreDraft(a1)
                                            -- Line: 3463
                                            -- upvalues: u1388 (upval), u1512 (upval), u1521 (upval), u2248 (upval)
                                            -- upvalues: u13 (val), EngineFeature (upval)
                                            -- upvalues: FFlagBuildExperiencePromptQueue (upval), u2180 (upval)
                                            -- upvalues: u2793 (upval), current (val), u2508 (upval), current_2 (val)
                                            -- types: a1: boolean
                                            if not a1 then
                                                u2248(u13)

                                                if EngineFeature and FFlagBuildExperiencePromptQueue then
                                                    u2180(u13)
                                                end

                                                u2793.current(current)
                                                u2508.current(current_2)

                                                return
                                            end

                                            if u1388.current == ""
                                                and not (#u1512.current > 0)
                                                and not (#u1521.current > 0) then
                                                u2248(u13)

                                                if EngineFeature and FFlagBuildExperiencePromptQueue then
                                                    u2180(u13)
                                                end

                                                u2793.current(current)
                                                u2508.current(current_2)
                                            end
                                        end

                                        local u205 = nil

                                        if FFlagBuildExperienceModelPicker then
                                            u1379(nil)

                                            u205 = beginBuildModelSend(if u268 == nil then nil else u268.entry, CreatorCredit.getCreatorCreditStore(false), CreatorAgentChat.experimentOverride.getPromptExperiment(CreatorAgentChat.experimentOverride.getKey(if u190 == nil then nil else u190.getCasSessionId()) or u353), if not u327 or u353 == nil then nil else CreatorAgentChat.experimentOverride.getInternalSelection(CreatorAgentChat.experimentOverride.getKey(if u190 == nil then nil else u190.getCasSessionId()) or u353, false))

                                            if u205 == nil then
                                                return false
                                            end

                                            u618.current = {
                                                started = false,
                                                attempt = u205,
                                                restoreDraft = restoreDraft,
                                            }
                                            u625(true)
                                        end

                                        u1599.captureStickToBottomForSend()

                                        u609.current = u609.current + 1
                                        local current_3 = u609.current

                                        u560(nil)

                                        if EngineFeature then
                                            u2167(if not FFlagBuildExperiencePromptQueue then u13 else "")
                                        end

                                        local u275 = nil

                                        if FFlagSendTemplateContextWithPrompt and a1.ftuxChipSelection ~= nil then
                                            u275 = a1.ftuxChipSelection.snapshot(u13)
                                            local current_7 = u127.current

                                            if u275 == nil
                                                and current_7 ~= nil
                                                and current_7.session == u190
                                                and #messages == 0 then
                                                v1 = table.clone(current_7.selection)
                                                local typedText = current_7.selection.typedText
                                                    or u13 ~= current_7.promptText
                                                v1.typedText = typedText
                                                u275 = v1
                                            end

                                            if u275 == nil then
                                                u127.current = nil
                                            else
                                                u127.current = {session = u190, promptText = u13, selection = u275}
                                            end
                                        end

                                        u2112("")
                                        u2793.current({})
                                        u2508.current({})

                                        if u1534.current then
                                            u1534.current.releaseFocus()
                                        end

                                        local function startPrompt(a1, a2)
                                            -- Line: 3547
                                            -- upvalues: u81 (val), u5976 (upval), u13 (val), current_2 (val)
                                            -- upvalues: current_3 (val), u1001 (upval), u205 (ref)
                                            -- upvalues: FFlagBuildExperienceModelPicker (upval), restoreDraft (val)
                                            -- upvalues: u275 (ref), u5486 (upval), u190 (upval)
                                            -- upvalues: FFlagBuildExperienceLibrary (upval), a1_2 (val)
                                            -- types: a2: table?
                                            if u81 then
                                                local v1 = if not FFlagBuildExperienceModelPicker then
                                                    nil
                                                else
                                                    restoreDraft
                                                u5976(u13, a1, a2, current_2, current_3, u1001.latestSequenceId, u205, v1, u275)

                                                return
                                            end

                                            local v2 = if not FFlagBuildExperienceLibrary then nil else a1_2
                                            local v3 = if not FFlagBuildExperienceModelPicker then
                                                nil
                                            else
                                                restoreDraft

                                            u5486(u190, u13, a1, a2, current_2, current_3, u1001.latestSequenceId, u13, nil, nil, v2, u205, v3, nil, u275)
                                        end

                                        if #current == 0 and #current_2 == 0 then
                                            startPrompt(u13, nil)
                                            return true
                                        end

                                        v1, v2 = buildPromptBlocks(u13, current, current_2)
                                        u555(v2)
                                        startPrompt(v1, v2)

                                        return true
                                    end,
                                    __real_registers[46]
                                )
                                u6540 = true
                                dispatch = if u736 ~= nil then 318 else 316
                            else
                                u6540 = __real_registers[106]
                                dispatch = if u6540 then 318 else 317
                            end
                        elseif dispatch < 318 then
                            u6540 = FFlagBuildExperienceModelPicker and __real_registers[85]
                            dispatch = 318
                        elseif dispatch < 319 then
                            u6547 = u404
                            dispatch = if not FFlagBuildExperiencePromptQueue then 320 else 319
                        else
                            u6547 = React.useRef(nil)
                            dispatch = 320
                        end
                    elseif dispatch < 323 then
                        if dispatch < 321 then
                            __real_registers[47] = nil
                            dispatch = if not current then 322 else 321
                        elseif dispatch < 322 then
                            __real_registers[49] = {u190}
                            u6563 = React.useCallback(
                                function(a1) -- Line: 3635; upvalues: u190 (val); types: a1: function?
                                    local u1 = u190

                                    if u1 == nil then
                                        return
                                    end

                                    task.spawn(function() -- Line: 3640; upvalues: u1 (val), a1 (val)
                                        local v1 = u1.refreshSession(function() -- Line: 3641
                                            return false
                                        end)

                                        if a1 ~= nil then
                                            a1(v1)
                                        end
                                    end)
                                end,
                                __real_registers[49]
                            )

                            function getQueuedSendBlocker()
                                -- Line: 3649
                                -- upvalues: sendMessageWhen (val), u190 (val), u240 (ref), hasOpenTurn (val)
                                -- upvalues: u601 (val), u605 (val), sessionId (ref), placeId (ref), u145 (val)
                                -- upvalues: FFlagBuildExperienceModelPicker (upval), u618 (ref)
                                if not sendMessageWhen then
                                    return "read_only"
                                end

                                if u190 == nil then
                                    return "no_session"
                                end

                                if u240 ~= nil and u240.pending then
                                    return "project_creation"
                                end

                                if hasOpenTurn then
                                    return "busy"
                                end

                                if u601.current ~= nil then
                                    local v1
                                    local current = u605.current
                                    local v2 = sessionId

                                    if current == nil or current.session ~= u190 then
                                        v1 = false
                                    elseif v2 == nil then
                                        v1 = true
                                    elseif v2 ~= "" then
                                        v1 = true

                                        if current.sessionId ~= v2 then
                                            v1 = false

                                            if current.sessionId == nil then
                                                v1 = current.session.getCasSessionId() == v2
                                            end
                                        end
                                    else
                                        v1 = true
                                    end

                                    if v1 then
                                        return "busy"
                                    end
                                end

                                if placeId ~= nil and u145.getIsPendingForPlaceId(placeId)(false) then
                                    return "rollback"
                                end

                                if FFlagBuildExperienceModelPicker then
                                    local current_2 = u618.current

                                    if current_2 ~= nil
                                        and not current_2.started
                                        and current_2.attempt.isCurrent() then
                                        return "model_preparing"
                                    end
                                end

                                return nil
                            end

                            __real_registers[51] = {
                                sendMessageWhen,
                                u190,
                                sessionId,
                                u240,
                                hasOpenTurn,
                                placeId,
                                u145,
                                u268,
                                u618,
                                u625,
                                u353,
                                u1599,
                                u560,
                                u5486,
                                u1001,
                            }
                            u6650 = React.useCallback(
                                function(a1)
                                    -- Line: 3684
                                    -- upvalues: getQueuedSendBlocker (val), buildPromptBlocks (upval), u555 (ref)
                                    -- upvalues: u190 (val), FFlagBuildExperienceModelPicker (upval)
                                    -- upvalues: beginBuildModelSend (upval), u268 (ref), CreatorCredit (upval)
                                    -- upvalues: CreatorAgentChat (upval), u353 (ref), u327 (upval), u618 (ref)
                                    -- upvalues: u625 (ref), u1599 (val), u609 (val), u560 (val), u5486 (val)
                                    -- upvalues: u1001 (val), FFlagBuildExperiencePromptQueue (upval), u385 (upval)
                                    local v1, v2
                                    local v3 = getQueuedSendBlocker()

                                    if v3 ~= nil then
                                        return false, v3
                                    end

                                    local text = a1.text
                                    local v4 = {}

                                    if a1.images ~= nil then
                                        for i, j in a1.images do
                                            table.insert(
                                                v4,
                                                {
                                                    uploadStatus = "uploaded",
                                                    capture = j.capture,
                                                    uri = j.uri,
                                                    previewContent = j.previewContent,
                                                    aspectRatio = j.aspectRatio,
                                                }
                                            )
                                        end
                                    end

                                    local resourceAttachments = a1.resourceAttachments or {}
                                    local v5 = text
                                    local v6 = nil

                                    if #v4 > 0 or #resourceAttachments > 0 then
                                        v1, v2 = buildPromptBlocks(text, v4, resourceAttachments)
                                        v5 = v1

                                        u555(v2)

                                        v6 = resourceAttachments
                                    end

                                    v1 = u190
                                    v2 = nil

                                    if FFlagBuildExperienceModelPicker then
                                        v2 = beginBuildModelSend(if u268 == nil then nil else u268.entry, CreatorCredit.getCreatorCreditStore(false), CreatorAgentChat.experimentOverride.getPromptExperiment(CreatorAgentChat.experimentOverride.getKey(v1.getCasSessionId()) or u353), if not u327 or u353 == nil then nil else CreatorAgentChat.experimentOverride.getInternalSelection(CreatorAgentChat.experimentOverride.getKey(v1.getCasSessionId()) or u353, false))

                                        if v2 == nil then
                                            return false, "model_unavailable"
                                        end

                                        u618.current = {started = false, attempt = v2}
                                        u625(true)
                                    end

                                    u1599.captureStickToBottomForSend()

                                    u609.current = u609.current + 1
                                    local current = u609.current

                                    u560(nil)

                                    local u142 = false

                                    local function finish(a1_2, a2)
                                        -- Line: 3744
                                        -- upvalues: u142 (ref), a1 (val)
                                        -- types: a2: string?
                                        if u142 then
                                            return
                                        end

                                        u142 = true
                                        a1.onFinished(a1_2, a2)
                                    end

                                    local latestSequenceId = u1001.latestSequenceId
                                    local v7 = {
                                        onReceived = a1.onReceived,
                                        queueClaimId = if a1.queueClaim == nil then
                                            nil
                                        else
                                            a1.queueClaim.claimId,
                                        onCompleted = function(a1_2, a2)
                                            -- Line: 3771
                                            -- upvalues: FFlagBuildExperiencePromptQueue (upval), a1 (val), u385 (upval)
                                            -- upvalues: u142 (ref)
                                            local setupStage_2 = nil

                                            if a2 ~= nil then
                                                setupStage_2 = a2.setupStage
                                                    or (if not a2.isContentPolicy then
                                                        nil
                                                    else
                                                        "content_policy")
                                                        or (if a2.errorCode == nil then
                                                            nil
                                                        else
                                                            ("rpc_%*"):format(a2.errorCode))
                                                            or "prompt_failed"

                                                if FFlagBuildExperiencePromptQueue and a1.queueClaim ~= nil then
                                                    setupStage_2 = if a2.setupStage ~= nil then
                                                        a2.setupStage
                                                    else
                                                        if a2.queueConflictReason ~= nil then
                                                            ("conflict_%*"):format(a2.queueConflictReason)
                                                        else
                                                            if a2.errorCode == nil
                                                                or u385[a2.errorCode] ~= true then
                                                                "ambiguous"
                                                            else
                                                                ("rpc_%*"):format(a2.errorCode)
                                                end
                                            end

                                            if u142 then
                                                return
                                            end

                                            u142 = true
                                            a1.onFinished(a1_2, setupStage_2)
                                        end,
                                    }

                                    u5486(
                                        v1,
                                        text,
                                        v5,
                                        nil,
                                        v6,
                                        current,
                                        latestSequenceId,
                                        nil,
                                        nil,
                                        function(a1_2)
                                            -- Line: 3761
                                            -- upvalues: u142 (ref), a1 (val)
                                            -- types: a1_2: string?
                                            if u142 then
                                                return
                                            end

                                            u142 = true
                                            a1.onFinished(nil, if a1_2 ~= "denied" then "not_started" else "denied")
                                        end,
                                        nil,
                                        v2,
                                        nil,
                                        v7
                                    )

                                    return true, nil
                                end,
                                __real_registers[51]
                            )
                            u6656 = React.useCallback(
                                function() -- Line: 3825; upvalues: u6547 (ref)
                                    local current = u6547.current

                                    if current ~= nil then
                                        current()
                                    end
                                end,
                                {}
                            )
                            __real_registers[53] = {
                                u6563,
                                u282,
                                u6650,
                                u1253,
                                u6540,
                                u6656,
                                sendMessageWhen,
                                hasOpenTurn,
                                u240,
                            }
                            __real_registers[47] = React.useMemo(
                                function()
                                    -- Line: 3833
                                    -- upvalues: u282 (val), u6650 (val), u1253 (val), u6540 (val), u6656 (val)
                                    -- upvalues: u6563 (val)
                                    return {
                                        casSessionId = u282,
                                        send = u6650,
                                        isAwaitingUser = u1253,
                                        canStop = u6540,
                                        stop = u6656,
                                        refreshHistory = u6563,
                                    }
                                end,
                                __real_registers[53]
                            )
                            dispatch = 322
                        else
                            __real_registers[48] = React.useCallback
                            __real_registers[49] = {}
                            __real_registers[50] = u618
                            __real_registers[51] = u625
                            __real_registers[53] = sessionId
                            __real_registers[54] = placeId
                            dispatch = if not FFlagBuildExperienceRestoreStoppedPrompt then 324 else 323
                        end
                    elseif dispatch < 324 then
                        __real_registers[57] = u537
                        dispatch = 325
                    elseif dispatch < 325 then
                        __real_registers[57] = nil
                        dispatch = 325
                    else
                        dispatch = if not FFlagBuildExperienceRestoreStoppedPrompt then 327 else 326
                    end
                elseif dispatch < 332 then
                    if dispatch < 329 then
                        if dispatch < 327 then
                            __real_registers[58] = u2248
                            dispatch = 328
                        elseif dispatch < 328 then
                            __real_registers[58] = nil
                            dispatch = 328
                        else
                            __real_registers[49][1] = __real_registers[50]
                            __real_registers[49][2] = __real_registers[51]
                            __real_registers[49][3] = u190
                            __real_registers[49][4] = __real_registers[53]
                            __real_registers[49][5] = __real_registers[54]
                            __real_registers[49][6] = u1604
                            __real_registers[49][7] = u702
                            __real_registers[49][8] = u538
                            __real_registers[49][9] = u560
                            __real_registers[49][10] = u1001
                            __real_registers[49][11] = u5555
                            __real_registers[49][12] = __real_registers[57]
                            __real_registers[49][13] = __real_registers[58]
                            __real_registers[48] = __real_registers[48](
                                function()
                                    -- Line: 3858
                                    -- upvalues: FFlagBuildExperienceModelPicker (upval), u618 (ref), u625 (ref)
                                    -- upvalues: u609 (val), u538 (val), u605 (val), u190 (val), sessionId (ref)
                                    -- upvalues: u601 (val), u5555 (val)
                                    -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (upval)
                                    -- upvalues: FFlagBuildExperiencePromptQueue (upval), u702 (val), u690 (val)
                                    -- upvalues: FFlagBuildExperienceRestoreStoppedPrompt (upval), u1495 (ref)
                                    -- upvalues: u537 (val), u1388 (val), u1001 (val), u2248 (val), u1512 (val)
                                    -- upvalues: u2793 (val), u1521 (val), u2508 (val), u560 (val)
                                    -- upvalues: FFlagBuildExperienceResumeAfterStop (upval)
                                    -- upvalues: FFlagBuildExperienceOpenTurnResume (upval), placeId (ref), u1604 (val)
                                    local current_3, v1

                                    if FFlagBuildExperienceModelPicker then
                                        local v2 = u618
                                        local current = v2.current

                                        if current ~= nil and not current.started then
                                            current.attempt.release()

                                            v2.current = nil
                                            u625(false)

                                            if not current.started then
                                                u609.current = u609.current + 1
                                                u538(nil)

                                                if current.restoreDraft ~= nil then
                                                    current.restoreDraft(true)
                                                end

                                                if current.onTerminal ~= nil then
                                                    current.onTerminal()
                                                end

                                                return
                                            end
                                        end
                                    end

                                    local current_2 = u605.current
                                    local v3 = sessionId

                                    if current_2 == nil or current_2.session ~= u190 then
                                        v1 = false
                                    elseif v3 == nil then
                                        v1 = true
                                    elseif v3 ~= "" then
                                        v1 = true

                                        if current_2.sessionId ~= v3 then
                                            v1 = false

                                            if current_2.sessionId == nil then
                                                v1 = current_2.session.getCasSessionId() == v3
                                            end
                                        end
                                    else
                                        v1 = true
                                    end

                                    if (if not v1 then nil else u601.current) == nil then
                                        u5555.cancelRequestBeforeTurnStarts()
                                        return
                                    end

                                    if FFlagBuildExperienceModelPicker then
                                        if FFlagBuildExperiencePromptFailureTelemetry
                                            and current_3.reportUserStop ~= nil then
                                            current_3.reportUserStop()
                                        end

                                        current_3.stop()

                                        return
                                    end

                                    local current_4 = u609.current
                                    u609.current = u609.current + 1

                                    if FFlagBuildExperiencePromptFailureTelemetry
                                        and current_3.reportUserStop ~= nil then
                                        current_3.reportUserStop()
                                    end

                                    local v4 = FFlagBuildExperiencePromptQueue

                                    if v4 then
                                        v4 = false

                                        if current_3.hasPromptGoneOut ~= nil then
                                            v4 = current_3.hasPromptGoneOut()
                                        end
                                    end

                                    if not u5555.stopRequestBeforeReceipt(current_3) then
                                        current_3.stop()
                                    end

                                    u702(nil)

                                    u690.current = nil

                                    if FFlagBuildExperienceRestoreStoppedPrompt
                                        and not v4
                                        and u1495 ~= nil
                                        and u1495.current ~= current_4
                                        and u537 ~= nil
                                        and u1388.current == ""
                                        and u1001.isAwaitingUserMessageEcho then
                                        u2248(u537.text)

                                        if u537.images ~= nil and #u1512.current == 0 then
                                            u2793.current(u537.images)
                                        end

                                        if u537.resourceAttachments ~= nil and #u1521.current == 0 then
                                            u2508.current(u537.resourceAttachments)
                                        end
                                    end

                                    u538(nil)

                                    local v5 = {session = u190, sessionId = u190.getCasSessionId()}
                                    local activeTurnStartSequenceId = if FFlagBuildExperienceResumeAfterStop then
                                        u1001.activeTurnStartSequenceId or u1001.openTurnStartSequenceId
                                    else
                                        if not FFlagBuildExperienceOpenTurnResume then
                                            u1001.activeTurnStartSequenceId
                                        else
                                            u1001.activeTurnStartSequenceId
                                                or u1001.openTurnStartSequenceId
                                    v5.startSequenceId = activeTurnStartSequenceId
                                    v5.baselineSequenceId = if not FFlagBuildExperienceResumeAfterStop then
                                        nil
                                    else
                                        u1001.latestSequenceId

                                    u560(v5)

                                    if placeId ~= nil then
                                        u1604(placeId, "Idle")
                                    end
                                end,
                                __real_registers[49]
                            )
                            dispatch = if not FFlagBuildExperiencePromptQueue then 330 else 329
                        end
                    elseif dispatch < 330 then
                        u6547.current = __real_registers[48]
                        dispatch = 330
                    elseif dispatch < 331 then
                        dispatch = if a1.autoFocusComposer ~= nil then 332 else 331
                    else
                        autoFocusComposer = true
                        dispatch = 333
                    end
                elseif dispatch < 335 then
                    if dispatch < 333 then
                        autoFocusComposer = a1.autoFocusComposer
                        dispatch = 333
                    elseif dispatch < 334 then
                        dispatch = if a1.focusComposerWhen ~= nil then 335 else 334
                    else
                        focusComposerWhen = autoFocusComposer
                        dispatch = 336
                    end
                elseif dispatch < 336 then
                    focusComposerWhen = a1.focusComposerWhen
                    dispatch = 336
                elseif dispatch < 337 then
                    __real_registers[52] = {autoFocusComposer, focusComposerWhen}
                    React.useEffect(
                        function()
                            -- Line: 3974
                            -- upvalues: autoFocusComposer (val), focusComposerWhen (val), u1534 (val)
                            if autoFocusComposer and focusComposerWhen then
                                local tryFocus
                                local u2 = false
                                local u3 = u1534

                                local function u4() -- Line: 3979; upvalues: u2 (ref)
                                    return u2
                                end

                                local u5 = 8

                                function tryFocus()
                                    -- Line: 468
                                    -- upvalues: u4 (val), u3 (val), u5 (ref), tryFocus (val)
                                    if u4() then
                                        return
                                    end

                                    local current = u3.current

                                    if current then
                                        current.focus()
                                        return
                                    end

                                    u5 = u5 - 1

                                    if u5 > 0 then
                                        task.delay(0, tryFocus)
                                    end
                                end

                                task.defer(tryFocus)

                                return function() -- Line: 3982; upvalues: u2 (ref)
                                    u2 = true
                                end
                            end

                            return function() -- Line: 3976
                            end
                        end,
                        __real_registers[52]
                    )

                    __real_registers[52] = {placeId, u57}
                    __real_registers[50] = React.useCallback(
                        function(a1)
                            -- Line: 3987
                            -- upvalues: placeId (ref), u57 (val), launchPlaytestWithLoadingState (upval)
                            -- types: a1: string
                            if placeId == nil then
                                return
                            end

                            local v1 = nil

                            if game.GameId == 0 then
                                function v1() -- Line: 3993; upvalues: u57 (upval)
                                    u57.current = true
                                end
                            end

                            if launchPlaytestWithLoadingState(placeId, a1, true, v1) and v1 ~= nil then
                                u57.current = false
                            end
                        end,
                        __real_registers[52]
                    )
                    __real_registers[53] = {u758, u1379}
                    u7135 = React.useMemo(
                        function() -- Line: 4003; upvalues: u758 (val), u1379 (val)
                            local v1 = {}

                            for i, j in u758.onAnswerSelectedByToolCallId do
                                v1[i] = function(a1, a2, a3)
                                    -- Line: 4009
                                    -- upvalues: u1379 (upval), j (val)
                                    -- types: a3: boolean?
                                    u1379(nil)
                                    j(a1, a2, a3)
                                end
                            end

                            local v2 = {}

                            for k, n in u758.onAnswerConfirmedByToolCallId do
                                v2[k] = function() -- Line: 4020; upvalues: u1379 (upval), n (val)
                                    u1379(nil)
                                    n()
                                end
                            end

                            local v3 = {}

                            for m, i5 in u758.onAnswerBackByToolCallId do
                                v3[m] = function() -- Line: 4027; upvalues: u1379 (upval), i5 (val)
                                    u1379(nil)
                                    i5()
                                end
                            end

                            return {
                                onAnswerSelectedByToolCallId = v1,
                                onAnswerConfirmedByToolCallId = v2,
                                onAnswerBackByToolCallId = v3,
                                onPlanAcceptedByToolCallId = u758.onPlanAcceptedByToolCallId,
                                onDevProductApprovedByToolCallId = u758.onDevProductApprovedByToolCallId,
                                onDevProductRejectedByToolCallId = u758.onDevProductRejectedByToolCallId,
                            }
                        end,
                        __real_registers[53]
                    )
                    __real_registers[54] = {activeTurnState, u752, u7135}
                    __real_registers[52] = React.useMemo(
                        function()
                            -- Line: 4041
                            -- upvalues: getActiveAnswerForm (upval), activeTurnState (val), u752 (val), u7135 (val)
                            return getActiveAnswerForm(activeTurnState, u752, u7135)
                        end,
                        __real_registers[54]
                    )
                    __real_registers[55] = {u190, sessionId, u1379}
                    __real_registers[53] = React.useCallback(
                        function(a1, a2, a3)
                            -- Line: 4044
                            -- upvalues: u601 (val), u605 (val), u190 (val), sessionId (ref), u1379 (val)
                            -- types: a1: string, a2: string, a3: string
                            local current = u601.current

                            if current ~= nil then
                                local v1
                                local current_2 = u605.current
                                local v2 = sessionId

                                if current_2 == nil or current_2.session ~= u190 then
                                    v1 = false
                                elseif v2 == nil then
                                    v1 = true
                                elseif v2 ~= "" then
                                    v1 = true

                                    if current_2.sessionId ~= v2 then
                                        v1 = false

                                        if current_2.sessionId == nil then
                                            v1 = current_2.session.getCasSessionId() == v2
                                        end
                                    end
                                else
                                    v1 = true
                                end

                                if v1 then
                                    u1379(nil)
                                    return current.trySubmitAnswerText(a1, a2, a3)
                                end
                            end

                            return false
                        end,
                        __real_registers[55]
                    )
                    __real_registers[54] = nil
                    dispatch = if not FFlagSendTemplateContextWithPrompt then 341 else 337
                else
                    __real_registers[55] = u127.current
                    dispatch = if __real_registers[55] == nil then 341 else 338
                end
            elseif dispatch < 361 then
                if dispatch < 349 then
                    if dispatch < 343 then
                        if dispatch < 340 then
                            dispatch = if dispatch < 339 then
                                if __real_registers[55].session ~= u190 then 341 else 339
                            else
                                if #messages ~= 0 then 341 else 340
                        elseif dispatch < 341 then
                            __real_registers[54] = __real_registers[55].selection
                            dispatch = 341
                        elseif dispatch < 342 then
                            __real_registers[55] = {
                                currentSessionId = u282,
                                internalTesting = u314,
                                agentSpecVersion = __real_registers[70],
                                setAgentSpecVersion = __real_registers[71],
                                messages = messages,
                                localToolActions = u7135,
                                ftuxRetrySelection = __real_registers[54],
                                answerForm = __real_registers[52],
                                submitAnswerText = __real_registers[53],
                                composerText = __real_registers[109],
                                hasComposerText = __real_registers[110],
                            }
                            dispatch = if FFlagBuildChatAttachTextFiles then 343 else 342
                        else
                            dispatch = if not FFlagBuildChatAttachPhotos then 344 else 343
                        end
                    elseif dispatch < 346 then
                        if dispatch < 344 then
                            __real_registers[56] = __real_registers[111] or __real_registers[36]
                            dispatch = 345
                        elseif dispatch < 345 then
                            __real_registers[56] = __real_registers[111]
                            dispatch = 345
                        else
                            __real_registers[55].composerErrorText = __real_registers[56]
                            __real_registers[55].fundingFailure = __real_registers[38]
                            __real_registers[55].setComposerText = u2248
                            __real_registers[55].setPrefilledComposerText = __real_registers[15]
                            __real_registers[55].composerImages = __real_registers[4]
                            __real_registers[55].setComposerImages = setComposerImages
                            __real_registers[55].retryComposerImage = __real_registers[32]
                            __real_registers[55].composerResourceAttachments = __real_registers[5]
                            __real_registers[55].findComposerResourceAttachmentIndexByUri = __real_registers[20]
                            dispatch = if not FFlagBuildChatPasteAsAttachment then 347 else 346
                        end
                    elseif dispatch < 347 then
                        __real_registers[56] = __real_registers[21]
                        dispatch = 348
                    elseif dispatch < 348 then
                        __real_registers[56] = addComposerResourceAttachment
                        dispatch = 348
                    else
                        __real_registers[55].addComposerResourceAttachment = __real_registers[56]
                        dispatch = if not FFlagBuildChatPasteAsAttachment then 350 else 349
                    end
                elseif dispatch < 355 then
                    if dispatch < 352 then
                        if dispatch < 350 then
                            __real_registers[56] = __real_registers[22]
                            dispatch = 351
                        elseif dispatch < 351 then
                            __real_registers[56] = nil
                            dispatch = 351
                        else
                            __real_registers[55].addComposerPastedText = __real_registers[56]
                            dispatch = if not FFlagBuildChatAttachTextFiles then 353 else 352
                        end
                    elseif dispatch < 353 then
                        __real_registers[56] = __real_registers[24]
                        dispatch = 354
                    elseif dispatch < 354 then
                        __real_registers[56] = nil
                        dispatch = 354
                    else
                        __real_registers[55].addComposerPickedTextFiles = __real_registers[56]
                        dispatch = if not FFlagBuildChatAttachPhotos then 356 else 355
                    end
                elseif dispatch < 358 then
                    if dispatch < 356 then
                        __real_registers[56] = __real_registers[31]
                        dispatch = 357
                    elseif dispatch < 357 then
                        __real_registers[56] = nil
                        dispatch = 357
                    else
                        __real_registers[55].addComposerPickedImages = __real_registers[56]
                        __real_registers[55].removeComposerResourceAttachmentAtIndex = __real_registers[25]
                        __real_registers[55].clearComposerResourceAttachments = __real_registers[26]
                        dispatch = if not FFlagBuildExperienceModelPicker then 360 else 358
                    end
                elseif dispatch < 359 then
                    __real_registers[56] = false
                    dispatch = if u268 == nil then 361 else 359
                else
                    __real_registers[56] = if dispatch < 360 then u268.hasObservedModels else nil
                    dispatch = 361
                end
            elseif dispatch < 372 then
                if dispatch < 366 then
                    if dispatch < 363 then
                        if dispatch < 362 then
                            __real_registers[55].hasPreparedModelSession = __real_registers[56]
                            dispatch = if not FFlagBuildExperienceModelPicker then 364 else 362
                        else
                            dispatch = if u268 == nil then 364 else 363
                        end
                    elseif dispatch < 364 then
                        __real_registers[56] = u268.models
                        dispatch = 365
                    elseif dispatch < 365 then
                        __real_registers[56] = nil
                        dispatch = 365
                    else
                        __real_registers[55].modelSessionModels = __real_registers[56]
                        __real_registers[56] = __real_registers[33]
                        dispatch = if __real_registers[56] then 374 else 366
                    end
                elseif dispatch < 369 then
                    if dispatch < 367 then
                        __real_registers[56] = FFlagBuildExperienceModelPicker
                        dispatch = if not __real_registers[56] then 374 else 367
                    elseif dispatch < 368 then
                        __real_registers[56] = __real_registers[63]
                        dispatch = if __real_registers[56] then 374 else 368
                    else
                        __real_registers[56] = __real_registers[85]
                        dispatch = if __real_registers[56] then 374 else 369
                    end
                elseif dispatch < 370 then
                    dispatch = if u268 == nil then 372 else 370
                elseif dispatch < 371 then
                    dispatch = if not u268.isBusy then 372 else 371
                else
                    __real_registers[56] = not hasOpenTurn
                    dispatch = if __real_registers[56] then 374 else 372
                end
            elseif dispatch < 378 then
                if dispatch < 375 then
                    if dispatch < 373 then
                        __real_registers[56] = false
                        dispatch = if __real_registers[111] == nil then 374 else 373
                    elseif dispatch < 374 then
                        __real_registers[56] = not __real_registers[113]
                        dispatch = 374
                    else
                        __real_registers[55].isComposerSendBlocked = __real_registers[56]
                        __real_registers[55].isAssistantResponding = hasOpenTurn
                        __real_registers[55].canStopAssistantResponse = u6540
                        __real_registers[55].canSendWhileResponding = u1253
                        __real_registers[55].sendMessage = __real_registers[44]
                        __real_registers[55].stopAssistantResponse = __real_registers[48]
                        __real_registers[55].setScrollingFrame = u1599.setScrollingFrame
                        dispatch = if not FFlagBuildExperienceChatAccordionScrollAnchor then 376 else 375
                    end
                elseif dispatch < 376 then
                    __real_registers[56] = u1599.anchorToInstance
                    dispatch = 377
                elseif dispatch < 377 then
                    __real_registers[56] = nil
                    dispatch = 377
                else
                    __real_registers[55].anchorScrollToInstance = __real_registers[56]
                    __real_registers[55].textBoxRef = u1534
                    __real_registers[55].clockBinding = __real_registers[6]
                    __real_registers[55].playtestPlaceId = placeId
                    dispatch = if placeId == nil then 379 else 378
                end
            elseif dispatch < 381 then
                if dispatch < 379 then
                    __real_registers[56] = __real_registers[50]
                    dispatch = 380
                elseif dispatch < 380 then
                    __real_registers[56] = nil
                    dispatch = 380
                else
                    __real_registers[55].launchPlaytest = __real_registers[56]
                    __real_registers[55].hasPublishedTurn = __real_registers[104]
                    __real_registers[55].subagentTaskState = __real_registers[103]
                    __real_registers[55].isHistoryHydrationComplete = __real_registers[78]
                    __real_registers[55].isHistoryLoading = __real_registers[79]
                    __real_registers[55].isHistoryExhausted = __real_registers[102]
                    __real_registers[55].promptQueueSender = __real_registers[47]
                    __real_registers[55].serverQueueCapability = __real_registers[67]
                    dispatch = if not current then 382 else 381
                end
            else
                if dispatch < 382 then
                    __real_registers[56] = __real_registers[69]
                else
                    if not (dispatch < 383) then
                        __real_registers[55].setQueueRefusalHandler = __real_registers[56]
                        return __real_registers[55]
                    end

                    __real_registers[56] = nil
                end

                dispatch = 383
            end
        end
    end
end