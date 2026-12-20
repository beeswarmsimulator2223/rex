-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.usePickedImages
-- Decompile time: 3.15 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)

require(BuildExperience.Chat.chatTypes)

local getRemainingImageAttachments = require(BuildExperience.Chat.getRemainingImageAttachments)
local getPhotoAttachmentFlow = require(BuildExperience.FilePicker.getPhotoAttachmentFlow)
local isMacPlatform = require(BuildExperience.FilePicker.isMacPlatform)
local usePickFiles = require(script.Parent.usePickFiles)
local FFlagBuildChatPickMacPhotosFromFiles = require(BuildExperience.Flags.FFlagBuildChatPickMacPhotosFromFiles)
local FFlagBuildChatCapturesMaxImagesMessage = require(BuildExperience.Flags.FFlagBuildChatCapturesMaxImagesMessage)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local u42 = {Source = "Library", MediaTypes = {"Image"}}
local u45 = {
    Uncompressed = {Source = "Files", Extensions = {"png", "jpg", "jpeg"}, MimeTypes = {"image/png", "image/jpeg"}},
    Compressed = {
        Source = "Files",
        Extensions = {"png", "jpg", "jpeg", "webp"},
        MimeTypes = {"image/png", "image/jpeg", "image/webp"},
    },
}

local function getPickerOptions()
    -- Line: 40
    -- upvalues: getPhotoAttachmentFlow (val), isMacPlatform (val), u45 (val), u42 (val)
    local v1 = getPhotoAttachmentFlow()

    if v1 ~= nil and isMacPlatform() then
        return u45[v1]
    end

    return u42
end

return function(a1)
    -- Line: 55
    -- upvalues: React (val), getPhotoAttachmentFlow (val), FFlagBuildChatPickMacPhotosFromFiles (val)
    -- upvalues: getPickerOptions (val), u42 (val), usePickFiles (val), getRemainingImageAttachments (val)
    -- upvalues: FFlagBuildChatCapturesMaxImagesMessage (val), FFlagBuildChatAttachmentTelemetry (val)
    -- types: a1: table
    return usePickFiles({
        pickerOptions = if not FFlagBuildChatPickMacPhotosFromFiles then u42 else React.useMemo(
            getPickerOptions,
            {}
        ),
        remainingCount = getRemainingImageAttachments(a1.images),
        onAddPickedFiles = if not (React.useMemo(
            function() -- Line: 56; upvalues: getPhotoAttachmentFlow (upval)
                return getPhotoAttachmentFlow() ~= nil
            end,
            {}
        )) then
            nil
        else
            a1.onAddPickedImages,
        onPickAtLimit = if not FFlagBuildChatCapturesMaxImagesMessage then nil else a1.onPickAtLimit,
        onPickFinished = if not FFlagBuildChatAttachmentTelemetry then nil else a1.onPickFinished,
    })
end