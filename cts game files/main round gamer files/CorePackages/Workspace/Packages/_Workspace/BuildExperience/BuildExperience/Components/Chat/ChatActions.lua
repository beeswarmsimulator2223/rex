-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatActions
-- Decompile time: 68.22 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(BuildExperience.Components.ModelPicker.ModelPickerTypes)

local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperiencePromptQueue = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)
local FFlagBuildExperienceSingleLineComposer = require(BuildExperience.Flags.FFlagBuildExperienceSingleLineComposer)
local FFlagBuildEnableFTUXChips = require(BuildExperience.Flags.FFlagBuildEnableFTUXChips)
local FFlagBuildExperienceInGameShellComposer = require(Parent.SharedFlags).FFlagBuildExperienceInGameShellComposer
local FFlagBuildExperienceFTUXChipSendGuidance = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipSendGuidance)
local FFlagBuildExperienceFTUXChipExhaustedTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipExhaustedTelemetry)
local FFlagBuildFTUXChipInfiniteScroll = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)
local FFlagBuildChatPasteAsAttachment = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachmentMenu = require(BuildExperience.Flags.FFlagBuildChatAttachmentMenu)
local FFlagBuildExperienceComposerDictation = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local FFlagBuildExperienceComposerDictationChips = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictationChips)
local FFlagBuildChatAttachTextFiles = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildChatAttachPhotos = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FFlagBuildChatAttachmentsInComposer = require(BuildExperience.Flags.FFlagBuildChatAttachmentsInComposer)
local FFlagBuildChatFilePickerErrorMessages = require(BuildExperience.Flags.FFlagBuildChatFilePickerErrorMessages)
local FFlagBuildChatSingularTruncatedMessages = require(BuildExperience.Flags.FFlagBuildChatSingularTruncatedMessages)
local FFlagBuildChatCapturesMaxImagesMessage = require(BuildExperience.Flags.FFlagBuildChatCapturesMaxImagesMessage)
local FFlagBuildLibraryAttachPhotosAndFiles = require(BuildExperience.Flags.FFlagBuildLibraryAttachPhotosAndFiles)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local ChatSessionTelemetryGranularityContext = if not FFlagBuildChatAttachmentTelemetry then
    nil
else
    require(BuildExperience.Chat.ChatSessionTelemetryGranularityContext)
local FIntBuildChatMaxResourceAttachments = require(BuildExperience.Flags.FIntBuildChatMaxResourceAttachments)
local FIntBuildChatMaxFilesSnackbarAutoDismissSeconds = require(BuildExperience.Flags.FIntBuildChatMaxFilesSnackbarAutoDismissSeconds)
local isImageAttachmentSupported = require(BuildExperience.utils.isImageAttachmentSupported)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local createGalleryCaptureSource = require(Parent.Moments.createGalleryCaptureSource)
local chatTypes = require(BuildExperience.Chat.chatTypes)
local chatConstants = require(BuildExperience.Chat.chatConstants)
local getRemainingImageAttachments = require(BuildExperience.Chat.getRemainingImageAttachments)
local pastedTextAttachment = require(BuildExperience.Chat.pastedTextAttachment)
local getRemainingResourceAttachments = require(BuildExperience.Chat.getRemainingResourceAttachments)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local ChatCaptureGalleryContainer = require(script.Parent.ChatCaptureGallery.ChatCaptureGalleryContainer)
local ChatComposer = require(script.Parent.ChatComposer)
local ChatComposerAttachmentRow = require(script.Parent.ChatComposerAttachmentRow)
local createComposerAttachmentTelemetry = require(script.Parent.createComposerAttachmentTelemetry)
local ChatImagePreviewList = require(script.Parent.ChatImagePreviewList)

require(script.Parent.createComposerDictationTelemetry)

local matchPromptChip = require(script.Parent.matchPromptChip)
local PromptChipGroup = require(script.Parent.PromptChipGroup)
local ChatResourceAttachmentList = require(script.Parent.ChatResourceAttachmentList)
local PromptQueuePanel = require(script.Parent.PromptQueuePanel)

require(BuildExperience.PromptQueue.PromptQueueUiTypes)

local useMaxAttachmentsMessage = require(script.Parent.useMaxAttachmentsMessage)
require(script.Parent.usePickFiles)

local usePickedImages = require(script.Parent.usePickedImages)
local usePickedTextFiles = require(script.Parent.usePickedTextFiles)
local AutoDismissSnackbar = require(BuildExperience.Components.AutoDismissSnackbar.AutoDismissSnackbar)
local View = Foundation.View
local Text = Foundation.Text
local IconName = Foundation.Enums.IconName

local function renderMaxAttachmentsSnackbar(a1, a2, a3, a4)
    -- Line: 77
    -- upvalues: React (val), AutoDismissSnackbar (val), FIntBuildChatMaxFilesSnackbarAutoDismissSeconds (val)
    -- types: a1: number, a2: string, a3: function, a4: string
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v1 = {}
    local v2 = ("Shown%*"):format(a1)
    v1[v2] = (React.createElement(
        AutoDismissSnackbar,
        {
            title = a2,
            onClose = a3,
            autoDismissSeconds = FIntBuildChatMaxFilesSnackbarAutoDismissSeconds,
            testId = a4,
        }
    ))

    return createElement(Fragment, nil, v1)
