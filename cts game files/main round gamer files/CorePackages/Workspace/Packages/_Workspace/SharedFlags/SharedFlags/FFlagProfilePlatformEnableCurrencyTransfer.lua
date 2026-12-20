-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagProfilePlatformEnableCurrencyTransfer
-- Decompile time: 1.19 ms

local GetFFlagEnableCurrencyTransferFlow = require(script.Parent.GetFFlagEnableCurrencyTransferFlow)
return game:DefineFastFlag("ProfilePlatformEnableCurrencyTransferV1", false)
    and GetFFlagEnableCurrencyTransferFlow()