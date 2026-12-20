-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.isCameraOnlyUser
-- Decompile time: 3.22 ms

local AvatarChatService = game:GetService("AvatarChatService")
local CoreGui = game:GetService("CoreGui")
local VideoCaptureService = game:GetService("VideoCaptureService")
local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local GetFFlagAvatarChatServiceEnabled = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagAvatarChatServiceEnabled
local getFFlagUseCameraDevicesListener = require(RobloxGui.Modules.Flags.getFFlagUseCameraDevicesListener)
local cameraDevicesHelper = require(RobloxGui.Modules.Settings.cameraDevicesHelper)

return function()
    -- Line: 14
    -- upvalues: GetFFlagAvatarChatServiceEnabled (val), AvatarChatService (val), getFFlagUseCameraDevicesListener (val)
    -- upvalues: cameraDevicesHelper (val), VideoCaptureService (val), Cryo (val)
    if not GetFFlagAvatarChatServiceEnabled() then
        return false
    end

    local success, err = pcall(AvatarChatService.GetClientFeaturesAsync, AvatarChatService)

    if not success then
        warn("Unable to get Client Features from AvatarChatService")
        return false
    end

    local v1 = AvatarChatService:IsEnabled(err, Enum.AvatarChatServiceFeature.PlaceVideo)
    local v2 = AvatarChatService:IsEnabled(err, Enum.AvatarChatServiceFeature.UserVideo)
    local v3 = AvatarChatService:IsEnabled(err, Enum.AvatarChatServiceFeature.UserVideoEligible)
    local v4 = AvatarChatService:IsEnabled(err, Enum.AvatarChatServiceFeature.PlaceAudio)
    local v5 = AvatarChatService:IsEnabled(err, Enum.AvatarChatServiceFeature.UserAudio)
    local v6 = AvatarChatService:IsEnabled(err, Enum.AvatarChatServiceFeature.UserAudioEligible)

    if Cryo.isEmpty(if not getFFlagUseCameraDevicesListener() then VideoCaptureService:GetCameraDevices() else cameraDevicesHelper.GetDevices())
        or not v1 then
        return false
    end

    if v4 and v5 and v6 then
        return false
    end

    if v2 and v3 then
        return true
    end

    return false
end