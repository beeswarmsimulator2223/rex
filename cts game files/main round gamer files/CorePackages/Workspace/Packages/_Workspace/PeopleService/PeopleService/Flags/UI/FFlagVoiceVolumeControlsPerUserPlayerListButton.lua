-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleService.PeopleService.Flags.UI.FFlagVoiceVolumeControlsPerUserPlayerListButton
-- Decompile time: 0.49 ms

game:SetFlagVersion("VoiceVolumeControlsPerUserPlayerListButton", 5)
return game:DefineFastFlag("VoiceVolumeControlsPerUserPlayerListButton", false)
    and game:GetEngineFeature("VoiceVolumeControlsApplyPerUserMultiplier")
        and game:GetEngineFeature("CoreUiDragDetectorWorksWhileMenuOpen")