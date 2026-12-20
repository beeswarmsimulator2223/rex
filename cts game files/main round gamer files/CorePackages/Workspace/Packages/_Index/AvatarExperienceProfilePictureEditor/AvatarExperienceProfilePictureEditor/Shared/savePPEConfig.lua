-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Shared.savePPEConfig
-- Decompile time: 1.81 ms

local Constants = require(script.Parent.Parent.Constants)

local function buildApplyConfig(a1) -- Line: 32; upvalues: Constants (val); types: a1: table
    local v1 = a1.emoteAssetId and tonumber(a1.emoteAssetId) or 0
    local v2 = {
        ThumbnailCustomizations = {
            {
                ThumbnailType = Enum.AvatarThumbnailCustomizationType.Closeup.Value,
                EmoteAssetId = v1,
                Camera = {
                    FieldOfViewDeg = a1.fieldOfViewDeg,
                    YRotDeg = a1.cameraYRotDeg,
                    DistanceScale = a1.cameraDistanceScale,
                },
            },
            {
                ThumbnailType = Enum.AvatarThumbnailCustomizationType.FullBody.Value,
                EmoteAssetId = v1,
                Camera = {
                    FieldOfViewDeg = a1.fieldOfViewDeg,
                    YRotDeg = a1.cameraYRotDeg,
                    DistanceScale = Constants.FullBodyDistanceScale,
                },
            },
        },
    }

    if a1.profileFrameAssetId ~= nil then
        v2.FrameAssetId = a1.profileFrameAssetId
    end

    return v2
end

local function applyProfileConfiguration(a1, a2) -- Line: 65; types: a1: userdata, a2: table
    local v1 = a1:NoPromptApplyProfileConfiguration(a2)

    while not v1 do
        a1.PromptApplyProfileConfigurationCompleted:Wait()

        v1 = a1:NoPromptApplyProfileConfiguration(a2)
    end

    return a1.PromptApplyProfileConfigurationCompleted:Wait() == Enum.AvatarPromptResult.Success
end

return {
    saveCloseupAndFullBody = function(a1) -- Line: 83; upvalues: buildApplyConfig (val), applyProfileConfiguration (val)
        local avatarEditorService = a1.avatarEditorService or game:GetService("AvatarEditorService")

        if not applyProfileConfiguration(avatarEditorService, (buildApplyConfig(a1))) then
            return {ok = false}
        end

        return {ok = true}
    end,
}