-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Experiments.AXAvatarsTabIXP
-- Decompile time: 1.83 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local AppUserLayers = (require(Parent.ExperimentLayers)).AppUserLayers
local IXPUtils = require(Parent.IXPUtils)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXAvatarsTabIXP = AvatarExperienceFlags.FFlagAXAvatarsTabIXP
local FFlagAXAvatarsTabIXPEnabledForAll = AvatarExperienceFlags.FFlagAXAvatarsTabIXPEnabledForAll

return IXPUtils.defineIXPTest({
    name = "AvatarExperience.UA.MarketplaceView.AvatarsTab",
    recordExposure = false,
    layer = AppUserLayers.AvatarExperienceUAMarketplaceView,
    getIsUserInExperiment = function(a1) -- Line: 27
        return a1.IsAvatarsTabEnabled ~= nil
    end,
    getDependentFlagsEnabled = function() -- Line: 31
        return true
    end,
    getEnabledFlag = function() -- Line: 35; upvalues: FFlagAXAvatarsTabIXP (val)
        return FFlagAXAvatarsTabIXP
    end,
    getEnabledForAllFlag = function() -- Line: 39; upvalues: FFlagAXAvatarsTabIXPEnabledForAll (val)
        return FFlagAXAvatarsTabIXPEnabledForAll
    end,
    variables = {
        EnabledForUser = function(a1, a2) -- Line: 44
            return a2 or a1.IsAvatarsTabEnabled or false
        end,
    },
})