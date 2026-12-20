-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.useLibraryChatComposer
-- Decompile time: 17.20 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

require(BuildExperience.Chat.useChatSessionCore)

local GetLibraryStore = require(BuildExperience.Stores.GetLibraryStore)
require(BuildExperience.Stores.GetLibraryStore.createLibraryStore)

local LibraryTypes = require(script.Parent.LibraryTypes)
require(BuildExperience.Chat.chatTypes)

local FFlagBuildExperienceComposerDictation = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local FFlagBuildChatAttachPhotos = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FFlagBuildChatAttachTextFiles = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildLibraryAttachPhotosAndFiles = require(BuildExperience.Flags.FFlagBuildLibraryAttachPhotosAndFiles)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)

require(BuildExperience.Telemetry.attachmentTelemetry)
require(BuildExperience.Components.ModelPicker.ModelPickerTypes)
require(BuildExperience.PromptQueue.PromptQueueUiTypes)

local getPromptQueueViewKey = require(BuildExperience.PromptQueue.getPromptQueueViewKey)
local FFlagBuildExperiencePromptQueue = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)

return function(a1, a2, a3, a4, a5)
    -- Line: 24
    -- upvalues: GetLibraryStore (val), SignalsReact (val), React (val), LibraryTypes (val)
    -- upvalues: FFlagBuildChatAttachmentTelemetry (val), FFlagBuildExperiencePromptQueue (val)
    -- upvalues: FFlagBuildLibraryAttachPhotosAndFiles (val), FFlagBuildChatAttachTextFiles (val)
    -- upvalues: FFlagBuildChatAttachPhotos (val), FFlagBuildExperienceComposerDictation (val)
    -- upvalues: getPromptQueueViewKey (val)
    -- types: a2: boolean, a3: boolean?
    local u6 = GetLibraryStore()
    local u10 = SignalsReact.useSignalState(u6.getChatResourceRequest)
    local u14 = React.useRef(0)
    local u18 = React.useRef(nil)
    local u22 = React.useRef(a1)
    u22.current = a1
    local u27 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 38
            -- upvalues: u22 (val), LibraryTypes (upval), FFlagBuildChatAttachmentTelemetry (upval)
            -- types: a3: boolean?
            local current = u22.current
            local v1 = LibraryTypes.toResourceAttachment(a1)

            if current.findComposerResourceAttachmentIndexByUri(v1.uri) ~= nil then
                return false
            end

            if not FFlagBuildChatAttachmentTelemetry then
                current.addComposerResourceAttachment(v1)
            else
                current.addComposerResourceAttachment(v1, a2, a3)
            end

            return true
        end,
        {}
    )
    local u32 = React.useCallback(
        function(a1) -- Line: 53; upvalues: u22 (val), LibraryTypes (upval); types: a1: string
            local current = u22.current
            local v1 = current.findComposerResourceAttachmentIndexByUri(LibraryTypes.toResourceUri(a1))

            if v1 == nil then
                return false
            end

            current.removeComposerResourceAttachmentAtIndex(v1)

            return true
        end,
        {}
    )
    local u35 = if not FFlagBuildExperiencePromptQueue then nil else a5
    local queuesWhileResponding = false

    if u35 ~= nil then
        queuesWhileResponding = u35.queuesWhileResponding
    end

    local isComposerSendBlocked = a1.isComposerSendBlocked

    if not isComposerSendBlocked then
        isComposerSendBlocked = a1.isAssistantResponding

        if isComposerSendBlocked then
            isComposerSendBlocked = false

            if #a1.composerResourceAttachments > 0 then
                isComposerSendBlocked = not queuesWhileResponding
            end
        end
    end

    local answerForm = a1.answerForm
    local localToolActions = a1.localToolActions
    local submitAnswerText = a1.submitAnswerText
    local useEffect = React.useEffect
    local v1 = {u6, u10, a2, answerForm, u27, u32, a1.textBoxRef}

    useEffect(
        function()
            -- Line: 75
            -- upvalues: u10 (val), u14 (val), u32 (val), FFlagBuildChatAttachmentTelemetry (upval), u27 (val), u6 (val)
            -- upvalues: a2 (val), answerForm (val), a1 (val)
            if u10 ~= nil and not (u10.token <= u14.current) then
                u14.current = u10.token
                local resources = u10.resources

                if u10.action ~= "Remove" then
                    local v1 = {}

                    for i, j in resources do
                        v1[j.path] = true
                    end

                    for k, n in u10.replacePaths do
                        if not v1[n] then
                            u32(n)
                        end
                    end

                    for m, i5 in resources do
                        if not FFlagBuildChatAttachmentTelemetry then
                            u27(i5)
                        else
                            u27(i5, "library_sheet")
                        end
                    end
                else
                    for i6, i7 in resources do
                        u32(i7.path)
                    end
                end

                u6.consumeChatResourceRequest(u10.token)

                if a2
                    and answerForm == nil
                    and u10.action == "Add"
                    and u10.focusComposer ~= false
                    and a1.textBoxRef.current ~= nil then
                    a1.textBoxRef.current.focus()
                end
            end
        end,
        v1
    )

    local useLayoutEffect = React.useLayoutEffect

    local function v2()
        -- Line: 125
        -- upvalues: a4 (val), answerForm (val), localToolActions (val), submitAnswerText (val), a1 (val), u27 (val)
        -- upvalues: FFlagBuildLibraryAttachPhotosAndFiles (upval), FFlagBuildChatAttachTextFiles (upval)
        -- upvalues: FFlagBuildChatAttachPhotos (upval), u32 (val), isComposerSendBlocked (val), a3 (val), u35 (val)
        -- upvalues: FFlagBuildExperienceComposerDictation (upval), FFlagBuildChatAttachmentTelemetry (upval), u18 (val)
        -- upvalues: u6 (val)
        local v1 = {
            tracksExternalText = true,
            modelPicker = a4,
            answerForm = answerForm,
            localToolActions = localToolActions,
            onSubmitAnswerText = submitAnswerText,
            composerText = a1.composerText,
            composerErrorText = a1.composerErrorText,
            onComposerChanged = a1.setComposerText,
            images = a1.composerImages,
            onImagesChanged = a1.setComposerImages,
            onRetryImage = a1.retryComposerImage,
            resourceAttachments = a1.composerResourceAttachments,
            onAddResource = u27,
        }
        v1.onAddPickedTextFiles = if not FFlagBuildLibraryAttachPhotosAndFiles then
            nil
        else
            if not FFlagBuildChatAttachTextFiles then nil else a1.addComposerPickedTextFiles
        v1.onAddPickedImages = if not FFlagBuildLibraryAttachPhotosAndFiles then
            nil
        else
            if not FFlagBuildChatAttachPhotos then nil else a1.addComposerPickedImages
        v1.onRemoveResourceAttachment = a1.removeComposerResourceAttachmentAtIndex
        v1.onRemoveResourceByPath = u32
        v1.isSendBlocked = isComposerSendBlocked
        v1.isReadOnly = a3
        v1.textBoxRef = a1.textBoxRef
        v1.isAssistantResponding = a1.isAssistantResponding
        v1.canStopAssistantResponse = a1.canStopAssistantResponse
        v1.canSendWhileResponding = a1.canSendWhileResponding
        local onSend = if u35 == nil then a1.sendMessage else u35.onSend
        v1.onSend = onSend
        v1.onStop = a1.stopAssistantResponse
        v1.promptQueue = u35
        v1.currentSessionId = if FFlagBuildExperienceComposerDictation then
            a1.currentSessionId
        else
            if not FFlagBuildChatAttachmentTelemetry then nil else a1.currentSessionId
        u18.current = v1

        u6.setChatComposerState(v1)
    end

    v1 = {
        u6,
        a4,
        a1.composerText,
        answerForm,
        localToolActions,
        submitAnswerText,
        a1.composerErrorText,
        a1.setComposerText,
        a1.composerImages,
        a1.setComposerImages,
        a1.retryComposerImage,
        a1.composerResourceAttachments,
        u27,
        if not FFlagBuildLibraryAttachPhotosAndFiles then
            nil
        else
            if not FFlagBuildChatAttachTextFiles then nil else a1.addComposerPickedTextFiles,
        if not FFlagBuildLibraryAttachPhotosAndFiles then
            nil
        else
            if not FFlagBuildChatAttachPhotos then nil else a1.addComposerPickedImages,
        a1.removeComposerResourceAttachmentAtIndex,
    }
    local textBoxRef = a1.textBoxRef
    local isAssistantResponding = a1.isAssistantResponding
    local canStopAssistantResponse = a1.canStopAssistantResponse
    local canSendWhileResponding = a1.canSendWhileResponding
    local sendMessage = a1.sendMessage
    local stopAssistantResponse = a1.stopAssistantResponse
    local v3 = if not FFlagBuildExperiencePromptQueue then false else getPromptQueueViewKey(u35)
    local onSend = if u35 == nil then false else u35.onSend
    local onQueue = if u35 == nil then false else u35.onQueue
    local onRemove = if u35 == nil then false else u35.onRemove
    local onEdit = if u35 == nil then false else u35.onEdit
    local onSteer = if u35 == nil then false else u35.onSteer
    local onMove = if u35 == nil then false else u35.onMove
    v1[17] = u32
    v1[18] = isComposerSendBlocked
    v1[19] = a3
    v1[20] = textBoxRef
    v1[21] = isAssistantResponding
    v1[22] = canStopAssistantResponse
    v1[23] = canSendWhileResponding
    v1[24] = sendMessage
    v1[25] = stopAssistantResponse
    v1[26] = v3
    v1[27] = onSend
    v1[28] = onQueue
    v1[29] = onRemove
    v1[30] = onEdit
    v1[31] = onSteer
    v1[32] = onMove
    local isEditDisabled = if u35 == nil then false else u35.isEditDisabled
    local currentSessionId = if FFlagBuildExperienceComposerDictation then
        a1.currentSessionId
    else
        if not FFlagBuildChatAttachmentTelemetry then nil else a1.currentSessionId
    v1[33] = isEditDisabled
    v1[34] = queuesWhileResponding
    v1[35] = currentSessionId

    useLayoutEffect(v2, v1)

    v1 = {u6}
    React.useEffect(
        function() -- Line: 209; upvalues: u6 (val), u18 (val)
            return function() -- Line: 210; upvalues: u6 (upval), u18 (upval)
                if (u6.getChatComposerState(false)) == u18.current then
                    u6.setChatComposerState(nil)
                end
            end
        end,
        v1
    )

    return isComposerSendBlocked
end