end

local function createChipTranscriptHandler(a1, a2)
    -- Line: 156
    -- upvalues: matchPromptChip (val)
    -- types: a1: table, a2: function
    return function(a1_2) -- Line: 160; upvalues: matchPromptChip (upval), a1 (val), a2 (val); types: a1_2: string
        local v1 = matchPromptChip(a1_2, a1)

        if v1 == nil then
            return false
        end

        a2(v1)

        return true
    end
end

local function getTruncatedAddedCount(a1, a2) -- Line: 171; types: a2: number
    local pickError = a1.pickError

    if pickError ~= nil and pickError.addedCount ~= nil then
        return pickError.addedCount
    end

    return a2
end

local function createPickErrorSnackbar(a1, a2, a3, a4)
    -- Line: 176
    -- upvalues: renderMaxAttachmentsSnackbar (val)
    -- types: a2: string, a3: string, a4: string
    local pickError = a1.pickError

    if pickError == nil then
        return nil
    end

    return renderMaxAttachmentsSnackbar(pickError.count, if pickError.reason ~= "Truncated" then a2 else a3, a1.dismissPickError, a4)
end

local function withSurface(a1, a2) -- Line: 195; types: a1: function?
    if a1 ~= nil then
        return function(a1_2) -- Line: 200; upvalues: a1 (val), a2 (val); types: a1_2: table
            a1(a1_2, a2)
        end
    end

    return nil
end

local function logsRemoval(a1, a2, a3) -- Line: 207; types: a1: function?, a2: table
    if a1 ~= nil then
        return function(a1_2) -- Line: 213; upvalues: a2 (val), a3 (val), a1 (val); types: a1_2: number
            local v1 = a2[a1_2]

            if v1 ~= nil then
                a3.logResourceRemoved(v1)
            end

            a1(a1_2)
        end
    end

    return nil
end

local function countNewCaptures(a1, a2) -- Line: 224; types: a1: table, a2: table
    local v1 = {}

    for i, j in a2 do
        if j.capture ~= nil then
            v1[j.capture] = true
        end
    end

    local v2 = 0

    for k, n in a1 do
        if not v1[n] then
            v2 = v2 + 1
        end
    end

    return v2
end

local function countScreenshots(a1) -- Line: 241; types: a1: table
    local v1 = 0

    for i, j in a1 do
        if j.CaptureType == Enum.CaptureType.Screenshot then
            v1 = v1 + 1
        end
    end

    return v1
end

local function useDictationOptions(a1, a2, a3)
    -- Line: 253
    -- upvalues: FFlagBuildExperienceComposerDictation (val), FFlagBuildExperienceComposerDictationChips (val)
    -- upvalues: React (val), matchPromptChip (val)
    -- types: a1: table, a2: table, a3: boolean
    if not FFlagBuildExperienceComposerDictation then
        return nil
    end

    local onPromptChipActivated = a1.onPromptChipActivated
    local u12 = FFlagBuildExperienceComposerDictationChips

    if u12 then
        u12 = a3

        if u12 then
            u12 = false

            if #a2 > 0 then
                u12 = onPromptChipActivated ~= nil
            end
        end
    end

    local dictationSurface = a1.dictationSurface
    local getDictationTelemetryGranularity = a1.getDictationTelemetryGranularity
    local isDictationSurfaceVisible = a1.isDictationSurfaceVisible

    return React.useMemo(
        function()
            -- Line: 271
            -- upvalues: dictationSurface (val), getDictationTelemetryGranularity (val), isDictationSurfaceVisible (val)
            -- upvalues: u12 (val), onPromptChipActivated (val), a2 (val), matchPromptChip (upval)
            local v1
            local v2 = {
                surface = dictationSurface or "other",
                getTelemetryGranularity = getDictationTelemetryGranularity,
                isSurfaceVisible = isDictationSurfaceVisible,
            }

            if not u12 or onPromptChipActivated == nil then
                v1 = nil
            else
                local u7 = a2
                local u8 = onPromptChipActivated

                function v1(a1)
                    -- Line: 160
                    -- upvalues: matchPromptChip (upval), u7 (val), u8 (val)
                    -- types: a1: string
                    local v1 = matchPromptChip(a1, u7)

                    if v1 == nil then
                        return false
                    end

                    u8(v1)

                    return true
                end
            end

            v2.onTranscript = v1

            return v2
        end,
        {
            dictationSurface,
            getDictationTelemetryGranularity,
            isDictationSurfaceVisible,
            u12,
            if not u12 then nil else onPromptChipActivated,
            if not u12 then nil else a2,
        }
    )
end

