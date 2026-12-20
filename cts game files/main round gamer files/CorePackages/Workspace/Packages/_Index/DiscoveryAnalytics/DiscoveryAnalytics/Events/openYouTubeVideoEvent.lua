-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.openYouTubeVideoEvent
-- Decompile time: 1.02 ms

return function(a1, a2, a3, a4, a5, a6) -- Line: 3; types: a5: string?, a6: string?
    assert(type(a2) == "string", "Expected eventContext to be a string")

    a1:setRBXEventStream(
        a2,
        "openYouTubeVideo",
        {videoTitle = a3, videoID = a4, universeId = a5, interactionType = a6}
    )
end