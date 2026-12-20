-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.getResourceAttachmentKind
-- Decompile time: 1.75 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
require(script.Parent.chatTypes)

local LibraryTypes = require(BuildExperience.Components.Library.LibraryTypes)
local pastedTextAttachment = require(script.Parent.pastedTextAttachment)
local pickedTextFileAttachment = require(script.Parent.pickedTextFileAttachment)
local u25 = {"/developer-products/", "/game-passes/", "/experience-subscriptions/"}

local function isProductUri(a1) -- Line: 11; upvalues: u25 (val); types: a1: string
    for i, j in u25 do
        if string.find(a1, j, 1, true) ~= nil then
            return true
        end
    end

    return false
end

return function(a1)
    -- Line: 20
    -- upvalues: LibraryTypes (val), isProductUri (val), pastedTextAttachment (val), pickedTextFileAttachment (val)
    if a1.type == "resource_link" then
        if LibraryTypes.isResourceUri(a1.uri) then
            return "Object"
        end

        if isProductUri(a1.uri) then
            return "MonetizationProduct"
        end

        return "Other"
    end

    if pastedTextAttachment.getPastedText(a1) ~= nil then
        return "PastedText"
    end

    if pickedTextFileAttachment.getFileName(a1) ~= nil then
        return "File"
    end

    return "Other"
end