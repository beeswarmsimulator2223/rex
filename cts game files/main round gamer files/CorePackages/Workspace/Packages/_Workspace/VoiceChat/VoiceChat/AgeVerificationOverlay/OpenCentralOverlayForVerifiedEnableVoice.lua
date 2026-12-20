-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.AgeVerificationOverlay.OpenCentralOverlayForVerifiedEnableVoice
-- Decompile time: 8.51 ms

local Parent = script:FindFirstAncestor("VoiceChat").Parent
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay

return function(a1) -- Line: 6; upvalues: SetCentralOverlay (val), CentralOverlayType (val)
    return function(a1_2) -- Line: 7; upvalues: SetCentralOverlay (upval), CentralOverlayType (upval), a1 (val)
        local v1 = a1 or {}
        a1_2:dispatch((SetCentralOverlay(CentralOverlayType.VerifiedEnableVoice, v1)))
    end
end