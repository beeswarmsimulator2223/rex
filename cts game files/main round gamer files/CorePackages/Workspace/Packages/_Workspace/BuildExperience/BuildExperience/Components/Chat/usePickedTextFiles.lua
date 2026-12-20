-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.usePickedTextFiles
-- Decompile time: 2.20 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
require(BuildExperience.Chat.chatTypes)

local getRemainingResourceAttachments = require(BuildExperience.Chat.getRemainingResourceAttachments)
local getTextFilePickerExtensions = require(BuildExperience.FilePicker.getTextFilePickerExtensions)
local usePickFiles = require(script.Parent.usePickFiles)
local FFlagBuildChatPickAnyTextFileType = require(BuildExperience.Flags.FFlagBuildChatPickAnyTextFileType)
local FFlagBuildChatTextFilePickerExtraExtensions = require(BuildExperience.Flags.FFlagBuildChatTextFilePickerExtraExtensions)
local FFlagBuildChatCapturesMaxImagesMessage = require(BuildExperience.Flags.FFlagBuildChatCapturesMaxImagesMessage)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local u38 = {Source = "Files"}
u38.Extensions = if not FFlagBuildChatTextFilePickerExtraExtensions then
    {"txt", "md"}
else
    getTextFilePickerExtensions(game:GetService("UserInputService"):GetPlatform())
u38.MimeTypes = if not FFlagBuildChatPickAnyTextFileType then
    {"text/plain", "text/markdown"}
else
    {"text/*", "application/json", "application/xml", "application/x-yaml"}

return function(a1)
    -- Line: 38
    -- upvalues: usePickFiles (val), u38 (val), getRemainingResourceAttachments (val)
    -- upvalues: FFlagBuildChatCapturesMaxImagesMessage (val), FFlagBuildChatAttachmentTelemetry (val)
    -- types: a1: table
    return usePickFiles({
        pickerOptions = u38,
        remainingCount = getRemainingResourceAttachments(a1.resourceAttachments),
        onAddPickedFiles = a1.onAddPickedTextFiles,
        onPickAtLimit = if not FFlagBuildChatCapturesMaxImagesMessage then nil else a1.onPickAtLimit,
        onPickFinished = if not FFlagBuildChatAttachmentTelemetry then nil else a1.onPickFinished,
    })
end