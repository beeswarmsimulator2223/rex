-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.canPlatformEnableChat
-- Decompile time: 1.77 ms

local UserInputService = game:GetService("UserInputService")
local AvatarChatService = game:GetService("AvatarChatService")
local Parent = script:FindFirstAncestor("ExpChat").Parent
local SocialExperiments = require(Parent.SocialExperiments)
local FFlagTestDeviceForFAEUpsell = SocialExperiments.FFlagTestDeviceForFAEUpsell
local deviceMeetsRequirementsForFAE = SocialExperiments.deviceMeetsRequirementsForFAE
local FFlagAEGIS2UseGuacToShowFAEUpsell = require(Parent.SharedFlags).FFlagAEGIS2UseGuacToShowFAEUpsell
local u29 = nil

if FFlagAEGIS2UseGuacToShowFAEUpsell then
    u29 = require(Parent.UniversalAppPolicy)
end

return function()
    -- Line: 21
    -- upvalues: FFlagAEGIS2UseGuacToShowFAEUpsell (val), UserInputService (val), AvatarChatService (val)
    -- upvalues: FFlagTestDeviceForFAEUpsell (val), deviceMeetsRequirementsForFAE (val), u29 (ref)
    if FFlagAEGIS2UseGuacToShowFAEUpsell then
        local v1 = u29.getAppFeaturePolicies().getShowInExpFAEUpsell()

        if v1 then
            v1 = AvatarChatService:deviceMeetsRequirementsForFeature(Enum.DeviceFeatureType.InExperienceFAE)

            if v1 then
                if FFlagTestDeviceForFAEUpsell then
                    return (deviceMeetsRequirementsForFAE())
                end

                v1 = true
            end
        end

        return v1
    end

    local Platform = UserInputService:GetPlatform()

    if Platform ~= Enum.Platform.IOS
        and Platform ~= Enum.Platform.Android
        and Platform ~= Enum.Platform.Windows
        and Platform ~= Enum.Platform.OSX then
        return false
    end

    local v2 = AvatarChatService:deviceMeetsRequirementsForFeature(Enum.DeviceFeatureType.InExperienceFAE)

    if v2 then
        if FFlagTestDeviceForFAEUpsell then
            return (deviceMeetsRequirementsForFAE())
        end

        v2 = true
    end

    return v2
end