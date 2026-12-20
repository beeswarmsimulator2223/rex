-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.Flags.FFlagEnablePlayButtonWizardVPCPrologue
-- Decompile time: 0.65 ms

local Parent = (script:FindFirstAncestor("GamePlayButton")).Parent
local AmpUpsell = require(Parent.AmpUpsell)

return game:DefineFastFlag("EnablePlayButtonWizardVPCPrologue", false)
    and AmpUpsell.GetFFlagEnableAmpVPCPrologue()
        and AmpUpsell.GetFFlagEnableReusableVPCPrologue()
            and AmpUpsell.GetFFlagEnableAmpWizardVPCNavigationFix()