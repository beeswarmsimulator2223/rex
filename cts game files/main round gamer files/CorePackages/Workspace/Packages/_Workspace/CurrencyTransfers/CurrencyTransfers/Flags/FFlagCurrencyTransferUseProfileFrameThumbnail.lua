-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Flags.FFlagCurrencyTransferUseProfileFrameThumbnail
-- Decompile time: 0.59 ms

local Parent = (script:FindFirstAncestor("CurrencyTransfers")).Parent
local GetFFlagProfileFrameThumbnailEnabled = (require(Parent.SharedFlags)).GetFFlagProfileFrameThumbnailEnabled

return game:DefineFastFlag("CurrencyTransferUseProfileFrameThumbnail", false)
    and GetFFlagProfileFrameThumbnailEnabled()