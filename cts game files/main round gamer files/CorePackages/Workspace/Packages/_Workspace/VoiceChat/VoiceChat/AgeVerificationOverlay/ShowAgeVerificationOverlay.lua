-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.AgeVerificationOverlay.ShowAgeVerificationOverlay
-- Decompile time: 2.15 ms

local VoiceChat = script:FindFirstAncestor("VoiceChat")
local SetShowAgeVerificationOverlay = require(VoiceChat.AgeVerificationOverlay.SetShowAgeVerificationOverlay)
local Parent = VoiceChat.Parent
local Cryo = require(Parent.Cryo)

return function(a1, a2) -- Line: 6; upvalues: SetShowAgeVerificationOverlay (val), Cryo (val)
    local v1 = a1 or {}

    if a2.type == SetShowAgeVerificationOverlay.name then
        local v2
        local join = Cryo.Dictionary.join

        if a2.universeId == nil then
            v2 = {}
        else
            v2 = {}
            v2[a2.universeId] = {
                universeId = a2.universeId,
                isPlaceEnabledForVoice = a2.isPlaceEnabledForVoice,
                showVoiceOptInOverlay = a2.showVoiceOptInOverlay,
                isUniverseEnabledForVoice = a2.isUniverseEnabledForVoice,
                isVoiceEnabled = a2.isVoiceEnabled,
                isUniverseEnabledForAvatarVideo = a2.isUniverseEnabledForAvatarVideo,
                elegibleToSeeVoiceUpsell = a2.elegibleToSeeVoiceUpsell,
            }

            if not v2 then
                v2 = {}
            end
        end

        v1 = join(v1, v2)
    end

    return v1
end