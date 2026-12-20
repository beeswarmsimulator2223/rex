-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ScreenTime.ScreenTime.Flags.GetFFlagEnableParentalControlsScreentimeEnforcement
-- Decompile time: 0.62 ms

game:SetFlagVersion("EnableParentalControlsScreentimeEnforcement", 3)
game:DefineFastFlag("EnableParentalControlsScreentimeEnforcement", false)

return function() -- Line: 4
    return game:GetFastFlag("EnableParentalControlsScreentimeEnforcement")
end