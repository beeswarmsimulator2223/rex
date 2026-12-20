-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Utils.editProfileImageHelpers
-- Decompile time: 1.73 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local FFlagEditProfileFramesEnabled = require(Parent.SharedFlags).FFlagEditProfileFramesEnabled
local Constants = require(AvatarExperienceProfilePictureEditor.Constants)
local Enums = require(AvatarExperienceProfilePictureEditor.Common.Enums)

local function toProfileFrameAssetId(a1) -- Line: 27; upvalues: Constants (val); types: a1: string?
    if a1 == nil then
        return nil
    end

    if a1 == Constants.ProfileFrameNoneId then
        return 0
    end

    return (tonumber(a1))
end

return {
    buildSavePayloadForActiveView = function(a1, a2) -- Line: 37; upvalues: Constants (val); types: a1: string, a2: table
        local v1, v2

        if a1 == "frames" then
            v1 = {emoteAssetId = a2.savedEmoteAssetId}
            local selectedFrameId = a2.selectedFrameId
            v1.profileFrameAssetId = if selectedFrameId ~= nil then
                if selectedFrameId ~= Constants.ProfileFrameNoneId then
                    tonumber(selectedFrameId)
                else
                    0
            else
                nil

            return v1
        end

        if a1 == "emotes" then
            return {emoteAssetId = a2.selectedEmoteId}
        end

        v1 = {emoteAssetId = a2.selectedEmoteId}

        if not a2.showFrames then
            v2 = nil
        else
            local selectedFrameId_2 = a2.selectedFrameId
            v2 = if selectedFrameId_2 ~= nil then
                if selectedFrameId_2 ~= Constants.ProfileFrameNoneId then
                    tonumber(selectedFrameId_2)
                else
                    0
            else
                nil
        end

        v1.profileFrameAssetId = v2

        return v1
    end,
    getInitialActiveView = function(a1) -- Line: 56; upvalues: FFlagEditProfileFramesEnabled (val), Enums (val)
        if FFlagEditProfileFramesEnabled and a1 == Enums.EditProfileImageMode.FramesOnly then
            return "frames"
        end

        if not FFlagEditProfileFramesEnabled then
            return "emotes"
        end

        return "combined"
    end,
    hasOnTitleBack = function(a1, a2) -- Line: 66; upvalues: Enums (val), FFlagEditProfileFramesEnabled (val); types: a1: string
        if a1 == "combined" then
            return false
        end

        if a1 == "frames" and a2 == Enums.EditProfileImageMode.FramesOnly then
            return false
        end

        if not FFlagEditProfileFramesEnabled then
            return false
        end

        return true
    end,
    resolvePostSaveAction = function(a1) -- Line: 79; types: a1: table
        if a1.framesFeatureEnabled and a1.hasOnTitleBack then
            return "returnToCombined"
        end

        if a1.hasOnSaveSuccess then
            return "exitWithSuccessCallback"
        end

        return "exit"
    end,
    resolveFooterCta = function(a1) -- Line: 93; types: a1: table
        if not a1.isFramesOnlyEntry and a1.isRecommendedEmoteSelected then
            return "purchaseEmote"
        end

        if a1.isEquipRestrictedFrameSelected then
            return "subscribePlus"
        end

        return "save"
    end,
}