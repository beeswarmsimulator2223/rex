-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.AvatarMoment.useDeferredAvatarMomentViewModel
-- Decompile time: 0.57 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local SignalsReact = require(Parent.SignalsReact)

require(Moments.Components.Feed.FeedTypes)

local FFlagMomentsDeferAvatarPostsHydration = require(Parent.SharedFlags).FFlagMomentsDeferAvatarPostsHydration

return function(a1) -- Line: 13; upvalues: FFlagMomentsDeferAvatarPostsHydration (val), SignalsReact (val)
    if FFlagMomentsDeferAvatarPostsHydration then
        return (SignalsReact.useSignalState(a1.deferred.getLoadResult))
    end

    return nil
end