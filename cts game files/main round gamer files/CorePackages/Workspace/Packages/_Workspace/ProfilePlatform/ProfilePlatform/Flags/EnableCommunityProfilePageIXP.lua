-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Flags.EnableCommunityProfilePageIXP
-- Decompile time: 1.81 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local v1 = game:DefineFastFlag("EnableCommunityProfilePageIXPSetupEnabled_v4", false)
local u16 = game:DefineFastFlag("EnableCommunityProfilePageIXPEnabledForAll", false)
local u22 = game:DefineFastString("EnableCommunityProfilePageExperimentLayer", "Social.CommunityProfileView")
local IXPService = game:GetService("IXPService")
local Parent = ProfilePlatform.Parent
local useUserExperiment = (require(Parent.RoactAppExperiment)).useUserExperiment

local function isFeatureActive(a1) -- Line: 15; upvalues: u22 (val), u16 (val)
    local v1 = (a1 or {})[u22] or {}
    return u16 or v1.enableCommunityProfilePage == true
end

return {
    EnableCommunityProfilePageExperimentLayer = u22,
    FFlagIsSetupEnabled = v1,
    isFeatureActive = isFeatureActive,
    useIsFeatureActive = function(a1) -- Line: 27; upvalues: useUserExperiment (val), u22 (val), isFeatureActive (val); types: a1: table?
        return useUserExperiment(
            {u22},
            isFeatureActive,
            if not a1 then nil else a1.isExposureEnabled
        )
    end,
    logExposure = function() -- Line: 34; upvalues: IXPService (val), u22 (val)
        IXPService:LogUserLayerExposure(u22)
    end,
}