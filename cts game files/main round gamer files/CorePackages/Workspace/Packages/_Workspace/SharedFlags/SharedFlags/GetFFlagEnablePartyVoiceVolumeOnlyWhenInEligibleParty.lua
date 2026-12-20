-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnablePartyVoiceVolumeOnlyWhenInEligibleParty
-- Decompile time: 0.95 ms

game:DefineFastFlag("EnablePartyVoiceVolumeOnlyWhenInEligibleParty", false)
return function() -- Line: 3
    return game:GetEngineFeature("PartyVoiceVolume")
        and game:GetFastFlag("EnablePartyVoiceVolumeOnlyWhenInEligibleParty")
end