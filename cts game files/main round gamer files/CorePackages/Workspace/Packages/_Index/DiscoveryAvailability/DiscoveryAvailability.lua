-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAvailability.DiscoveryAvailability
-- Decompile time: 0.51 ms

local useClientCacheFallbackBannerConfig = require(script.useClientCacheFallbackBannerConfig)
local Signals = require(script.Signals)
local GameSortLoadSource = (require(script.Utils)).GameSortLoadSource

return {
    ClientCacheFallbackBanner = require(script.ClientCacheFallbackBanner),
    useClientCacheFallbackBannerConfig = useClientCacheFallbackBannerConfig,
    Signals = Signals,
    GameSortLoadSource = GameSortLoadSource,
}