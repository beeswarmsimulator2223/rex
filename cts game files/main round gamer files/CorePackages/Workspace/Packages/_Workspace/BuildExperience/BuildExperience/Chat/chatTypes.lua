-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.chatTypes
-- Decompile time: 3.06 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(Parent.DataHydration.CreatorAgentChat)
require(Parent.Signals)

local FFlagBuildChatAttachTextFiles = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)

return {
    PENDING_USER_MESSAGE_ID_SUFFIX = ":pending",
    getResourceAttachmentUri = function(a1) -- Line: 287; types: a1: table
        if a1.type == "resource_link" then
            return a1.uri
        end

        return a1.resource.uri
    end,
    hasEmbeddedResourceAttachment = function(a1) -- Line: 293; upvalues: FFlagBuildChatAttachTextFiles (val); types: a1: table
        for i, j in a1 do
            if j.type == "resource" then
                if FFlagBuildChatAttachTextFiles and j.loadStatus ~= nil then
                    continue
                end

                return true
            end
        end

        return false
    end,
    hasPendingResourceAttachment = function(a1) -- Line: 303; types: a1: table
        for i, j in a1 do
            if j.type == "resource" and j.loadStatus ~= nil then
                return true
            end
        end

        return false
    end,
    isRetryablePickedImageError = function(a1) -- Line: 283; types: a1: string
        local v1 = true

        if a1 ~= "UploadFailed" then
            v1 = a1 == "ModerationTimedOut"
        end

        return v1
    end,
    makeAssistantTurnAnchorKey = function(a1, a2) -- Line: 444; types: a1: string?, a2: number?
        if a2 ~= nil then
            return (("turn:%*:sequence:%*"):format(a1 or "project", a2))
        end

        return nil
    end,
}