-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Hooks.useGetRecommendations
-- Decompile time: 1.89 ms

local Parent = script:FindFirstAncestor("SocialCarousel").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local DataHydration = require(Parent.DataHydration)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local FriendsRecommendations = require(Parent.DataHydration.FriendsRecommendations)
local FriendsRecommendationsStore = FriendsRecommendations.FriendsRecommendationsStore
local DataSource = FriendsRecommendations.Enums.DataSource
local u31 = DataHydration.Friends.FriendsStore.get()
local u32 = {skipFetch = true}

return function(a1)
    -- Line: 32
    -- upvalues: React (val), Signals (val), FriendsRecommendationsStore (val), DataSource (val), u32 (val), Cryo (val)
    -- upvalues: u31 (val), SignalsReact (val)
    -- types: a1: string
    return SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 33
                -- upvalues: Signals (upval), FriendsRecommendationsStore (upval), DataSource (upval), u32 (upval)
                -- upvalues: Cryo (upval), u31 (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 34
                    -- upvalues: FriendsRecommendationsStore (upval), DataSource (upval), u32 (upval), Cryo (upval)
                    -- upvalues: u31 (upval)
                    local v1 = FriendsRecommendationsStore.get().getFriendsRecommendations(DataSource.HomepageFriendsCarousel, u32).data(a1)
                    return Cryo.List.map(
                        v1 and v1.data or {},
                        function(a1_2) -- Line: 40; upvalues: u31 (upval), u32 (upval), a1 (val)
                            local id = a1_2.id
                            local v1 = u31.GetFriendshipStatus(id, u32)
                            local v2 = if not v1 then nil else v1.data(a1)
                            local v3 = {
                                id = id,
                                mutualFriendsCount = a1_2.contextProps.mutualFriendsCount,
                                contextType = a1_2.contextProps.contextType,
                                rank = a1_2.rank,
                                hasIncomingFriendRequest = a1_2.hasIncomingFriendRequest,
                            }
                            v3.isFriendWithUser = if not v2 then
                                false
                            else
                                v2 == Enum.FriendStatus.Friend
                            v3.hasPendingFriendRequest = if not v2 then
                                false
                            else
                                v2 == Enum.FriendStatus.FriendRequestSent
                            v3.canSendFriendRequest = if not v2 then
                                true
                            else
                                v2 == Enum.FriendStatus.NotFriend

                            return v3
                        end
                    )
                end)
            end,
            {}
        ))
    )
        or {}
end