return function(a1)
    -- Line: 296
    -- upvalues: FFlagBuildChatAttachmentTelemetry (val), React (val), createComposerAttachmentTelemetry (val)
    -- upvalues: FFlagBuildChatCapturesMaxImagesMessage (val), useMaxAttachmentsMessage (val)
    -- upvalues: getRemainingResourceAttachments (val), FFlagBuildChatAttachTextFiles (val), usePickedTextFiles (val)
    -- upvalues: getRemainingImageAttachments (val), FFlagBuildChatAttachPhotos (val), usePickedImages (val)
    -- upvalues: FFlagBuildEnableFTUXChips (val), FFlagBuildExperienceFTUXChipSendGuidance (val)
    -- upvalues: useDictationOptions (val), isImageAttachmentSupported (val), FFlagBuildChatAttachmentMenu (val)
    -- upvalues: useLocalization (val), LocalizationStrings (val), FIntBuildChatMaxResourceAttachments (val)
    -- upvalues: chatConstants (val), FFlagBuildChatFilePickerErrorMessages (val)
    -- upvalues: FFlagBuildChatSingularTruncatedMessages (val), createGalleryCaptureSource (val), countNewCaptures (val)
    -- upvalues: IconName (val), ChatResourceAttachmentList (val), FFlagBuildLibraryAttachPhotosAndFiles (val)
    -- upvalues: FFlagBuildChatAttachmentsInComposer (val), View (val), FFlagBuildExperiencePromptQueue (val)
    -- upvalues: PromptQueuePanel (val), renderMaxAttachmentsSnackbar (val), AutoDismissSnackbar (val)
    -- upvalues: FIntBuildChatMaxFilesSnackbarAutoDismissSeconds (val), ChatImagePreviewList (val), ChatComposer (val)
    -- upvalues: FFlagBuildExperienceModelPicker (val), ChatComposerAttachmentRow (val)
    -- upvalues: FFlagBuildChatPasteAsAttachment (val), chatTypes (val), pastedTextAttachment (val)
    -- upvalues: FFlagBuildExperienceInGameShellComposer (val), FFlagBuildExperienceSingleLineComposer (val)
    -- upvalues: PromptChipGroup (val), FFlagBuildExperienceFTUXChipExhaustedTelemetry (val)
    -- upvalues: FFlagBuildFTUXChipInfiniteScroll (val), Text (val), ChatCaptureGalleryContainer (val)
    -- upvalues: ChatSessionTelemetryGranularityContext (val)
    -- types: a1: table
    local u24, v1, v2, v3, v4, v5, v6, v7, v8
    local images = a1.images

    if not images then
        images = {}
    end

    local resourceAttachments = a1.resourceAttachments

    if not resourceAttachments then
        resourceAttachments = {}
    end

    local promptChips = a1.promptChips or {}
    local u13 = if not FFlagBuildChatAttachmentTelemetry then nil else a1.dictationSurface or "other"

    if not FFlagBuildChatAttachmentTelemetry then
        u24 = nil
    else
        local useMemo = React.useMemo
        v8 = {u13, a1.getDictationTelemetryGranularity}
        u24 = useMemo(
            function() -- Line: 304; upvalues: createComposerAttachmentTelemetry (upval), u13 (val), a1 (val)
                return createComposerAttachmentTelemetry({surface = u13, getGranularity = a1.getDictationTelemetryGranularity})
            end,
            v8
        )
    end

    local v9 = if not FFlagBuildChatCapturesMaxImagesMessage then
        nil
    else
        useMaxAttachmentsMessage(0 < (getRemainingResourceAttachments(resourceAttachments)))

    if not FFlagBuildChatAttachTextFiles then
        v8 = nil
    else
        local onAddPickedTextFiles_2
        local v10 = {resourceAttachments = resourceAttachments}

        if not FFlagBuildChatAttachmentTelemetry then
            onAddPickedTextFiles_2 = a1.onAddPickedTextFiles
        else
            local onAddPickedTextFiles = a1.onAddPickedTextFiles
            onAddPickedTextFiles_2 = if onAddPickedTextFiles == nil then
                nil
            else
                function(a1) -- Line: 200; upvalues: onAddPickedTextFiles (val), u13 (val); types: a1: table
                    onAddPickedTextFiles(a1, u13)
                end
        end

        v10.onAddPickedTextFiles = onAddPickedTextFiles_2
        v10.onPickAtLimit = if not FFlagBuildChatCapturesMaxImagesMessage then nil else v9.show
        v10.onPickFinished = if not FFlagBuildChatAttachmentTelemetry then
            nil
        else
            function(a1) -- Line: 323; upvalues: u24 (val)
                u24.logFilePickFinished("files", a1)
            end
        v8 = usePickedTextFiles(v10)
    end

    local u98 = if not FFlagBuildChatCapturesMaxImagesMessage then
        nil
    else
        0 < (getRemainingImageAttachments(images))
    local u106 = if not FFlagBuildChatCapturesMaxImagesMessage then nil else useMaxAttachmentsMessage(u98)

    if not FFlagBuildChatAttachPhotos then
        v1 = nil
    else
        local onAddPickedImages_2
        v2 = {images = images}

        if not FFlagBuildChatAttachmentTelemetry then
            onAddPickedImages_2 = a1.onAddPickedImages
        else
            local onAddPickedImages = a1.onAddPickedImages
            onAddPickedImages_2 = if onAddPickedImages == nil then
                nil
            else
                function(a1) -- Line: 200; upvalues: onAddPickedImages (val), u13 (val); types: a1: table
                    onAddPickedImages(a1, u13)
                end
        end

        v2.onAddPickedImages = onAddPickedImages_2
        v2.onPickAtLimit = if not FFlagBuildChatCapturesMaxImagesMessage then nil else u106.show
        v2.onPickFinished = if not FFlagBuildChatAttachmentTelemetry then
            nil
        else
            function(a1) -- Line: 344; upvalues: u24 (val)
                u24.logFilePickFinished("photos", a1)
            end
        v1 = usePickedImages(v2)
    end

    v2 = #images > 0
    local v11 = #resourceAttachments > 0
    local v12 = FFlagBuildEnableFTUXChips

    if v12 then
        v12 = true

        if not (#promptChips > 0) then
            v12 = a1.isPromptChipsLoading == true
        end
    end

    local v13 = FFlagBuildExperienceFTUXChipSendGuidance and v12 and a1.ftuxGuidanceText ~= nil
    local v14 = useDictationOptions(a1, promptChips, v12)
    local unmounted_2, unmounted = React.useState("unmounted")
    local u251 = React.useRef(nil)
    local u257 = if not FFlagBuildChatAttachmentTelemetry then nil else React.useRef(nil)
    local u261 = React.useRef(false)
    local v15 = false

    if a1.allowImageAttachments ~= false then
        v15 = isImageAttachmentSupported()
    end

    if not FFlagBuildChatAttachmentMenu then
        v4 = nil
    else
        local CHAT_ATTACHMENT_FILES_TRUNCATED_SINGULAR, CHAT_ATTACHMENT_IMAGES_TRUNCATED_SINGULAR
        local v16 = {captures = LocalizationStrings.CHAT_ATTACHMENT_MENU_CAPTURES}
        v16.files = if not FFlagBuildChatAttachTextFiles then
            nil
        else
            LocalizationStrings.CHAT_ATTACHMENT_MENU_FILES
        v16.maxFiles = if not FFlagBuildChatAttachTextFiles then
            nil
        else
            {
                LocalizationStrings.CHAT_ATTACHMENT_MAX_FILES,
                limit = FIntBuildChatMaxResourceAttachments,
            }
        v16.photos = if not FFlagBuildChatAttachPhotos then
            nil
        else
            LocalizationStrings.CHAT_ATTACHMENT_MENU_PHOTOS
        v16.maxImages = if FFlagBuildChatAttachPhotos then
            {
                LocalizationStrings.CHAT_ATTACHMENT_MAX_IMAGES,
                limit = chatConstants.MAX_IMAGE_ATTACHMENTS,
            }
        else
            if not FFlagBuildChatCapturesMaxImagesMessage then
                nil
            else
                {
                    LocalizationStrings.CHAT_ATTACHMENT_MAX_IMAGES,
                    limit = chatConstants.MAX_IMAGE_ATTACHMENTS,
                }
        v16.pickFailed = if not FFlagBuildChatFilePickerErrorMessages then
            nil
        else
            if FFlagBuildChatAttachTextFiles then
                LocalizationStrings.CHAT_ATTACHMENT_PICK_FAILED
            else
                if not FFlagBuildChatAttachPhotos then
                    nil
                else
                    LocalizationStrings.CHAT_ATTACHMENT_PICK_FAILED

        if not FFlagBuildChatFilePickerErrorMessages or not FFlagBuildChatAttachTextFiles then
            CHAT_ATTACHMENT_FILES_TRUNCATED_SINGULAR = nil
        else
            local pickError_2, v17

            if not FFlagBuildChatSingularTruncatedMessages then
                CHAT_ATTACHMENT_FILES_TRUNCATED_SINGULAR = {LocalizationStrings.CHAT_ATTACHMENT_FILES_TRUNCATED}
                v17 = FIntBuildChatMaxResourceAttachments
                pickError_2 = v8.pickError
                CHAT_ATTACHMENT_FILES_TRUNCATED_SINGULAR.count = if pickError_2 == nil then
                    v17
                else
                    if pickError_2.addedCount == nil then v17 else pickError_2.addedCount
            else
                local v18 = FIntBuildChatMaxResourceAttachments
                local pickError = v8.pickError

                if (if pickError == nil then
                    v18
                else
                    if pickError.addedCount == nil then v18 else pickError.addedCount)
                    ~= 1 then
                    CHAT_ATTACHMENT_FILES_TRUNCATED_SINGULAR = {LocalizationStrings.CHAT_ATTACHMENT_FILES_TRUNCATED}
                    v17 = FIntBuildChatMaxResourceAttachments
                    pickError_2 = v8.pickError
                    CHAT_ATTACHMENT_FILES_TRUNCATED_SINGULAR.count = if pickError_2 == nil then
                        v17
                    else
                        if pickError_2.addedCount == nil then v17 else pickError_2.addedCount
                else
                    CHAT_ATTACHMENT_FILES_TRUNCATED_SINGULAR = LocalizationStrings.CHAT_ATTACHMENT_FILES_TRUNCATED_SINGULAR
                end
            end
        end

        v16.filesTruncated = CHAT_ATTACHMENT_FILES_TRUNCATED_SINGULAR

        if not FFlagBuildChatFilePickerErrorMessages or not FFlagBuildChatAttachPhotos then
            CHAT_ATTACHMENT_IMAGES_TRUNCATED_SINGULAR = nil
        else
            local MAX_IMAGE_ATTACHMENTS_2, pickError_4

            if not FFlagBuildChatSingularTruncatedMessages then
                CHAT_ATTACHMENT_IMAGES_TRUNCATED_SINGULAR = {LocalizationStrings.CHAT_ATTACHMENT_IMAGES_TRUNCATED}
                MAX_IMAGE_ATTACHMENTS_2 = chatConstants.MAX_IMAGE_ATTACHMENTS
                pickError_4 = v1.pickError
                CHAT_ATTACHMENT_IMAGES_TRUNCATED_SINGULAR.count = if pickError_4 == nil then
                    MAX_IMAGE_ATTACHMENTS_2
                else
                    if pickError_4.addedCount == nil then
                        MAX_IMAGE_ATTACHMENTS_2
                    else
                        pickError_4.addedCount
            else
                local MAX_IMAGE_ATTACHMENTS = chatConstants.MAX_IMAGE_ATTACHMENTS
                local pickError_3 = v1.pickError

                if (if pickError_3 == nil then
                    MAX_IMAGE_ATTACHMENTS
                else
                    if pickError_3.addedCount == nil then
                        MAX_IMAGE_ATTACHMENTS
                    else
                        pickError_3.addedCount)
                    ~= 1 then
                    CHAT_ATTACHMENT_IMAGES_TRUNCATED_SINGULAR = {LocalizationStrings.CHAT_ATTACHMENT_IMAGES_TRUNCATED}
                    MAX_IMAGE_ATTACHMENTS_2 = chatConstants.MAX_IMAGE_ATTACHMENTS
                    pickError_4 = v1.pickError
                    CHAT_ATTACHMENT_IMAGES_TRUNCATED_SINGULAR.count = if pickError_4 == nil then
                        MAX_IMAGE_ATTACHMENTS_2
                    else
                        if pickError_4.addedCount == nil then
                            MAX_IMAGE_ATTACHMENTS_2
                        else
                            pickError_4.addedCount
                else
                    CHAT_ATTACHMENT_IMAGES_TRUNCATED_SINGULAR = LocalizationStrings.CHAT_ATTACHMENT_IMAGES_TRUNCATED_SINGULAR
                end
            end
        end

        v16.imagesTruncated = CHAT_ATTACHMENT_IMAGES_TRUNCATED_SINGULAR
        v4 = useLocalization(v16)
    end

    local function setCapturedImages(a1_2)
        -- Line: 403
        -- upvalues: a1 (val), FFlagBuildChatAttachPhotos (upval), images (val)
        -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), u13 (val)
        -- types: a1_2: table
        local v1

        if a1.onImagesChanged == nil then
            return
        end

        local v2 = {}

        if not FFlagBuildChatAttachPhotos then
            local v3
            v1 = nil
            local v4 = nil

            for i, j in a1_2, v1, v4 do
                v3 = nil

                for k, n in images do
                    if n.capture == j then
                        v3 = n
                        break
                    end
                end

                table.insert(
                    v2,
                    v3 or {capture = j}
                )
            end
        else
            local v5 = {}

            for m, i5 in a1_2 do
                v5[i5] = true
            end

            v1 = {}
            local v6 = nil
            local v7 = nil

            for i6, i7 in images, v6, v7 do
                if i7.capture == nil or v5[i7.capture] then
                    table.insert(v2, i7)
                end

                if i7.capture ~= nil then
                    v1[i7.capture] = true
                end
            end

            for i8, i9 in a1_2 do
                if not v1[i9] then
                    table.insert(
                        v2,
                        {capture = i9}
                    )
                end
            end
        end

        if FFlagBuildChatAttachmentTelemetry then
            a1.onImagesChanged(v2, u13)
            return
        end

        a1.onImagesChanged(v2)
    end

    local function openCaptureGallery()
        -- Line: 447
        -- upvalues: u261 (val), FFlagBuildChatAttachmentTelemetry (upval), u24 (val), u257 (val), u251 (val)
        -- upvalues: createGalleryCaptureSource (upval), unmounted (val)
        u261.current = true

        if not FFlagBuildChatAttachmentTelemetry then
            u251.current = createGalleryCaptureSource(
                nil,
                nil,
                {Enum.CaptureType.Screenshot}
            )
        else
            local v1 = u24.startCaptureGalleryPickTelemetry()
            u257.current = v1
            u251.current = createGalleryCaptureSource(
                nil,
                v1.onInitialLoad,
                {Enum.CaptureType.Screenshot}
            )
        end

        unmounted("open")
    end

    local v19 = if not FFlagBuildChatCapturesMaxImagesMessage then
        nil
    else
        function()
            -- Line: 462
            -- upvalues: u98 (val), openCaptureGallery (val), FFlagBuildChatAttachmentTelemetry (upval), u24 (val)
            -- upvalues: u106 (val)
            if u98 then
                openCaptureGallery()
                return
            end

            if FFlagBuildChatAttachmentTelemetry then
                u24.logCapturePickAtLimit()
            end

            u106.show()
        end

    local function requestCloseCaptureGallery() -- Line: 474; upvalues: unmounted (val)
        unmounted("closing")
    end

    local function confirmCaptureGallery(a1)
        -- Line: 478
        -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), u257 (val), countNewCaptures (upval), images (val)
        -- upvalues: setCapturedImages (val), unmounted (val)
        -- types: a1: table
        if FFlagBuildChatAttachmentTelemetry and u257.current ~= nil then
            u257.current.confirm((countNewCaptures(a1, images)))
        end

        setCapturedImages(a1)
        unmounted("closing")
    end

    local function handleCaptureGalleryClosed()
        -- Line: 486
        -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), u257 (val), u251 (val), unmounted (val)
        if FFlagBuildChatAttachmentTelemetry and u257.current ~= nil then
            local v1
            local current = u251.current
            local finish = u257.current.finish

            if current == nil then
                v1 = 0
            else
                v1 = 0

                for i, j in (current.getCaptures(false)) do
                    if j.CaptureType == Enum.CaptureType.Screenshot then
                        v1 = v1 + 1
                    end
                end
            end

            finish(v1)

            u257.current = nil
        end

        unmounted("unmounted")
    end

    local function removeImage(a1_2)
        -- Line: 497
        -- upvalues: a1 (val), FFlagBuildChatAttachmentTelemetry (upval), images (val), u24 (val)
        -- types: a1_2: number
        if a1.onImagesChanged == nil then
            return
        end

        if FFlagBuildChatAttachmentTelemetry and images[a1_2] ~= nil then
            u24.logImageRemoved(images[a1_2])
        end

        local v1 = table.clone(images)
        table.remove(v1, a1_2)
        a1.onImagesChanged(v1)
    end

    if not FFlagBuildChatAttachmentTelemetry then
        v5 = nil
    else
        local useMemo_2 = React.useMemo
        v6 = {a1.onAddPastedText, u13}
        v5 = useMemo_2(
            function() -- Line: 510; upvalues: a1 (val), u13 (val)
                local onAddPastedText = a1.onAddPastedText

                if onAddPastedText ~= nil then
                    return function(a1)
                        -- Line: 513
                        -- upvalues: onAddPastedText (val), u13 (upval)
                        -- types: a1: string
                        return onAddPastedText(a1, u13)
                    end
                end

                return nil
            end,
            v6
        )
    end

    local v20 = {}
    local v21 = nil

    for i, j in images, v21 do
        if j.capture ~= nil then
            table.insert(v20, j.capture)
        end
    end

    v6 = if not FFlagBuildChatAttachmentMenu then nil else {}

    if FFlagBuildChatAttachPhotos and v1.pick ~= nil then
        table.insert(
            v6,
            {
                id = "photos",
                text = v4.photos,
                icon = IconName.Image,
                onActivated = v1.pick,
            }
        )
    end

    if FFlagBuildChatAttachTextFiles and v8.pick ~= nil then
        table.insert(
            v6,
            {
                id = "files",
                text = v4.files,
                icon = IconName.Page,
                onActivated = v8.pick,
            }
        )
    end

    if FFlagBuildChatAttachmentMenu and v15 then
        table.insert(
            v6,
            {
                id = "captures",
                text = v4.captures,
                icon = IconName.FrameCamera,
                onActivated = if not FFlagBuildChatCapturesMaxImagesMessage then openCaptureGallery else v19,
            }
        )
    end

    if not v11 then
        v21 = nil
    else
        local onRemoveResourceAttachment_2
        local createElement = React.createElement
        local v22 = {
            LayoutOrder = 1,
            testId = "ChatActions.ResourceAttachments",
            attachments = resourceAttachments,
        }

        if not FFlagBuildChatAttachmentTelemetry then
            onRemoveResourceAttachment_2 = a1.onRemoveResourceAttachment
        else
            local onRemoveResourceAttachment = a1.onRemoveResourceAttachment
            onRemoveResourceAttachment_2 = if onRemoveResourceAttachment == nil then
                nil
            else
                function(a1)
                    -- Line: 213
                    -- upvalues: resourceAttachments (val), u24 (val), onRemoveResourceAttachment (val)
                    -- types: a1: number
                    local v1 = resourceAttachments[a1]

                    if v1 ~= nil then
                        u24.logResourceRemoved(v1)
                    end

                    onRemoveResourceAttachment(a1)
                end
        end

        v22.onRemove = onRemoveResourceAttachment_2
        v22.isRemovable = if not FFlagBuildLibraryAttachPhotosAndFiles then
            nil
        else
            a1.isResourceAttachmentRemovable
        v22.onActivateAttachment = a1.onActivateResourceAttachment
        v22.isSingleRow = if not FFlagBuildChatAttachmentsInComposer then nil else true
        v22.previewFrom = if not FFlagBuildChatAttachmentTelemetry then nil else "Composer"
        v21 = createElement(ChatResourceAttachmentList, v22)
    end

    local createElement_2 = React.createElement
    local v23 = {tag = "col gap-small size-full-0 auto-y", LayoutOrder = a1.LayoutOrder}
    local v24 = {
        PromptQueue = if not FFlagBuildExperiencePromptQueue or a1.promptQueue == nil then
            nil
        else
            React.createElement(
                PromptQueuePanel,
                {LayoutOrder = 0, promptQueue = a1.promptQueue}
            ),
    }

    if FFlagBuildChatCapturesMaxImagesMessage then
        v7 = if not FFlagBuildChatAttachTextFiles then
            nil
        else
            if v9.count == nil then
                nil
            else
                renderMaxAttachmentsSnackbar(v9.count, v4.maxFiles, v9.dismiss, "ChatActions.MaxFilesSnackbar")
    elseif not FFlagBuildChatAttachTextFiles or v8.maxMessageCount == nil then
        v7 = nil
    elseif not FFlagBuildChatAttachPhotos then
        local createElement_4 = React.createElement
        local Fragment = React.Fragment
        local v25 = {}
        local v26 = ("Shown%*"):format(v8.maxMessageCount)
        v25[v26] = (React.createElement(
            AutoDismissSnackbar,
            {
                testId = "ChatActions.MaxFilesSnackbar",
                title = v4.maxFiles,
                onClose = v8.dismissMaxMessage,
                autoDismissSeconds = FIntBuildChatMaxFilesSnackbarAutoDismissSeconds,
            }
        ))
        v7 = createElement_4(Fragment, nil, v25)
    else
        v7 = renderMaxAttachmentsSnackbar(v8.maxMessageCount, v4.maxFiles, v8.dismissMaxMessage, "ChatActions.MaxFilesSnackbar")
    end

    v24.MaxFilesSnackbar = v7
    v24.MaxImagesSnackbar = if not FFlagBuildChatCapturesMaxImagesMessage then
        if not FFlagBuildChatAttachPhotos then
            nil
        else
            if v1.maxMessageCount == nil then
                nil
            else
                renderMaxAttachmentsSnackbar(v1.maxMessageCount, v4.maxImages, v1.dismissMaxMessage, "ChatActions.MaxImagesSnackbar")
    else
        if u106.count == nil then
            nil
        else
            renderMaxAttachmentsSnackbar(u106.count, v4.maxImages, u106.dismiss, "ChatActions.MaxImagesSnackbar")

    if not FFlagBuildChatFilePickerErrorMessages or not FFlagBuildChatAttachTextFiles then
        v7 = nil
    else
        local pickFailed = v4.pickFailed
        local filesTruncated = v4.filesTruncated
        local pickError_5 = v8.pickError
        v7 = if pickError_5 ~= nil then
            renderMaxAttachmentsSnackbar(pickError_5.count, if pickError_5.reason ~= "Truncated" then pickFailed else filesTruncated, v8.dismissPickError, "ChatActions.FilesPickErrorSnackbar")
        else
            nil
    end

    v24.FilesPickErrorSnackbar = v7

    if not FFlagBuildChatFilePickerErrorMessages or not FFlagBuildChatAttachPhotos then
        v7 = nil
    else
        local pickFailed_2 = v4.pickFailed
        local imagesTruncated = v4.imagesTruncated
        local pickError_6 = v1.pickError
        v7 = if pickError_6 ~= nil then
            renderMaxAttachmentsSnackbar(pickError_6.count, if pickError_6.reason ~= "Truncated" then pickFailed_2 else imagesTruncated, v1.dismissPickError, "ChatActions.ImagesPickErrorSnackbar")
        else
            nil
    end

    v24.ImagesPickErrorSnackbar = v7
    v24.ResourceAttachments = if not FFlagBuildChatAttachmentsInComposer then v21 else nil
    v24.Images = if FFlagBuildChatAttachmentsInComposer or not v2 then
        nil
    else
        React.createElement(
            ChatImagePreviewList,
            {
                testId = "ChatActions.Images",
                LayoutOrder = if not v11 then 1 else 2,
                images = images,
                onRemove = removeImage,
                onRetry = a1.onRetryImage,
            }
        )
    local createElement_7 = React.createElement
    local v27 = {
        dictation = v14,
        LayoutOrder = if not v11 then if not v2 then 1 else 2 else if not v2 then 2 else 3,
    }
    v27.modelPicker = if not FFlagBuildExperienceModelPicker then nil else a1.modelPicker
    v27.text = a1.composerText
    v27.composerErrorText = a1.composerErrorText
    v27.onChanged = a1.onComposerChanged
    v27.placeholder = a1.placeholder
    v27.textBoxRef = a1.textBoxRef
    v27.isAssistantResponding = a1.isAssistantResponding
    v27.canStopAssistantResponse = a1.canStopAssistantResponse
    v27.canSendWhileResponding = a1.canSendWhileResponding
    v27.allowsTypingWhileResponding = a1.allowsTypingWhileResponding
    v27.images = images
    v27.isSendBlocked = a1.isSendBlocked
    v27.isFtuxSendGated = if not FFlagBuildExperienceFTUXChipSendGuidance then nil else a1.isFtuxSendGated
    v27.isReadOnly = a1.isReadOnly
    v27.tracksExternalText = a1.tracksExternalText
    v27.isAttachmentSupported = if not FFlagBuildChatAttachmentMenu then v15 else nil
    v27.onOpenCaptureGallery = if not FFlagBuildChatAttachmentMenu then
        if not v15 then nil else openCaptureGallery
    else
        nil
    v27.attachmentMenuItems = v6
    v27.attachmentTelemetry = if not FFlagBuildChatAttachmentTelemetry then nil else u24
    v27.attachmentRow = if not FFlagBuildChatAttachmentsInComposer then
        nil
    else
        if v11 then
            React.createElement(
                ChatComposerAttachmentRow,
                {
                    testId = "ChatActions.Attachments",
                    resourceList = v21,
                    images = images,
                    onRemoveImage = removeImage,
                    onRetryImage = a1.onRetryImage,
                }
            )
        else
            if not v2 then
                nil
            else
                React.createElement(
                    ChatComposerAttachmentRow,
                    {
                        testId = "ChatActions.Attachments",
                        resourceList = v21,
                        images = images,
                        onRemoveImage = removeImage,
                        onRetryImage = a1.onRetryImage,
                    }
                )
    v27.onTextPasted = if not FFlagBuildChatPasteAsAttachment then
        nil
    else
        if not a1.isAssistantResponding then
            if not FFlagBuildChatAttachmentTelemetry then a1.onAddPastedText else v5
        else
            if not FFlagBuildExperiencePromptQueue then
                nil
            else
                if a1.promptQueue == nil then
                    nil
                else
                    if not a1.promptQueue.queuesWhileResponding then
                        nil
                    else
                        if not FFlagBuildChatAttachmentTelemetry then a1.onAddPastedText else v5
    v27.hasSendableAttachments = if not FFlagBuildChatPasteAsAttachment then
        nil
    else
        if not FFlagBuildChatAttachTextFiles then
            pastedTextAttachment.hasPastedText(resourceAttachments)
        else
            chatTypes.hasEmbeddedResourceAttachment(resourceAttachments)
    v27.onSelectionActivated = if not FFlagBuildExperienceInGameShellComposer then
        nil
    else
        a1.onSelectionActivated
    v27.onCaptureActivated = if not FFlagBuildExperienceInGameShellComposer then
        nil
    else
        a1.onCaptureActivated
    v27.onSend = a1.onSend
    v27.onStop = a1.onStop
    v27.queuesWhileResponding = if not FFlagBuildExperiencePromptQueue then
        nil
    else
        if a1.promptQueue == nil then nil else a1.promptQueue.queuesWhileResponding
    v27.maxLines = a1.maxLines
    v27.isSingleLine = if not FFlagBuildExperienceSingleLineComposer then nil else a1.isSingleLine
    v27.composerDebug = a1.composerDebug
    v24.Composer = createElement_7(ChatComposer, v27)

    if not v12 then
        v7 = nil
    else
        local createElement_9 = React.createElement
        v27 = {
            LayoutOrder = v3 + (if not v13 then 1 else 2),
            promptChips = promptChips,
            isLoading = a1.isPromptChipsLoading,
            onActivated = a1.onPromptChipActivated,
        }
        v27.onExhausted = if FFlagBuildExperienceFTUXChipExhaustedTelemetry then
            a1.onPromptChipExhausted
        else
            if not FFlagBuildFTUXChipInfiniteScroll then nil else a1.onPromptChipExhausted
        v7 = createElement_9(PromptChipGroup, v27)
    end

    v24.PromptChips = v7
    v24.FtuxGuidance = if not v13 then
        nil
    else
        React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-caption-medium text-align-x-left content-muted",
                LayoutOrder = v3 + 1,
                Text = a1.ftuxGuidanceText,
            }
        )

    if unmounted_2 == "unmounted" or u251 == nil or u251.current == nil then
        v7 = nil
    else
        v7 = React.createElement(
            ChatCaptureGalleryContainer,
            {
                captureSource = u251.current,
                initialCaptures = v20,
                isOpen = unmounted_2 == "open",
                maxSelections = if not FFlagBuildChatAttachPhotos then
                    2
                else
                    (getRemainingImageAttachments(images)) + #v20,
                onClose = handleCaptureGalleryClosed,
                onConfirm = confirmCaptureGallery,
                shouldProgressivelyLoad = u261.current,
            }
        )
    end

    v24.Gallery = v7
    local v28 = createElement_2(View, v23, v24)

    if FFlagBuildChatAttachmentTelemetry and a1.getDictationTelemetryGranularity ~= nil then
        return (React.createElement(
            ChatSessionTelemetryGranularityContext.Provider,
            {value = a1.getDictationTelemetryGranularity},
            v28
        ))
    end

    return v28
end