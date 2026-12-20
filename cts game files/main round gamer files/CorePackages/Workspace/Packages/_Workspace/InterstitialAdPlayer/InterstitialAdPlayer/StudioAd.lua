-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.StudioAd
-- Decompile time: 0.54 ms

require(script.Parent.types)
return {
    createStudioAd = function(a1) -- Line: 9; types: a1: number
        return {
            video = "StudioPrerollAdPlaceholder",
            creativeAssetId = "StudioPrerollAd",
            advertiserName = "Roblox Studio",
            skipAfterSeconds = a1,
            trackingData = {encryptedAdTrackingData = "StudioPrerollAd", encryptionMetadata = "StudioPrerollAd"},
        }
    end,
}