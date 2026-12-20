-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.pickedTextFileAttachment
-- Decompile time: 4.04 ms

local HttpService = game:GetService("HttpService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")

require(script.Parent.chatTypes)

local isUnknownMimeType = require(BuildExperience.FilePicker.isUnknownMimeType)
require(BuildExperience.FilePicker.readTextFileAsync)

local u23 = {NotText = "NotSupported", Empty = "NotSupported", TooLarge = "TooLarge"}

local function createUri(a1) -- Line: 27; upvalues: HttpService (val); types: a1: string
    return (("picked-file:%*/%*"):format(HttpService:GenerateGUID(false), a1))
end

return {
    create = function(a1, a2, a3) -- Line: 31; upvalues: HttpService (val); types: a1: string, a2: string, a3: string
        return {
            type = "resource",
            resource = {
                uri = ("picked-file:%*/%*"):format(HttpService:GenerateGUID(false), a1),
                text = a2,
                mimeType = a3,
            },
        }
    end,
    createLoading = function(a1) -- Line: 44; upvalues: HttpService (val); types: a1: string
        return {
            type = "resource",
            loadStatus = "Loading",
            resource = {text = "", uri = ("picked-file:%*/%*"):format(HttpService:GenerateGUID(false), a1)},
        }
    end,
    settle = function(a1, a2, a3) -- Line: 56; upvalues: u23 (val), isUnknownMimeType (val); types: a3: string
        if a2.status ~= "Success" then
            return {
                type = "resource",
                loadStatus = "Error",
                resource = a1.resource,
                loadError = u23[a2.status] or "LoadFailed",
            }
        end

        return {
            type = "resource",
            resource = {
                uri = a1.resource.uri,
                text = a2.text,
                mimeType = if not isUnknownMimeType(a3) then a3 else "text/plain",
            },
        }
    end,
    getFileName = function(a1) -- Line: 80
        if a1.type == "resource" and string.sub(a1.resource.uri, 1, 12) == "picked-file:" then
            return string.match(a1.resource.uri, "^[^/]*/(.+)$")
        end

        return nil
    end,
    getId = function(a1) -- Line: 88
        if a1.type == "resource" and string.sub(a1.resource.uri, 1, 12) == "picked-file:" then
            return string.match(a1.resource.uri, "^[^/]*", 13)
        end

        return nil
    end,
}