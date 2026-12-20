-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileInsights.ProfileInsights.Hooks.useSignalProfileInsightsByUserId.useSignalProfileInsightsByUserId
-- Decompile time: 1.38 ms

local ProfileInsights = script:FindFirstAncestor("ProfileInsights")
local Parent = ProfileInsights.Parent
local ProfileInsightsStore = require(ProfileInsights["data-hydration"].ProfileInsightsStore)
local SignalsReact = require(Parent.SignalsReact)
local React = require(Parent.React)
local FFlagAddFriendsPageTrustedFriendRequestSection = (require(Parent.SharedFlags)).FFlagAddFriendsPageTrustedFriendRequestSection

return function(a1)
    -- Line: 19
    -- upvalues: React (val), ProfileInsightsStore (val), FFlagAddFriendsPageTrustedFriendRequestSection (val)
    -- upvalues: SignalsReact (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.userId, a1.rankingStrategy, a1.skipFetch, a1.forceFetch}
    local v2 = useMemo(
        function()
            -- Line: 20
            -- upvalues: ProfileInsightsStore (upval), a1 (val), FFlagAddFriendsPageTrustedFriendRequestSection (upval)
            return ProfileInsightsStore(false).getProfileInsightsByUserId({
                userIds = {a1.userId},
                rankingStrategy = a1.rankingStrategy,
                skipFetch = if not FFlagAddFriendsPageTrustedFriendRequestSection then nil else a1.skipFetch,
                forceFetch = a1.forceFetch,
            })
        end,
        v1
    )
    local u17 = SignalsReact.useSignalState(v2(false).data.getProfileInsights)
    local v3 = {u17}

    return (React.useMemo(
        function() -- Line: 31; upvalues: u17 (val), a1 (val)
            for i, j in u17 do
                if j.targetUserId == a1.userId then
                    return j
                end
            end

            return {}
        end,
        v3
    )), v2(false).status == "fetching"
end