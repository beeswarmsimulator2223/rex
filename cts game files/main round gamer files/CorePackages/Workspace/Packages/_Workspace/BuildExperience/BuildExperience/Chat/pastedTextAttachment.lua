-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.pastedTextAttachment
-- Decompile time: 1.40 ms

local HttpService = game:GetService("HttpService")
require(script.Parent.chatTypes)

return {
    create = function(a1) -- Line: 10; upvalues: HttpService (val); types: a1: string
        return {
            type = "resource",
            resource = {
                mimeType = "text/plain",
                uri = "pasted-text:" .. HttpService:GenerateGUID(false),
                text = a1,
            },
        }
    end,
    getPastedText = function(a1) -- Line: 21
        if a1.type == "resource" and string.sub(a1.resource.uri, 1, 12) == "pasted-text:" then
            return a1.resource.text
        end

        return nil
    end,
    getId = function(a1) -- Line: 29
        if a1.type == "resource" and string.sub(a1.resource.uri, 1, 12) == "pasted-text:" then
            return (string.sub(a1.resource.uri, 13))
        end

        return nil
    end,
    hasPastedText = function(a1) -- Line: 36; types: a1: table
        local v1 = nil
        local v2 = nil

        for i, j in a1, v1, v2 do
            if (if j.type ~= "resource" then
                nil
            else
                if string.sub(j.resource.uri, 1, 12) ~= "pasted-text:" then
                    nil
                else
                    j.resource.text)
                ~= nil then
                return true
            end
        end

        return false
    end,
}