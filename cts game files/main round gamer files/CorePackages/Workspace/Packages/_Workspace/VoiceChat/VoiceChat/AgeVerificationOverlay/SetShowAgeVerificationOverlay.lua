-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.AgeVerificationOverlay.SetShowAgeVerificationOverlay
-- Decompile time: 4.22 ms

return require((script:FindFirstAncestor("VoiceChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3, a4, a5, a6, a7) -- Line: 7
        return {
            universeId = a1,
            isPlaceEnabledForVoice = a2,
            isUniverseEnabledForVoice = a3,
            isVoiceEnabled = a4,
            isUniverseEnabledForAvatarVideo = a6,
            showVoiceOptInOverlay = a5,
            elegibleToSeeVoiceUpsell = a7,
        }
    end
)