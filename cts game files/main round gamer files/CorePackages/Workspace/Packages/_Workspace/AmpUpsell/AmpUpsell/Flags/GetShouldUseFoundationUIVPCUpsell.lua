-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Flags.GetShouldUseFoundationUIVPCUpsell
-- Decompile time: 0.94 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local GetFFlagEnableVPCUpsellFoundationDialogHardening = require(AmpUpsell.Flags.GetFFlagEnableVPCUpsellFoundationDialogHardening)
local GetFFlagEnableFoundationUIVPCUpsellForInExperience = require(AmpUpsell.Flags.GetFFlagEnableFoundationUIVPCUpsellForInExperience)

return function(a1)
    -- Line: 8
    -- upvalues: GetFFlagEnableVPCUpsellFoundationDialogHardening (val)
    -- upvalues: GetFFlagEnableFoundationUIVPCUpsellForInExperience (val)
    -- types: a1: boolean
    return GetFFlagEnableVPCUpsellFoundationDialogHardening()
        or GetFFlagEnableFoundationUIVPCUpsellForInExperience() and a1
end