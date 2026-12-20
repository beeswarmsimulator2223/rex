-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialExperiments.SocialExperiments.ExpChatOpenChatWindowHasChatAccessExperimentation
-- Decompile time: 1.17 ms

local Parent = (script:FindFirstAncestor("SocialExperiments")).Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local u15 = game:DefineFastString("ExpChatOpenChatWindowHasChatAccessExperimentLayer", "User.Communication.OpenChatWindow.HasChatAccess.UserId")
local u16 = false

return {
    logExposure = function() -- Line: 19; upvalues: u16 (ref), ExperimentCacheManager (val), u15 (val)
        if u16 then
            return
        end

        u16 = true
        pcall(function() -- Line: 27; upvalues: ExperimentCacheManager (upval), u15 (upval)
            local v1 = u15
            ExperimentCacheManager.default:logLayerExposure(v1)
        end)
    end,
}