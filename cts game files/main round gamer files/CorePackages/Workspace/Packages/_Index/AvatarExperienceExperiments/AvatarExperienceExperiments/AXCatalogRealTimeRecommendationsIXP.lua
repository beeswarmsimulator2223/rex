-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceExperiments.AvatarExperienceExperiments.AXCatalogRealTimeRecommendationsIXP
-- Decompile time: 1.31 ms

local Parent = script:FindFirstAncestor("AvatarExperienceExperiments").Parent
local AppUserLayers = (require(Parent.ExperimentLayers)).AppUserLayers
local IXPUtils = require(Parent.IXPUtils)
local u18 = game:DefineFastFlag("AXCatalogRealTimeRecommendationsIXPV2", false)
local u24 = game:DefineFastFlag("AXCatalogRealTimeRecommendationsIXPEnabledForAllV2", false)

return IXPUtils.defineIXPTest({
    name = "AvatarMarketplace.UA.PerfCatalogRealTimeRecommendations",
    recordExposure = false,
    layer = AppUserLayers.AvatarExperienceUAMarketplaceView,
    getIsUserInExperiment = function(a1) -- Line: 26
        return a1.catalogRealTimeRecommendations ~= nil
    end,
    getDependentFlagsEnabled = function() -- Line: 30
        return true
    end,
    getEnabledFlag = function() -- Line: 34; upvalues: u18 (val)
        return u18
    end,
    getEnabledForAllFlag = function() -- Line: 38; upvalues: u24 (val)
        return u24
    end,
    variables = {
        UserIsInExperiment = function(a1, a2) -- Line: 43
            return a2 or a1.catalogRealTimeRecommendations ~= nil
        end,
        EnabledForUser = function(a1, a2) -- Line: 46
            return a2 or a1.catalogRealTimeRecommendations or false
        end,
    },
})