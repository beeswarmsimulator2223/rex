-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.getChatImageContent
-- Decompile time: 1.22 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
require(script.Parent.chatTypes)

local FFlagBuildChatAttachPhotos = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)

return function(a1) -- Line: 7; upvalues: FFlagBuildChatAttachPhotos (val)
    if typeof(a1.capture) == "Object" then
        return Content.fromObject(a1.capture)
    end

    if FFlagBuildChatAttachPhotos and a1.previewContent ~= nil then
        return a1.previewContent
    end

    if a1.uri == nil then
        if FFlagBuildChatAttachPhotos and a1.id ~= nil then
            return nil
        end

        error("A chat image needs a capture object or a uri")
    end

    return a1.uri
end