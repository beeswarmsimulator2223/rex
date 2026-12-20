-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryTypes
-- Decompile time: 1.95 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
require(BuildExperience.Stores.BuildLibrary.createBuildLibraryStore)
require(BuildExperience.Chat.chatTypes)

local clientDataModelCollector = require(BuildExperience.Chat.clientDataModelCollector)

return {
    toResourceUri = function(a1) -- Line: 66; types: a1: string
        return "rbx-dm:" .. a1
    end,
    isResourceUri = function(a1) -- Line: 70; types: a1: string
        return string.sub(a1, 1, 7) == "rbx-dm:"
    end,
    toResourceAttachment = function(a1) -- Line: 74
        return {
            type = "resource_link",
            mimeType = "datamodel.instance/v1",
            name = a1.displayName,
            uri = "rbx-dm:" .. a1.path,
        }
    end,
    toChatResource = function(a1) -- Line: 30; upvalues: clientDataModelCollector (val)
        local v1 = {}
        local path = if a1.instance == nil then
            a1.path
        else
            clientDataModelCollector.getInstancePath(a1.instance)
        v1.path = path
        v1.displayName = a1.displayName
        v1.className = a1.className

        return v1
    end,
}