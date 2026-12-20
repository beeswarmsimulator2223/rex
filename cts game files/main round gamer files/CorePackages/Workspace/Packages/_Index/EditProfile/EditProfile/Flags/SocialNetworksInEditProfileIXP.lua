-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Flags.SocialNetworksInEditProfileIXP
-- Decompile time: 1.27 ms

game:DefineFastFlag("SocialNetworksInEditProfileIXPSetupEnabled_v6", false)
game:DefineFastFlag("SocialNetworksInEditProfileIXPEnabled", false)

local u17 = game:DefineFastString("SocialNetworksEditProfileIXPLayer", "Social.EditProfilePage")
local Parent = (script:FindFirstAncestor("EditProfile")).Parent
local useUserExperiment = (require(Parent.RoactAppExperiment)).useUserExperiment
local u28 = {Control = "control", VisibilityLast = "visibilityLast", VisibilityFirst = "visibilityFirst"}

local function GetFFlagSocialNetworksInEditProfileIXPEnabled() -- Line: 21
    return game:GetFastFlag("SocialNetworksInEditProfileIXPEnabled")
end

local function getExperimentVariant(a1) -- Line: 25; upvalues: u17 (val), u28 (val)
    if not game:GetFastFlag("SocialNetworksInEditProfileIXPEnabled") then
        return nil
    end

    local v1 = (a1 or {})[u17] or {}

    return v1.editSocialNetworks or u28.Control
end

return {
    GetFFlagSocialNetworksInEditProfileIXPSetupEnabled = function() -- Line: 17
        return game:GetFastFlag("SocialNetworksInEditProfileIXPSetupEnabled_v6")
    end,
    getExperimentVariant = getExperimentVariant,
    useGetExperimentVariant = function(a1)
        -- Line: 39
        -- upvalues: useUserExperiment (val), u17 (val), getExperimentVariant (val)
        -- types: a1: table
        return useUserExperiment(
            {u17},
            getExperimentVariant,
            a1.isExposureEnabled
        )
    end,
    Variants = u28,
}