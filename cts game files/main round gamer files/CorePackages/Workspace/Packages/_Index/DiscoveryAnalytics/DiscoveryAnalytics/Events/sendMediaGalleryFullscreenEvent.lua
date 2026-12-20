-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.sendMediaGalleryFullscreenEvent
-- Decompile time: 0.59 ms

local Players = game:GetService("Players")
return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 7
    -- upvalues: Players (val)
    -- types: a1: table, a2: string, a3: string, a4: string?, a5: string?, a6: number?, a7: boolean?
    local LocalPlayer = Players.LocalPlayer
    a1:setRBXEventStream(
        a2,
        a3,
        {
            uid = if not LocalPlayer then "" else tostring(LocalPlayer.UserId),
            placeId = a4,
            universeId = a5,
            selectedIndex = a6,
            isVideo = a7,
        }
    )
end