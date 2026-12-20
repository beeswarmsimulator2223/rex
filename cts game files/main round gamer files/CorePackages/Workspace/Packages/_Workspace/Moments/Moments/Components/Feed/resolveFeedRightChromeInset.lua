-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.resolveFeedRightChromeInset
-- Decompile time: 0.59 ms

return function(a1, a2, a3) -- Line: 7; types: a1: table, a2: number?, a3: number
    if a2 ~= nil then
        return (math.max(a1.right, a2))
    end

    return (math.max(a1.right, a3))
end