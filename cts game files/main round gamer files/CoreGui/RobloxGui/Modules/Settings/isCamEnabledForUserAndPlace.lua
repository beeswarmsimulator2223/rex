-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.isCamEnabledForUserAndPlace
-- Decompile time: 7.12 ms

local AvatarChatService = game:GetService("AvatarChatService")
local AppStorageService = game:GetService("AppStorageService")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local VideoCaptureService = game:GetService("VideoCaptureService")
local Cryo = require(CorePackages.Packages.Cryo)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local IXPService = game:GetService("IXPService")
local MemStorageService = game:GetService("MemStorageService")
local GetFFlagAvatarChatServiceEnabled = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagAvatarChatServiceEnabled
local getFFlagUseCameraDevicesListener = require(RobloxGui.Modules.Flags.getFFlagUseCameraDevicesListener)
local cameraDevicesHelper = require(RobloxGui.Modules.Settings.cameraDevicesHelper)
local TrackerMenu = require(RobloxGui.Modules.Tracker.TrackerMenu)
local TrackerPromptType = require(RobloxGui.Modules.Tracker.TrackerPromptType)
local u74 = game:DefineFastFlag("DisableCameraOnLowSpecDevices2", false)
local u80 = game:DefineFastString("DisableCameraOnLowSpecDevicesIXPLayer", "AvatarChat.DisableOnLowSpecAndroid")
local u86 = game:DefineFastString("DisableCameraOnLowSpecDevicesIXPField", "DisableOnAndroid")
local u92 = game:DefineFastFlag("OnlyShowToastOnce2", false)
local u98 = game:DefineFastFlag("DebugAlwaysShowDisableCameraToast", false)
local u104 = game:DefineFastFlag("OnlyShowToastOnceInLifetime2", false)
local EngineFeature = game:GetEngineFeature("DisableCameraToastShownStorageKey")

local function ShouldCheckDeviceSpecs() -- Line: 28; upvalues: u74 (val), IXPService (val), u80 (val), u86 (val)
    if not u74 then
        return false
    end

    local success, err = pcall(function() -- Line: 31; upvalues: IXPService (upval), u80 (upval)
        return IXPService:GetUserLayerVariables(u80)
    end)

    if success and err and err[u86] ~= nil then
        IXPService:LogUserLayerExposure(u80)
        return err[u86]
    end

    return false
end

return function()
    -- Line: 46
    -- upvalues: GetFFlagAvatarChatServiceEnabled (val), AvatarChatService (val), u74 (val)
    -- upvalues: ShouldCheckDeviceSpecs (val), u104 (val), EngineFeature (val), AppStorageService (val), u98 (val)
    -- upvalues: TrackerMenu (val), TrackerPromptType (val), u92 (val), MemStorageService (val)
    -- upvalues: getFFlagUseCameraDevicesListener (val), cameraDevicesHelper (val), VideoCaptureService (val)
    -- upvalues: Cryo (val)
    if GetFFlagAvatarChatServiceEnabled() and not _G.__TESTEZ_RUNNING_TEST__ then
        local success, err = pcall(AvatarChatService.GetClientFeaturesAsync, AvatarChatService)

        if not success then
            warn("Unable to get Client Features from AvatarChatService")
            return false
        end

        local v1 = AvatarChatService:IsEnabled(err, Enum.AvatarChatServiceFeature.PlaceVideo)
        local v2 = AvatarChatService:IsEnabled(err, Enum.AvatarChatServiceFeature.UserVideo)
        local v3 = AvatarChatService:IsEnabled(err, Enum.AvatarChatServiceFeature.UserVideoEligible)

        if u74
            and v1
            and v2
            and v3
            and not AvatarChatService:deviceMeetsRequirementsForFeature(Enum.DeviceFeatureType.DeviceCapture)
            and ShouldCheckDeviceSpecs() then
            if not u104 then
                if not u92 then
                    TrackerMenu:showPrompt(TrackerPromptType.CameraUnavailable)
                elseif not (MemStorageService:GetItem("DisableCameraToastShown") == "true") or u98 then
                    TrackerMenu:showPrompt(TrackerPromptType.CameraUnavailable)
                    MemStorageService:SetItem("DisableCameraToastShown", "true")
                end
            elseif EngineFeature then
                local success_2, err_2 = pcall(function() -- Line: 68; upvalues: AppStorageService (upval)
                    return AppStorageService:GetItem("DisableCameraToastShown")
                end)

                if not success_2 or not (err_2 == "true") or u98 then
                    TrackerMenu:showPrompt(TrackerPromptType.CameraUnavailable)

                    pcall(function() -- Line: 77; upvalues: AppStorageService (upval)
                        AppStorageService:SetItem("DisableCameraToastShown", "true")
                        AppStorageService:Flush()
                    end)
                end
            elseif not u92 then
                TrackerMenu:showPrompt(TrackerPromptType.CameraUnavailable)
            elseif not (MemStorageService:GetItem("DisableCameraToastShown") == "true") or u98 then
                TrackerMenu:showPrompt(TrackerPromptType.CameraUnavailable)
                MemStorageService:SetItem("DisableCameraToastShown", "true")
            end

            return false
        end

        local v4 = not Cryo.isEmpty(if not getFFlagUseCameraDevicesListener() then VideoCaptureService:GetCameraDevices() else cameraDevicesHelper.GetDevices())

        return v1 and v3 and v2 and v4
    end

    return false
end