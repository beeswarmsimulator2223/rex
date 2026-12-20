-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.AbuseReport
-- Decompile time: 0.67 ms

require(script.Parent.types)
return {
    request = function(a1, a2, a3, a4) -- Line: 19; types: a2: number, a3: string, a4: string
        return {
            abuseVector = "ad_v2",
            targetType = "ad_v2",
            category = a3,
            comment = a4,
            submitterId = a2,
            targetIdStr = a1.trackingData.encryptedAdTrackingData,
        }
    end,
}