-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfieView.Utils.FaceChatUtils
-- Decompile time: 3.22 ms

local AvatarChatService = game:GetService("AvatarChatService")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local getCamMicPermissions = require(RobloxGui.Modules.Settings.getCamMicPermissions)
local CorePackages = game:GetService("CorePackages")
local default = require(CorePackages.Workspace.Packages.PermissionsProtocol).PermissionsProtocol.default
local GetFFlagAvatarChatServiceEnabled = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagAvatarChatServiceEnabled
local u42 = game:DefineFastFlag("DisableCameraOnSelfieViewForLowspecDevices", false)

local function u49() -- Line: 14
    return true
end

if u42 then
    u49 = require(RobloxGui.Modules.Settings.isCamEnabledForUserAndPlace)
end

local FaceAnimatorService = game:GetService("FaceAnimatorService")
local u55 = nil

local function u56()
    -- Line: 34
    -- upvalues: u55 (ref), GetFFlagAvatarChatServiceEnabled (val), AvatarChatService (val), u42 (val), u49 (ref)
    if u55 ~= nil then
        return u55
    end

    if GetFFlagAvatarChatServiceEnabled() and not _G.__TESTEZ_RUNNING_TEST__ then
        local success, err = pcall(AvatarChatService.GetClientFeaturesAsync, AvatarChatService)

        if not success then
            warn("Unable to get Client Features from AvatarChatService")
            return {
                placeCamEnabled = false,
                placeMicEnabled = false,
                userCamEnabled = false,
                userCamEligible = false,
                userMicEnabled = false,
                userMicEligible = false,
            }
        end

        local v1 = {
            placeMicEnabled = AvatarChatService:IsEnabled(err, Enum.AvatarChatServiceFeature.PlaceAudio),
            userMicEnabled = AvatarChatService:IsEnabled(err, Enum.AvatarChatServiceFeature.UserAudio),
            userMicEligible = AvatarChatService:IsEnabled(err, Enum.AvatarChatServiceFeature.UserAudioEligible),
            placeCamEnabled = AvatarChatService:IsEnabled(err, Enum.AvatarChatServiceFeature.PlaceVideo),
            userCamEnabled = AvatarChatService:IsEnabled(err, Enum.AvatarChatServiceFeature.UserVideo),
            userCamEligible = AvatarChatService:IsEnabled(err, Enum.AvatarChatServiceFeature.UserVideoEligible),
        }

        if u42
            and v1.placeCamEnabled
            and v1.userCamEligible
            and v1.userCamEnabled
            and not u49() then
            v1.userCamEnabled = false
        end

        u55 = v1

        return v1
    end

    return {
        placeCamEnabled = false,
        placeMicEnabled = false,
        userCamEnabled = false,
        userCamEligible = false,
        userMicEnabled = false,
        userMicEligible = false,
    }
end

local function getTrackerMode() -- Line: 101; upvalues: FaceAnimatorService (val)
    if FaceAnimatorService.AudioAnimationEnabled and not FaceAnimatorService.VideoAnimationEnabled then
        return Enum.TrackerMode.Audio
    end

    if not FaceAnimatorService.AudioAnimationEnabled
        and FaceAnimatorService.VideoAnimationEnabled
        and FaceAnimatorService:IsStarted() then
        return Enum.TrackerMode.Video
    end

    if FaceAnimatorService.AudioAnimationEnabled
        and FaceAnimatorService.VideoAnimationEnabled
        and FaceAnimatorService:IsStarted() then
        return Enum.TrackerMode.AudioVideo
    end

    return Enum.TrackerMode.None
end

return {
    getPermissions = u56,
    toggleVideoAnimation = function()
        -- Line: 87
        -- upvalues: FaceAnimatorService (val), u42 (val), u56 (val), getCamMicPermissions (val), default (val)
        local v1 = {default.Permissions.CAMERA_ACCESS}
        getCamMicPermissions(
            function() -- Line: 88; upvalues: FaceAnimatorService (upval), u42 (upval), u56 (upval)
                if FaceAnimatorService and FaceAnimatorService:IsStarted() then
                    if not u42 or u56().userCamEnabled then
                        FaceAnimatorService.VideoAnimationEnabled = not FaceAnimatorService.VideoAnimationEnabled
                    end
                end
            end,
            v1
        )
    end,
    getTrackerMode = getTrackerMode,
    isCameraOn = function() -- Line: 121; upvalues: getTrackerMode (val)
        local v1 = getTrackerMode()
        local v2 = true

        if v1 ~= Enum.TrackerMode.AudioVideo then
            v2 = v1 == Enum.TrackerMode.Video
        end

        return v2
    end,
}