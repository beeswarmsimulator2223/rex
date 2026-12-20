-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatAttachmentTile.CaptureTile
-- Decompile time: 3.35 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)

require(BuildExperience.Chat.chatTypes)

local getChatImageContent = require(BuildExperience.Chat.getChatImageContent)
local getImageAttachmentStatus = require(BuildExperience.Chat.getImageAttachmentStatus)
local FFlagBuildChatAttachPhotos = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local FFlagBuildChatCompactMessageAttachments = require(BuildExperience.Flags.FFlagBuildChatCompactMessageAttachments)
local FFlagBuildChatPreviewImages = require(BuildExperience.Flags.FFlagBuildChatPreviewImages)
local ChatAttachmentTileStatus = require(script.Parent.ChatAttachmentTileStatus)
local ImageTile = require(script.Parent.ImageTile)
local u47 = {
    uploading = ChatAttachmentTileStatus.Loading,
    uploaded = ChatAttachmentTileStatus.Ready,
    failed = ChatAttachmentTileStatus.Error,
}

return function(a1)
    -- Line: 36
    -- upvalues: FFlagBuildChatAttachmentTelemetry (val), getImageAttachmentStatus (val), ChatAttachmentTileStatus (val)
    -- upvalues: u47 (val), FFlagBuildChatAttachPhotos (val), FFlagBuildChatCompactMessageAttachments (val)
    -- upvalues: getChatImageContent (val), React (val), ImageTile (val), FFlagBuildChatPreviewImages (val)
    -- types: a1: table
    local image = a1.image
    local Ready = if not FFlagBuildChatAttachmentTelemetry then
        if image.uploadStatus ~= nil then
            u47[image.uploadStatus]
        else
            ChatAttachmentTileStatus.Ready
    else
        getImageAttachmentStatus(image)

    if Ready == nil then
        error((("CaptureTile cannot show uploadStatus %*"):format(image.uploadStatus)))
    end

    local uri = if FFlagBuildChatAttachPhotos then
        getChatImageContent(image)
    else
        if not FFlagBuildChatCompactMessageAttachments then
            if typeof(image.capture) ~= "Object" then
                image.uri
            else
                Content.fromObject(image.capture)
        else
            getChatImageContent(image)

    if uri == nil then
        if not FFlagBuildChatAttachPhotos or Ready == ChatAttachmentTileStatus.Ready then
            error("CaptureTile needs a capture object or a uri")
        end
    end

    return React.createElement(
        ImageTile,
        {
            image = uri,
            imageAspectRatio = if not FFlagBuildChatAttachPhotos then nil else image.aspectRatio,
            status = Ready,
            onActivated = if not FFlagBuildChatPreviewImages then nil else a1.onActivated,
            onRetry = a1.onRetry,
            onRemove = a1.onRemove,
            LayoutOrder = a1.LayoutOrder,
            testId = a1.testId or "CaptureTile",
        }
    )
end