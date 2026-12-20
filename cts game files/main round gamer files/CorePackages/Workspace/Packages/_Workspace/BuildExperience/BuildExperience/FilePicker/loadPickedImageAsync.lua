-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FilePicker.loadPickedImageAsync
-- Decompile time: 4.28 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
require(BuildExperience.Chat.chatTypes)

local FIntBuildChatPhotoMaxFileBytes = require(BuildExperience.Flags.FIntBuildChatPhotoMaxFileBytes)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local compressImageAsync = require(script.Parent.compressImageAsync)

require(script.Parent.getPhotoAttachmentFlow)

local u27 = {
    Uncompressed = {["image/png"] = true, ["image/jpeg"] = true},
    Compressed = {["image/png"] = true, ["image/jpeg"] = true, ["image/webp"] = true},
}

return function(a1, a2, a3)
    -- Line: 49
    -- upvalues: FIntBuildChatPhotoMaxFileBytes (val), FFlagBuildChatAttachmentTelemetry (val), u27 (val)
    -- upvalues: compressImageAsync (val)
    -- types: a1: userdata, a3: function?
    local success, err = pcall(function() -- Line: 54; upvalues: a1 (val), FIntBuildChatPhotoMaxFileBytes (upval)
        return a1:LoadAsync({MaxSizeBytes = FIntBuildChatPhotoMaxFileBytes})
    end)

    if not success then
        return {status = "LoadFailed"}
    end

    local File = err.File

    if err.Status == "Success" and File ~= nil then
        local v1
        local v2 = if not FFlagBuildChatAttachmentTelemetry then nil else {sizeBytes = File:GetSizeBytes()}
        local MimeType = File:GetMimeType()

        if not u27[a2][MimeType] then
            File:Destroy()

            if FFlagBuildChatAttachmentTelemetry then
                return {status = "NotSupported"}, v2
            end

            return {status = "NotSupported"}
        end

        if a2 ~= "Compressed" then
            local success_2, err_2 = pcall(function() -- Line: 94; upvalues: File (val)
                return File:CreateDataModelContentAsync()
            end)
            File:Destroy()

            if not success_2 then
                if FFlagBuildChatAttachmentTelemetry then
                    return {status = "LoadFailed"}, v2
                end

                return {status = "LoadFailed"}
            end

            if FFlagBuildChatAttachmentTelemetry then
                return {status = "Success", content = err_2, mimeType = MimeType}, v2
            end

            return {status = "Success", content = err_2, mimeType = MimeType}
        end

        if FFlagBuildChatAttachmentTelemetry and v2 ~= nil then
            if a3 ~= nil then
                a3()
            end

            v1 = os.clock()
            local v3, v4 = compressImageAsync(File)
            v2.compressSeconds = os.clock() - v1
            v2.encoding = v4

            File:Destroy()

            return v3, v2
        end

        v1 = compressImageAsync(File)
        File:Destroy()

        return v1
    end

    return {status = if err.Status ~= "TooLarge" then "LoadFailed" else "TooLarge"}
end