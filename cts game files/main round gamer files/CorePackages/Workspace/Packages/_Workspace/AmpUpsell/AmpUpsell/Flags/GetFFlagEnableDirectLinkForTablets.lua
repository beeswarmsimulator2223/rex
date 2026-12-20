-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Flags.GetFFlagEnableDirectLinkForTablets
-- Decompile time: 0.38 ms

game:DefineFastFlag("EnableDirectLinkForTablets", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableDirectLinkForTablets")
end