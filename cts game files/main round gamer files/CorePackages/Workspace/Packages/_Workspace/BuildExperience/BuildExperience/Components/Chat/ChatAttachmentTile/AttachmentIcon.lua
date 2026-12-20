-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatAttachmentTile.AttachmentIcon
-- Decompile time: 2.81 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)

require(BuildExperience.Chat.chatTypes)

local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local LibraryTypes = require(BuildExperience.Components.Library.LibraryTypes)
local pastedTextAttachment = require(BuildExperience.Chat.pastedTextAttachment)
local pickedTextFileAttachment = require(BuildExperience.Chat.pickedTextFileAttachment)
local getResourceAttachmentKind = require(BuildExperience.Chat.getResourceAttachmentKind)
local IconName = Foundation.Enums.IconName
local ClipboardPencil = IconName.ClipboardPencil
local TextTSerif = IconName.TextTSerif
local u38 = {"/developer-products/", "/game-passes/", "/experience-subscriptions/"}

local function isProductUri(a1) -- Line: 21; upvalues: u38 (val); types: a1: string
    for i, j in u38 do
        if string.find(a1, j, 1, true) ~= nil then
            return true
        end
    end

    return false
end

return {
    PastedText = ClipboardPencil,
    TextFile = TextTSerif,
    fromResourceAttachment = function(a1)
        -- Line: 30
        -- upvalues: FFlagBuildChatAttachmentTelemetry (val), getResourceAttachmentKind (val), IconName (val)
        -- upvalues: ClipboardPencil (val), TextTSerif (val), LibraryTypes (val), isProductUri (val)
        -- upvalues: pastedTextAttachment (val), pickedTextFileAttachment (val)
        if FFlagBuildChatAttachmentTelemetry then
            local v1 = getResourceAttachmentKind(a1)

            if v1 == "Object" then
                return IconName.Cube
            end

            if v1 == "MonetizationProduct" then
                return IconName.Robux
            end

            if v1 == "PastedText" then
                return ClipboardPencil
            end

            if v1 == "File" then
                return TextTSerif
            end

            return IconName.ChainLink
        end

        if a1.type == "resource_link" then
            if LibraryTypes.isResourceUri(a1.uri) then
                return IconName.Cube
            end

            if isProductUri(a1.uri) then
                return IconName.Robux
            end

            return IconName.ChainLink
        end

        if pastedTextAttachment.getPastedText(a1) ~= nil then
            return ClipboardPencil
        end

        if pickedTextFileAttachment.getFileName(a1) ~= nil then
            return TextTSerif
        end

        return IconName.ChainLink
    end,
}