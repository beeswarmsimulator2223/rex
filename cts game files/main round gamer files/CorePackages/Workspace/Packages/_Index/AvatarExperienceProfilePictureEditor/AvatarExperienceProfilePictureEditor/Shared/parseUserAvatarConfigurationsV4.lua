-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Shared.parseUserAvatarConfigurationsV4
-- Decompile time: 1.26 ms

local parseCloseupCameraConfig = require(script.Parent.parseCloseupCameraConfig)
local parseProfileFrameAssetId = require(script.Parent.parseProfileFrameAssetId)

local function parseProfileFrameAssetIdFromV4(a1) -- Line: 11; upvalues: parseProfileFrameAssetId (val)
    if a1 == nil then
        return nil
    end

    local frameAsset = a1.frameAsset or a1.profileFrameAsset or a1

    if typeof(frameAsset) ~= "table" then
        return nil
    end

    local id = frameAsset.id or frameAsset.assetId or frameAsset.FrameAssetId

    if typeof(id) == "number" and id ~= 0 then
        return (tostring(id))
    end

    return parseProfileFrameAssetId({FrameAssetId = id})
end

return {
    parseProfileFrameAssetIdFromV4 = parseProfileFrameAssetIdFromV4,
    parseUserAvatarConfigurationsV4 = function(a1) -- Line: 32; upvalues: parseCloseupCameraConfig (val), parseProfileFrameAssetIdFromV4 (val)
        local avatarConfigurations = if typeof(a1) ~= "table" then nil else a1.avatarConfigurations
        return {
            closeupCameraConfig = parseCloseupCameraConfig({
                avatarThumbnailCustomizations = if not avatarConfigurations then nil else avatarConfigurations.thumbnailCustomizations,
            }),
            profileFrameAssetId = parseProfileFrameAssetIdFromV4(if not avatarConfigurations then nil else avatarConfigurations.profileFrame),
        }
    end,
}