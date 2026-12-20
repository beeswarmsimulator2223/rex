-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.useAttachmentLoadErrorText
-- Decompile time: 1.98 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Responsive = require(Parent.Responsive)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(script.Parent.chatTypes)

local FFlagBuildChatAttachPhotos = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FIntBuildChatTextAttachmentMaxUtf16CodeUnits = require(BuildExperience.Flags.FIntBuildChatTextAttachmentMaxUtf16CodeUnits)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local useLocalizedFileSize = require(BuildExperience.utils.useLocalizedFileSize)
local u34 = {
    NotSupported = LocalizationStrings.CHAT_ATTACHMENT_FILE_TYPES_NOT_SUPPORTED,
    TooLarge = LocalizationStrings.CHAT_ATTACHMENT_FILES_EXCEED_SIZE_LIMIT,
    LoadFailed = LocalizationStrings.CHAT_ATTACHMENTS_LOAD_FAILED,
    UploadFailed = LocalizationStrings.CHAT_IMAGE_UPLOAD_FAILED_CLICK_RETRY,
    ModerationTimedOut = LocalizationStrings.CHAT_IMAGE_UPLOAD_FAILED_CLICK_RETRY,
    Rejected = LocalizationStrings.CHAT_IMAGE_MOD_REJECTED,
}
local u41 = {
    UploadFailed = LocalizationStrings.CHAT_IMAGE_UPLOAD_FAILED_TAP_RETRY,
    ModerationTimedOut = LocalizationStrings.CHAT_IMAGE_UPLOAD_FAILED_TAP_RETRY,
}

return function(a1, a2)
    -- Line: 33
    -- upvalues: FFlagBuildChatAttachPhotos (val), Responsive (val), u41 (val), u34 (val), useLocalizedFileSize (val)
    -- upvalues: FIntBuildChatTextAttachmentMaxUtf16CodeUnits (val), useLocalization (val)
    -- types: a2: number?
    local v1 = if not FFlagBuildChatAttachPhotos then
        nil
    else
        Responsive.usePreferredInput() == Responsive.Input.Touch
    local v2 = if a1 == nil then
        nil
    else
        (if not FFlagBuildChatAttachPhotos then nil else if not v1 then nil else u41[a1])
            or u34[a1]
    local v3 = useLocalizedFileSize(if not FFlagBuildChatAttachPhotos then FIntBuildChatTextAttachmentMaxUtf16CodeUnits else if a2 == nil then FIntBuildChatTextAttachmentMaxUtf16CodeUnits else a2)

    return useLocalization({errorText = if v2 == nil then nil else {v2, size = v3}}).errorText
end