-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.JoinExperienceAction
-- Decompile time: 1.57 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ButtonVariant = require(Parent.Foundation).Enums.ButtonVariant
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local ProfileTypes = Enums.ProfileTypes
local v1 = {}

v1[Enums.ProfileActions.JoinExperience] = function(a1)
    -- Line: 13
    -- upvalues: ButtonVariant (val), Enums (val), ProfileTypes (val)
    local v1 = {
        variant = ButtonVariant.Emphasis,
        isLoading = a1.experienceUtilities.isLoading,
        isDisabled = not a1.experienceUtilities.isInExperience,
        text = a1.localized[Enums.ProfileActions.JoinExperience],
    }
    local v2 = {}

    v2[ProfileTypes.User] = function() -- Line: 20; upvalues: a1 (val)
        a1.experienceUtilities.joinExperience()
    end

    v1.onActivated = v2

    return v1
end

return v1