-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.pickedImageAttachment
-- Decompile time: 1.24 ms

local HttpService = game:GetService("HttpService")
local chatTypes = require(script.Parent.chatTypes)

return {
    createLoading = function() -- Line: 10; upvalues: HttpService (val)
        local v1 = HttpService:GenerateGUID(false)
        return {uploadStatus = "uploading", id = v1}, v1
    end,
    withPreview = function(a1, a2, a3) -- Line: 19; types: a2: userdata, a3: number?
        return {uploadStatus = "uploading", id = a1.id, previewContent = a2, aspectRatio = a3}
    end,
    approve = function(a1, a2) -- Line: 29; types: a2: string
        return {
            uploadStatus = "uploaded",
            id = a1.id,
            uri = ("rbxassetid://%*"):format(a2),
            previewContent = a1.previewContent,
            aspectRatio = a1.aspectRatio,
        }
    end,
    fail = function(a1, a2) -- Line: 39
        return {
            uploadStatus = "failed",
            id = a1.id,
            previewContent = a1.previewContent,
            aspectRatio = a1.aspectRatio,
            loadError = a2,
        }
    end,
    canRetry = function(a1) -- Line: 49; upvalues: chatTypes (val)
        local loadError = a1.loadError
        local v1 = false

        if a1.uploadStatus == "failed" then
            v1 = false

            if loadError ~= nil then
                v1 = chatTypes.isRetryablePickedImageError(loadError)
            end
        end

        return v1
    end,
    retry = function(a1) -- Line: 55
        return {
            uploadStatus = "uploading",
            id = a1.id,
            previewContent = a1.previewContent,
            aspectRatio = a1.aspectRatio,
        }
    end,
}