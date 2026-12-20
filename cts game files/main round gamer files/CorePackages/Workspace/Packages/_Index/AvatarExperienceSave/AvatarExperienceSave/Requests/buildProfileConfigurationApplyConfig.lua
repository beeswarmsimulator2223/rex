-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSave.AvatarExperienceSave.Requests.buildProfileConfigurationApplyConfig
-- Decompile time: 0.37 ms

return function(a1) -- Line: 10
    if a1.BackgroundAssetId == nil and a1.FrameAssetId == nil then
        error("ProfileConfiguration apply config must include BackgroundAssetId or FrameAssetId")
    end

    local v1 = {}

    if a1.BackgroundAssetId ~= nil then
        v1.BackgroundAssetId = a1.BackgroundAssetId
    end

    if a1.FrameAssetId ~= nil then
        v1.FrameAssetId = a1.FrameAssetId
    end

    return v1
end