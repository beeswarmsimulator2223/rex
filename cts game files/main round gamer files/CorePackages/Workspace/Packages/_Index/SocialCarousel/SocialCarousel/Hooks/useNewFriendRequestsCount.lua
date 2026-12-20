-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Hooks.useNewFriendRequestsCount
-- Decompile time: 2.11 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local React = require(Parent.React)
local RoactAppExperiment = require(Parent.RoactAppExperiment)
local useSignalState = require(Parent.SignalsReact).useSignalState
local UnseenRequestsStore = (require(Parent.DataHydration.FriendsRequests)).UnseenRequestsStore
local FStringNewFriendRequestsBadgeLayer = require(Parent.SharedFlags).FStringNewFriendRequestsBadgeLayer
local FFlagSocialCarouselEnableNewFriendRequestsBadgeForAll = require(SocialCarousel.Flags.FFlagSocialCarouselEnableNewFriendRequestsBadgeForAll)

return function()
    -- Line: 13
    -- upvalues: FFlagSocialCarouselEnableNewFriendRequestsBadgeForAll (val), RoactAppExperiment (val)
    -- upvalues: FStringNewFriendRequestsBadgeLayer (val), React (val), UnseenRequestsStore (val), useSignalState (val)
    local v1 = if not FFlagSocialCarouselEnableNewFriendRequestsBadgeForAll then
        RoactAppExperiment.useUserExperiment(
            {FStringNewFriendRequestsBadgeLayer},
            function(a1) -- Line: 21; upvalues: FStringNewFriendRequestsBadgeLayer (upval)
                local v1 = a1[FStringNewFriendRequestsBadgeLayer] or {}
                return v1.showNewFriendRequestsBadge
            end
        )
    else
        true
    local v2 = useSignalState(
        (React.useMemo(
            function() -- Line: 27; upvalues: UnseenRequestsStore (upval)
                return UnseenRequestsStore.get().getUnseenRequestCount()
            end,
            {}
        )).data
    )
        or 0
    local v3 = v2 > 0
    local v4 = tostring(v2)

    if v1 and v3 then
        return v4
    end

    return nil
end