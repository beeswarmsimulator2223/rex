-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialExperiments.SocialExperiments.ExpChatOpenExpressionTrayExperimentation
-- Decompile time: 2.11 ms

local Parent = (script:FindFirstAncestor("SocialExperiments")).Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local u15 = game:DefineFastString("ExpChatOpenExpressionTrayExperimentLayer", "UniverseChat.OpenExpressionTray")
local u16 = false

return {
    logExposure = function() -- Line: 17; upvalues: u16 (ref), ExperimentCacheManager (val), u15 (val)
        if u16 then
            return
        end

        u16 = true
        pcall(function() -- Line: 25; upvalues: ExperimentCacheManager (upval), u15 (upval)
            local v1 = u15
            ExperimentCacheManager.default:logLayerExposure(v1)
        end)
    end,
}