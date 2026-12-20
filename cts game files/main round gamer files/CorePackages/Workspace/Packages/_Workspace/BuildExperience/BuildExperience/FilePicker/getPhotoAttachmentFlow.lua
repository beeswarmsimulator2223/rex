-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FilePicker.getPhotoAttachmentFlow
-- Decompile time: 0.85 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FFlagBuildChatCompressPhotos = require(BuildExperience.Flags.FFlagBuildChatCompressPhotos)
local PhotoEngineFeatures = require(script.Parent.PhotoEngineFeatures)

return function() -- Line: 10; upvalues: PhotoEngineFeatures (val), FFlagBuildChatCompressPhotos (val)
    if not PhotoEngineFeatures.isReadImageContentSupported() then
        return nil
    end

    if FFlagBuildChatCompressPhotos and PhotoEngineFeatures.isCompressionSupported() then
        return "Compressed"
    end

    if PhotoEngineFeatures.isLoadedFileContentSupported() then
        return "Uncompressed"
    end

    return nil
end