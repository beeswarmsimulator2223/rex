-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Sources.createSnapshotFeedSource
-- Decompile time: 0.75 ms

local Moments = script:FindFirstAncestor("Moments")
require(Moments.Components.Feed.FeedTypes)

return function(a1, a2) -- Line: 27; types: a1: table, a2: table?
    local v1 = a2 or {}
    local u7 = table.clone(a1)

    return {
        fetchAsync = function(a1) -- Line: 33; upvalues: u7 (val)
            return {items = table.clone(u7)}
        end,
        id = v1.id or "snapshot",
        recommendationSource = v1.recommendationSource,
    }
end