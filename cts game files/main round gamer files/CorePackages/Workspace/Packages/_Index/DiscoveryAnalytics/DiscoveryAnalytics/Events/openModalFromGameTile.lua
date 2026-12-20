-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.openModalFromGameTile
-- Decompile time: 0.36 ms

return function(a1, a2) -- Line: 1
    assert(type(a2) == "string", "Expected placeId to be a string")

    a1:setRBXEventStream(
        "PlacesList",
        "openModalFromGameTile",
        {placeId = a2}
    )
end