-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Utils.saveEditProfileImage
-- Decompile time: 1.15 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local ProfileRefreshSignal = require(Parent.ProfilePlatformCommon).Signals.ProfileRefreshSignal
local userAvatarConfigurationsCache = require(AvatarExperienceProfilePictureEditor.Api.userAvatarConfigurationsCache)
local saveCloseupAndFullBody = require(AvatarExperienceProfilePictureEditor.Shared.savePPEConfig).saveCloseupAndFullBody

return function(a1)
    -- Line: 25
    -- upvalues: saveCloseupAndFullBody (val), userAvatarConfigurationsCache (val), ProfileRefreshSignal (val)
    -- types: a1: table
    local success, err = pcall(function() -- Line: 26; upvalues: saveCloseupAndFullBody (upval), a1 (val)
        return saveCloseupAndFullBody({
            emoteAssetId = a1.emoteAssetId,
            cameraDistanceScale = a1.cameraDistanceScale,
            cameraYRotDeg = a1.cameraYRotDeg,
            fieldOfViewDeg = a1.fieldOfViewDeg,
            profileFrameAssetId = a1.profileFrameAssetId,
        })
    end)

    if success and err.ok then
        if a1.localUserId then
            userAvatarConfigurationsCache.invalidate(a1.localUserId)
        end

        ProfileRefreshSignal.notifyProfileRefresh()

        return true
    end

    return false
end