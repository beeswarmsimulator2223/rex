-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagCurrencyTransferDeepLinkValidateSender
-- Decompile time: 0.56 ms

local FFlagEnableCurrencyTransferDeepLink = require(script.Parent.FFlagEnableCurrencyTransferDeepLink)
return game:DefineFastFlag("CurrencyTransferDeepLinkValidateSender", false)
    and FFlagEnableCurrencyTransferDeepLink