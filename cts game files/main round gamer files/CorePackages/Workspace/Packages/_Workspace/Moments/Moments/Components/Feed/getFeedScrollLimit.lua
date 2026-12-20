-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.getFeedScrollLimit
-- Decompile time: 0.71 ms

return function(a1, a2, a3) -- Line: 7; types: a1: boolean, a2: boolean, a3: function
    if a1 and not a2 then
        return nil
    end

    local v1 = a3()

    if v1.getIsInfiniteScrollEnabled(false) then
        return nil
    end

    return (v1.getMaxMomentsBeforeEndState(false))
end