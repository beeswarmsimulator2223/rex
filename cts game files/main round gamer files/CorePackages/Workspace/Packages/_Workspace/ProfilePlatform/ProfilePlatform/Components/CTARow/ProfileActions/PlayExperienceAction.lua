-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.PlayExperienceAction
-- Decompile time: 3.55 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ButtonVariant = require(Parent.Foundation).Enums.ButtonVariant
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local ProfileTypes = Enums.ProfileTypes
local v1 = {}

v1[Enums.ProfileActions.PlayExperience] = function(a1)
    -- Line: 14
    -- upvalues: ButtonVariant (val), Enums (val), ProfileTypes (val)
    local v1 = {
        variant = ButtonVariant.Emphasis,
        isLoading = a1.experienceUtilities.isLoading,
        isDisabled = not a1.experienceUtilities.isInExperience,
        text = a1.localized[Enums.ProfileActions.PlayExperience],
    }
    local v2 = {}

    v2[ProfileTypes.User] = function() -- Line: 21; upvalues: a1 (val)
        a1.experienceUtilities.playExperience()
    end

    v1.onActivated = v2

    return v1
end

return v1