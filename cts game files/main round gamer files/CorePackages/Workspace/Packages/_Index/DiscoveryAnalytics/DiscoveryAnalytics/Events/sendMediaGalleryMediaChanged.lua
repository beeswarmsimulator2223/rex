-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.sendMediaGalleryMediaChanged
-- Decompile time: 0.64 ms

local Players = game:GetService("Players")
return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 12
    -- upvalues: Players (val)
    -- types: a1: table, a2: string, a3: table, a4: string?, a5: boolean?, a6: boolean?, a7: string?
    local LocalPlayer = Players.LocalPlayer
    a1:setRBXEventStream(
        a2,
        "mediaGalleryMediaChanged",
        {
            uid = if not LocalPlayer then "" else tostring(LocalPlayer.UserId),
            placeId = a7,
            universeId = a4,
            imageAssetId = a3.imageId,
            videoAssetId = a3.videoId,
            isYouTubeVideo = a6,
            autoAdvance = a5,
        }
    )
end