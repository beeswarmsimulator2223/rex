-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialExperiments.SocialExperiments.InGamePrivateServersInvitesExperimentation
-- Decompile time: 1.87 ms

local Parent = script:FindFirstAncestor("SocialExperiments").Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local FFlagEnableGetIsVipServerOwnerRemote = (require(Parent.SharedFlags)).FFlagEnableGetIsVipServerOwnerRemote
local u19 = game:DefineFastString("InGamePrivateServersInvitesExperimentLayer", "User.Communication.InGameFriendsInvite")
local v1 = game:DefineFastFlag("InGamePrivateServersInvitesExperimentEnabled2", false)
local u31 = game:DefineFastFlag("EnableInGamePrivateServersInvites2", false)
local EngineFeature = game:GetEngineFeature("VipServerNumericIdApi")
local u39 = FFlagEnableGetIsVipServerOwnerRemote

if u39 then
    u39 = EngineFeature

    if u39 then
        u39 = v1
    end
end

return {
    isOwnershipCheckEnabled = u39,
    isInTreatment = function() -- Line: 19; upvalues: u39 (val), u31 (val)
        return u39 and u31
    end,
    logExposure = function() -- Line: 23; upvalues: u39 (val), ExperimentCacheManager (val), u19 (val)
        if u39 then
            ExperimentCacheManager.default:logLayerExposure(u19)
        end
    end,
}