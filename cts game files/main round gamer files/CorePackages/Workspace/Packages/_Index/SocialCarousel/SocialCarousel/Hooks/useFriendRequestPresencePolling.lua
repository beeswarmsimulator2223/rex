-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Hooks.useFriendRequestPresencePolling
-- Decompile time: 1.02 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local React = require(Parent.React)
local DataHydration = require(Parent.DataHydration)

require(Parent.DataHydration.FriendsRequests)

local useCarouselVisibility = require(SocialCarousel.Hooks.useCarouselVisibility)
local useFriendRequestPollTrigger = require(SocialCarousel.Hooks.useFriendRequestPollTrigger)
local u32 = if not require(Parent.SharedFlags).FFlagShowRequestsInCarouselForAllUsers then
    nil
else
    DataHydration.Presence.PresenceStore.get()

return function(a1, a2, a3, a4)
    -- Line: 22
    -- upvalues: useCarouselVisibility (val), React (val), u32 (val), useFriendRequestPollTrigger (val)
    -- types: a1: table, a4: table?
    local v1 = useCarouselVisibility(#a1 > 0, a4)
    local u18 = React.useRef(a1)
    u18.current = a1

    useFriendRequestPollTrigger(
        v1,
        React.useCallback(
            function() -- Line: 33; upvalues: u18 (val), u32 (upval)
                for i, j in u18.current do
                    u32.RefreshPresenceByUserId((tostring(j.id)))
                end
            end,
            {}
        ),
        a2,
        a3
    )
end