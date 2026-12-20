-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Utils.getProfileFrameAmpAccess
-- Decompile time: 0.96 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local AmpApiProvider = require(Parent.AmpUpsell).AmpApiProvider
local AccessResponseEnum = require(Parent.AmpUpsell).AmpEnums.AccessResponseEnum
local ProfileFrameAmpConstants = require(AvatarExperienceProfilePictureEditor.Common.ProfileFrameAmpConstants)

return function()
    -- Line: 26
    -- upvalues: AmpApiProvider (val), ProfileFrameAmpConstants (val), AccessResponseEnum (val)
    local access = AmpApiProvider.upsellFeatureAccess(
        ProfileFrameAmpConstants.FEATURE_NAME,
        {},
        ProfileFrameAmpConstants.NAME_SPACE
    ).access

    if access == AccessResponseEnum.Error then
        return {hasError = true, access = {granted = false, canUpsell = false}}
    end

    if access == AccessResponseEnum.Pending then
        return {hasError = false, access = {granted = false, canUpsell = false}}
    end

    return {
        hasError = false,
        access = {
            granted = access == AccessResponseEnum.Granted,
            canUpsell = access == AccessResponseEnum.Actionable,
        },
    }
end