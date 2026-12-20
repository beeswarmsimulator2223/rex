-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.FFlagEnableInExpChatRewrite
-- Decompile time: 1.38 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local SocialExperiments = require(Parent.SocialExperiments)
local EngineFeature = game:GetEngineFeature("EnableInExpChatRewrite")
local v1 = game:DefineFastString("InExpChatRewriteDeviceNameBlackList", "")
local v2 = game:DefineFastString("InExpChatRewriteOsVersionBlackList", "")
local v3 = game:DefineFastFlag("EnableDeviceGateForInExpChatRewrite", false)

if EngineFeature and v3 then
    return not SocialExperiments.GetIsDeviceGated({
        enabled = v3,
        featureName = SocialExperiments.DeviceGateFeature.InExpChatRewrite,
        deviceNameBlackListString = v1,
        osVersionBlackListString = v2,
    })
end

return EngineFeature