-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceExperiments.AvatarExperienceExperiments.AXPrefetchMarketplaceIXP
-- Decompile time: 1.63 ms

local Parent = script:FindFirstAncestor("AvatarExperienceExperiments").Parent
local AppUserLayers = (require(Parent.ExperimentLayers)).AppUserLayers
local IXPUtils = require(Parent.IXPUtils)
local u18 = game:DefineFastFlag("AXPrefetchMarketplaceIXP5", false)
local u24 = game:DefineFastFlag("AXPrefetchMarketplaceIXPEnabledForAll5", false)

return IXPUtils.defineIXPTest({
    name = "AvatarMarketplace.UA.PrefetchMarketplace",
    recordExposure = false,
    layer = AppUserLayers.AvatarExperienceUAMarketplaceView,
    getIsUserInExperiment = function(a1) -- Line: 24
        return a1.enableMarketplacePrefetch ~= nil
    end,
    getDependentFlagsEnabled = function() -- Line: 28
        return true
    end,
    getEnabledFlag = function() -- Line: 32; upvalues: u18 (val)
        return u18
    end,
    getEnabledForAllFlag = function() -- Line: 36; upvalues: u24 (val)
        return u24
    end,
    variables = {
        UserIsInExperiment = function(a1, a2) -- Line: 41
            return a2 or a1.enableMarketplacePrefetch ~= nil
        end,
        EnabledForUser = function(a1, a2) -- Line: 44
            return a2 or a1.enableMarketplacePrefetch or false
        end,
    },
})